# PDF nella dashboard principale · #119

Aprire /frontend/index.html con il backend avviato e premere Connetti e carica.
Il modulo dashboard.mjs usa jsPDF e AutoTable della pagina principale. La demo in /frontend/pdf/ resta separata e usa dati simulati.

I KPI provengono dalla pagina. ECharts e Plotly generano PNG senza comandi. Tabulator fornisce le righe attive e Simple Table usa getAllRows con le intestazioni visibili. La pivot mantiene gli anni della specifica indipendentemente dall'anno dei KPI. Il PDF segue l'ordine visivo delle card in una colonna A4 con intestazioni ripetute. Non replica le dimensioni della griglia. Le immagini sono raster e le tabelle usano lo stile di stampa.

Eseguire node frontend/pdf/dashboard.test.mjs da PoC per controllare gli adattatori simulati. Nel browser confrontare le sette card con i PDF singoli e completo. Provare un filtro locale su ciascuna tabella e controllare che le righe escluse non compaiano anche oltre la prima pagina. Verificare in particolare getAllRows nella versione installata. Ripetere cambiando anno, tema, tipo di grafico e ordine delle card dopo il caricamento.
