# Filtraggio dati · Issue #118

Aprire index.html direttamente. Il prototipo autonomo usa 36 vendite simulate e non richiede API. Selezionare Nord e Hardware per ottenere 6 vendite. Selezionare Assente solo nel dettaglio per vedere una vendita, mentre gli altri widget continuano a rappresentarne sei.

## Modello e interazioni

Lo stato globale comprende from e to (date ISO inclusive), area, linea e agente. Ogni campo vuoto è neutro. La modifica è immediata. I criteri si combinano in AND. Il dettaglio applica un ulteriore vincolo locale sull’agente alle righe globali. Un conflitto svuota solo il dettaglio. Tutti rimuove un criterio, cancellare una data apre il relativo estremo e Azzera tutti ripristina anche il filtro locale.

A ogni modifica si riparte dalle righe originali. Il KPI somma il fatturato, il grafico lo raggruppa per area e la pivot incrocia area e linea. Le celle senza vendite valgono zero. La tabella mostra righe e subtotale locali. I valori categoriali nulli sono selezionabili come Assente. Le date e gli importi del campione sono sempre presenti. Con zero righe si svuotano i widget e il KPI mostra un trattino. Un intervallo invertito genera un messaggio specifico.

## Scelta tecnica

Per 36 righe il calcolo nel browser evita richieste di rete. La scansione cresce con le righe e il rendering del dettaglio con i risultati. Per dataset estesi si propone di inviare i criteri globali al server, aggregare alla fonte e paginare il dettaglio applicando il criterio locale prima della paginazione. Questa variante richiede misure sui dati reali e non è implementata.

## Verifica

Eseguire node test.mjs per i controlli con DOM simulato. Per il test nel browser installare Playwright con python -m pip install playwright e python -m playwright install chromium, poi eseguire python test.py. I test confrontano gli importi dei widget prima e dopo la combinazione e la rimozione dei criteri.
