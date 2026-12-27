# Esportazione XLSX dei widget tabellari · #120

Il comando Excel è disponibile su Tabulator e Simple Table. Grafici e KPI sono esclusi. Tabulator supporta il download XLSX con SheetJS. Per Simple Table il PoC dispone di exportToCSV. Il CSV non conserva i tipi di cella del foglio di calcolo. I due adattatori usano quindi lo stesso generatore SheetJS, già caricato nella pagina.

## Dati esportati

Il risultato atteso comprende tutte le pagine filtrate, in ordine di visualizzazione e con le sole colonne visibili. Tabulator legge getRows("active") e le colonne visibili. Simple Table legge getHeaders e getAllRows. Il comportamento effettivo di ordinamento e filtri dipende dalle API della versione installata e va controllato nel browser.

I numeri restano numeri. I valori nulli producono celle vuote. Una stringa AAAA-MM-GG che identifica una data valida viene convertita in data Excel. Un codice testuale nello stesso formato verrà quindi interpretato come data. Il generatore usa i dati disponibili nel browser e non interroga il database. L'esportazione senza righe viene bloccata.

## Verifiche riproducibili

Da PoC eseguire node frontend/export-excel.test.mjs. Il test simula le API delle tabelle e di SheetJS e controlla i valori passati al foglio, senza scrivere un file.

1. Aprire /frontend/index.html?testExcel=true senza connettersi al backend. Il campione contiene 25 righe. Dalla seconda pagina esportare e verificare che il foglio contenga 25 righe oltre alle intestazioni.
2. Ordinare per importo, nascondere una colonna e filtrare per Online. Verificare le cinque righe risultanti e il loro ordine. Provare un filtro senza risultati.
3. Riaprire /frontend/index.html senza parametri, connettersi al backend e confrontare entrambe le esportazioni con le tabelle correnti.
4. Aprire i file in Excel e LibreOffice Calc. Verificare intestazioni, accenti, date, celle vuote, valori negativi e zero. Registrare gli esiti nella PR.
