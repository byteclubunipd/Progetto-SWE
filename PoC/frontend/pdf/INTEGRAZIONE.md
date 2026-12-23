# Esportazione PDF dalla dashboard · #119

Aprire /frontend/index.html, connettersi al backend e selezionare PDF sulla singola card oppure Esporta dashboard PDF. Il modulo dashboard.mjs usa jsPDF già caricato dalla pagina. La demo in /frontend/pdf/ usa invece pdf-lib e dati simulati.

## Contenuto

Il documento A4 raggruppa i KPI, poi le tabelle e infine i grafici. I valori dei KPI sono quelli visualizzati. Gli anni delle tabelle sono riportati nelle intestazioni delle colonne e possono differire dall’anno dei grafici. Tabulator usa le righe attive e le colonne visibili. Simple Table usa getHeaders e getAllRows per leggere le righe oltre la pagina corrente. I comandi e i menu non vengono disegnati.

Il layout di stampa è indipendente dalla griglia. Le barre vengono ridisegnate in orizzontale a partire dalle serie, con etichette complete. Gli altri grafici sono immagini PNG. Le tabelle ripetono l’intestazione a ogni salto di pagina. Per contenuti molto larghi il testo viene ridotto e può perdere leggibilità. I font standard hanno repertorio limitato.

## Verifica

Da PoC eseguire node frontend/pdf/dashboard.test.mjs. Il test degli adattatori e dell’impaginazione usa oggetti simulati. Per la verifica in browser confrontare i sette PDF singoli con la dashboard completa, cambiare anno e filtrare una tabella. Controllare righe, ordine, colonne visibili, valori, grafici e assenza di comandi. I test della demo autonoma non sostituiscono questa verifica.
