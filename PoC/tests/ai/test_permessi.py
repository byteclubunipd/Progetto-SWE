"""Ruoli, dashboard sul server e autorizzazione (#121): casi P1, P2, P6, P10, P17 e P19 di RUOLI_E_PERMESSI.md.

Utenti di prova: u1 (utente, gruppo vendite), u2 (utente), a1 e a2 (amministratori), g1 (gestione).
D1 è di a1 e visibile al gruppo vendite; D2 è di a2 e non è visibile ad alcun utente.
"""
import sys
from pathlib import Path

import pytest
from fastapi.testclient import TestClient

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import app as modulo
import permessi

client = TestClient(modulo.app)
RINOMINA = {'op': 'rinomina_sezione', 'sezione_id': 'test-a', 'titolo': 'Azienda ALFA rinominata'}


@pytest.fixture(autouse=True)
def archivio(monkeypatch):
    monkeypatch.setenv('UTENTI_DI_PROVA', '1')
    nuovo = permessi.archivio_di_prova()
    monkeypatch.setattr(modulo, 'archivio', nuovo)
    return nuovo


def come(utente):
    return {permessi.INTESTAZIONE: utente}


def modifica(utente, dashboard_id, versione=1, operazioni=(RINOMINA,)):
    return client.post(f'/dashboards/{dashboard_id}/operazioni', headers=come(utente),
                       json={'versione': versione, 'operazioni': list(operazioni)})


def titolo_test_a(archivio, dashboard_id):
    return next(s.titolo for s in archivio.trova(dashboard_id).stato.sezioni if s.id == 'test-a')


# --- autorizza(): la matrice dei permessi, per tutte le combinazioni -------------------------------

# Esito per (utente, dashboard): codice per vedere, codice per modificare. None = consentito.
MATRICE = {
    ('u1', 'D1'): (None, 403), ('u1', 'D2'): (404, 404),
    ('u2', 'D1'): (404, 404), ('u2', 'D2'): (404, 404),
    ('a1', 'D1'): (None, None), ('a1', 'D2'): (None, 403),
    ('a2', 'D1'): (None, 403), ('a2', 'D2'): (None, None),
    ('g1', 'D1'): (None, None), ('g1', 'D2'): (None, None),
}


@pytest.mark.parametrize('utente,dashboard_id', MATRICE)
def test_matrice_dei_permessi(archivio, utente, dashboard_id):
    atteso_vedere, atteso_modificare = MATRICE[(utente, dashboard_id)]
    for azione, atteso in (('vedere', atteso_vedere), ('modificare', atteso_modificare),
                           ('gestire_visibilita', atteso_modificare)):
        try:
            permessi.autorizza(permessi.UTENTI[utente], azione, archivio.trova(dashboard_id))
            ottenuto = None
        except permessi.Negato as negato:
            ottenuto = negato.codice
        assert ottenuto == atteso, (utente, dashboard_id, azione)


def test_dashboard_inesistente_e_azione_sconosciuta(archivio):
    with pytest.raises(permessi.Negato) as negato:
        permessi.autorizza(permessi.UTENTI['g1'], 'vedere', None)
    assert negato.value.codice == 404
    with pytest.raises(ValueError):
        permessi.autorizza(permessi.UTENTI['g1'], 'distruggere', archivio.trova('D1'))


def test_visibilita_assegnata_al_singolo_utente(archivio):
    archivio.trova('D2').utenti.add('u2')
    permessi.autorizza(permessi.UTENTI['u2'], 'vedere', archivio.trova('D2'))


# --- Identità ---------------------------------------------------------------------------------

def test_senza_utente_valido_401(monkeypatch):
    assert client.get('/dashboards/D1').status_code == 401
    assert client.get('/dashboards/D1', headers=come('sconosciuto')).status_code == 401
    monkeypatch.setenv('UTENTI_DI_PROVA', '0')  # fuori dalla modalità di prova l'intestazione è ignorata
    assert client.get('/dashboards/D1', headers=come('g1')).status_code == 401


# --- Casi del piano di verifica ---------------------------------------------------------------

def test_p1_utente_apre_una_dashboard_assegnata_e_ne_legge_le_card(monkeypatch):
    letti = []
    monkeypatch.setattr(modulo, 'connessione', lambda: type('Con', (), {'close': lambda self: None})())
    monkeypatch.setattr(modulo, 'dati_widget', lambda con, widget: letti.append(widget.id) or {'tipo': widget.tipo})
    assert [d['id'] for d in client.get('/dashboards', headers=come('u1')).json()] == ['D1']
    risposta = client.get('/dashboards/D1', headers=come('u1'))
    assert risposta.status_code == 200
    assert risposta.json()['modificabile'] is False
    widget = [w['id'] for s in risposta.json()['stato']['sezioni'] for w in s['widget']]
    for widget_id in widget:
        assert client.get(f'/dashboards/D1/widget/{widget_id}/dati', headers=come('u1')).status_code == 200
    assert letti == widget
    assert client.get('/dashboards/D1/widget/inesistente/dati', headers=come('u1')).status_code == 404


