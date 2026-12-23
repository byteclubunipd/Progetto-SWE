# Filtri della dashboard · #118

Aprire /frontend/index.html e scegliere Connetti e carica. La demo /frontend/filtri/ resta un esempio separato su dati simulati.

Il periodo globale è l'anno selezionato. La pivot usa lo stesso anno per evitare di confrontare un KPI annuale con una somma biennale. Provincia del punto di consegna, linea dell'articolo e agente della transazione si combinano in AND. Tutti rimuove una condizione. N/D corrisponde alla chiave -1 o a un attributo nullo. Un risultato vuoto cancella i valori precedenti. Ripristina filtri torna al 2025 senza vincoli aggiuntivi. Il controllo Canale agisce soltanto sulla pivot Tabulator e si azzera quando il canale non è più disponibile. Simple Table viene ricreata al cambio dei filtri globali e perde eventuali modifiche e filtri interni.

GET /db/filtri legge le dimensioni. POST /db/pivot accetta provincia, linea e agente come parametri interi opzionali. DuckDB filtra prima dell'aggregazione sulle 10,25 milioni di righe. Le sottoquery selezionano chiavi senza duplicare le vendite. Il browser riceve dati aggregati e deriva dalla stessa risposta KPI, grafici e tabelle. Il filtro locale opera sulle sole righe aggregate. Le risposte superate vengono scartate. L'endpoint /db/fatturato resta disponibile per il confronto senza filtri aggiuntivi.

## Verifica

Da PoC eseguire python -m pytest tests/db/test_filtri_118.py. Il test sceglie una combinazione esistente e confronta la pivot con una query indipendente. Verificare poi nella pagina il totale iniziale, due filtri insieme, la selezione di un solo canale locale e il ripristino. Il totale di riferimento per il 2025 è 2.835.208.827 € arrotondato. Il filtro locale lascia invariati gli altri widget. Il grafico gauge richiede un target positivo.

Il confronto T1a interroga separatamente /db/fatturato per lo stesso anno. Se provincia, linea o agente sono selezionati, il confronto viene segnalato come non applicabile perché tale endpoint accetta solo l’anno. Il test Python copre la combinazione delle tre dimensioni.
