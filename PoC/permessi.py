"""Ruoli, dashboard sul server e autorizzazione per la PoC (#121).

Specifica: `RUOLI_E_PERMESSI.md`. Gli utenti sono simulati: nella PoC non c'è un login (VE 2026-11-13,
D18). L'utente si sceglie con l'intestazione `X-Utente-Prova`, accettata solo se la variabile
d'ambiente `UTENTI_DI_PROVA` vale `1`. Non è un meccanismo di autenticazione e non va usato fuori
dalla PoC.

Tutti gli endpoint, compreso quello dell'assistente AI, devono passare da `autorizza`: è l'unico
punto in cui si decide chi può fare cosa.
"""
import os
import threading
from dataclasses import dataclass, field
from typing import Literal

import dashboard_v2 as v2

Ruolo = Literal['utente', 'amministratore', 'gestione']
Azione = Literal['vedere', 'modificare', 'gestire_visibilita']

INTESTAZIONE = 'X-Utente-Prova'


@dataclass(frozen=True)
class Utente:
    id: str
    ruolo: Ruolo
    gruppi: frozenset = frozenset()

    @property
    def amministratore(self):
        """Amministratore o amministratore di gestione (gerarchia dei ruoli, D44)."""
        return self.ruolo in ('amministratore', 'gestione')


@dataclass
class Dashboard:
    id: str
    proprietario: str
    stato: v2.Stato
    utenti: set = field(default_factory=set)  # visibilità assegnata al singolo utente
    gruppi: set = field(default_factory=set)  # visibilità assegnata a un gruppo (D52)
    versione: int = 1


class Negato(Exception):
    """Operazione non permessa. `codice` è lo stato HTTP da restituire: 404 o 403."""

    def __init__(self, codice, messaggio):
        super().__init__(messaggio)
        self.codice = codice


# --- Autorizzazione ----------------------------------------------------------

def puo_vedere(utente, dashboard):
    if utente.amministratore:
        return True  # gli amministratori vedono tutte le dashboard (RFOB3.8)
    return utente.id in dashboard.utenti or bool(utente.gruppi & dashboard.gruppi)


def puo_modificare(utente, dashboard):
    # Solo il proprietario e l'amministratore di gestione (RFOB3.9); vale anche per la visibilità (UC 07).
    return utente.ruolo == 'gestione' or (utente.ruolo == 'amministratore' and dashboard.proprietario == utente.id)


def autorizza(utente, azione: Azione, dashboard):
    """Solleva `Negato` se `utente` non può eseguire `azione` su `dashboard`.

    Una dashboard che l'utente non può vedere dà 404, come se non esistesse, per non rivelarne
    l'esistenza. Una dashboard visibile ma non modificabile dà 403.
    """
    if dashboard is None or not puo_vedere(utente, dashboard):
        raise Negato(404, 'Dashboard non trovata.')
    if azione == 'vedere':
        return
    if azione in ('modificare', 'gestire_visibilita'):
        if not puo_modificare(utente, dashboard):
            raise Negato(403, 'Permesso negato: la dashboard può essere modificata solo dal proprietario '
                              "o dall'amministratore di gestione.")
        return
    raise ValueError(f'azione sconosciuta: {azione}')


# --- Utenti e dashboard di prova ---------------------------------------------

UTENTI = {
    u.id: u for u in (
        Utente('u1', 'utente', frozenset({'vendite'})),
        Utente('u2', 'utente'),
        Utente('a1', 'amministratore'),
        Utente('a2', 'amministratore'),
        Utente('g1', 'gestione'),
    )
}


def utenti_di_prova_attivi():
    return os.getenv('UTENTI_DI_PROVA') == '1'


def utente_da_intestazione(valore):
    """Utente indicato dall'intestazione, oppure `None` (richiesta non autenticata)."""
    if not utenti_di_prova_attivi() or not valore:
        return None
    return UTENTI.get(valore)


class Archivio:
    """Dashboard conservate sul server, in memoria. Il lock rende atomico il controllo della versione."""

    def __init__(self, dashboard=()):
        self._dashboard = {d.id: d for d in dashboard}
        self.lock = threading.Lock()

    def trova(self, dashboard_id):
        return self._dashboard.get(dashboard_id)

    def tutte(self):
        return list(self._dashboard.values())


def archivio_di_prova():
    """`D1` di `a1`, visibile al gruppo `vendite`; `D2` di `a2`, non visibile ad alcun utente."""
    return Archivio([
        Dashboard('D1', 'a1', v2.seed(), gruppi={'vendite'}),
        Dashboard('D2', 'a2', v2.seed()),
    ])
