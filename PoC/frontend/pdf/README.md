# Esportazione PDF · #119

Aprire index.html con una connessione Internet per caricare pdf-lib 1.17.1 da jsDelivr. Scegliere anno, canale e contenuto. Scarica PDF salva lo stesso file mostrato nell'anteprima. Se il browser non dispone di un lettore PDF integrato, aprire il file scaricato.

## Valutazione delle librerie del PoC

Analisi del codice di PoC/frontend su develop. Tabulator dispone nel PoC di jsPDF e AutoTable per esportare una tabella. Questa funzione da sola non compone il resto della dashboard. ECharts (getDataURL) e Plotly (toImage) producono immagini del singolo grafico. Per includerle in un documento servono anche impaginazione e gestione delle altre card. GridStack organizza i widget nel browser. Il PoC usa Simple Table con paginazione, quindi una cattura della sola pagina visibile rischia di omettere righe. Non sono stati eseguiti confronti prestazionali tra librerie.

## Decisione e limiti

Prototipo autonomo con dati simulati. snapshot seleziona tutte le righe per anno e canale, copia i dati e calcola somme in centesimi. generate compone testo selezionabile, barre vettoriali e righe su A4. I controlli restano fuori dal documento. Dopo una modifica il download viene sospeso e solo l'ultima richiesta può aggiornare l'anteprima. Le pagine successive ripetono filtri e intestazioni, senza spezzare le righe.

La composizione usa un layout di stampa dedicato con KPI, grafico a barre e tabella a quattro colonne. Non riproduce posizioni GridStack arbitrarie, temi, grafici interattivi o dati reali. Prevede i tre canali del campione, etichette brevi, importi positivi e caratteri WinAnsi. Per integrare il PoC occorre collegare lo stato filtrato dei widget al modello e aggiungere adattatori per altri tipi di grafico. Il PDF viene generato in memoria. Volumi maggiori richiedono ulteriori prove.

## Verifica

Nella cartella pdf eseguire npm install --no-save --package-lock=false pdf-lib@1.17.1 e node test.cjs. Per salvare i PDF di prova passare come argomento una directory esistente.

Provati quattro formati per tre scenari (2026 tutti, 2025 Online, anno senza dati). Verificati conteggi, somme e paginazione con Node. Controllati separatamente i testi estratti, i margini, l'ordine degli ID e l'assenza di comandi nel PDF. Dashboard 2026 con 120 righe su 5 pagine. Controllo visivo della prima pagina renderizzata. Resta da verificare nel browser il passaggio da un filtro all'altro e il download.