def test_p2_utente_non_vede_una_dashboard_non_assegnata(monkeypatch):
    monkeypatch.setattr(modulo, 'dati_widget', lambda *_: pytest.fail('dati letti senza permesso'))
    assert client.get('/dashboards', headers=come('u2')).json() == []
    assert client.get('/dashboards/D1', headers=come('u2')).status_code == 404
    assert client.get('/dashboards/D1/widget/barre-canali/dati', headers=come('u2')).status_code == 404
    # Stessa risposta di una dashboard inesistente: non si scopre che D1 esiste.
    assert client.get('/dashboards/D9', headers=come('u2')).json() == client.get(
        '/dashboards/D1', headers=come('u2')).json()


def test_p6_utente_non_modifica_chiamando_direttamente_le_api(archivio):
    prima = archivio.trova('D1').stato.model_dump()
    assert modifica('u1', 'D1').status_code == 403  # visibile ma non modificabile
    assert modifica('u2', 'D1').status_code == 404  # nemmeno visibile
    risposta = client.put('/dashboards/D1/visibilita', headers=come('u1'), json={'utenti': ['u1', 'u2']})
    assert risposta.status_code == 403
    dashboard = archivio.trova('D1')
    assert dashboard.stato.model_dump() == prima and dashboard.versione == 1
    assert dashboard.utenti == set() and dashboard.gruppi == {'vendite'}


def test_p10_amministratore_vede_ma_non_modifica_la_dashboard_di_un_altro(archivio):
    assert {d['id'] for d in client.get('/dashboards', headers=come('a1')).json()} == {'D1', 'D2'}
    risposta = client.get('/dashboards/D2', headers=come('a1'))
    assert risposta.status_code == 200 and risposta.json()['modificabile'] is False
    assert modifica('a1', 'D2').status_code == 403
    assert titolo_test_a(archivio, 'D2') == 'Azienda ALFA'
    assert archivio.trova('D2').versione == 1
    # L'amministratore di gestione invece modifica anche le dashboard degli altri.
    assert modifica('g1', 'D2').status_code == 200
    assert titolo_test_a(archivio, 'D2') == 'Azienda ALFA rinominata'


def test_p17_revoca_della_visibilita_vale_dalla_richiesta_successiva(archivio):
    assert client.get('/dashboards/D1', headers=come('u1')).status_code == 200
    risposta = client.put('/dashboards/D1/visibilita', headers=come('a1'), json={'gruppi': []})
    assert risposta.status_code == 200 and risposta.json()['gruppi'] == []
    assert client.get('/dashboards/D1', headers=come('u1')).status_code == 404
    assert client.get('/dashboards', headers=come('u1')).json() == []
    # Un altro amministratore non può cambiare la visibilità di D1; un utente sconosciuto è rifiutato.
    assert client.put('/dashboards/D1/visibilita', headers=come('a2'), json={'gruppi': ['vendite']}).status_code == 403
    assert client.put('/dashboards/D1/visibilita', headers=come('a1'), json={'utenti': ['x']}).status_code == 422


def test_p19_salvataggio_da_una_versione_vecchia_rifiutato(archivio):
    primo = modifica('a1', 'D1', versione=1)
    assert primo.status_code == 200 and primo.json()['versione'] == 2
    secondo = modifica('a1', 'D1', versione=1, operazioni=[{**RINOMINA, 'titolo': 'Sovrascritto'}])
    assert secondo.status_code == 409
    assert titolo_test_a(archivio, 'D1') == 'Azienda ALFA rinominata'
    assert archivio.trova('D1').versione == 2


def test_modifica_atomica_e_operazioni_non_di_modifica(archivio):
    non_valida = [RINOMINA, {'op': 'elimina_widget', 'widget_id': 'inesistente'}]
    assert modifica('a1', 'D1', operazioni=non_valida).status_code == 422
    assert titolo_test_a(archivio, 'D1') == 'Azienda ALFA' and archivio.trova('D1').versione == 1
    rifiuto = [{'op': 'rifiuta', 'motivo': 'no'}]
    assert modifica('a1', 'D1', operazioni=rifiuto).status_code == 422
