#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

// NUMERAZIONE: le decisioni D84-D94 seguono quelle già citate come
// "VI 2026-12-23" nell'Analisi dei Requisiti v0.8.3. D95-D99 sono nel verbale
// interno del 2026-12-18, quindi qui si riprende da D100. Le azioni partono da
// A90 perché A83-A89 sono nello stesso verbale del 2026-12-18.

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-12-23",
  versione: false,
  autori: (EH,),
  mostraRegistro: false,
  redattore: EH,
  verificatore: RP,
  uso: "Interno",
  stato: "Approvato",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "15:30",
  oraFine: "16:30",
  responsabile: EH,
  scriba: RP,
  partecipanti: (
    EH + " (Responsabile)",
    RP + " (Analista)",
    MMI + " (Progettista)",
    LS + " (Progettista)",
    BG + " (Verificatore)",
  ),
  assenti: (
    MMO + " (Analista)",
  ),

  ordineDelGiorno: (
    [Situazione raggiunta nello sprint 3],
    [Conferma dei requisiti privi di una fonte nell'Analisi dei Requisiti],
    [Scelte aperte su utenti, dashboard, filtri e widget],
    [Requisiti desiderabili e opzionali],
    [Intervalli temporali non validi, indicatori delle schede KPI e valori di dettaglio dei requisiti],
    [Pianificazione dello sprint 4 durante le festività],
    [Rotazione dei ruoli],
  ),

  discussione: (
    (
      id: none,
      titolo: "Situazione raggiunta nello sprint 3",
      descrizione: [
        Il gruppo ha esaminato l'avanzamento dello sprint 3, dedicato al completamento dell'Analisi dei Requisiti e alle sperimentazioni per il Proof of Concept (PoC). Delle 22 issue associate allo sprint, 12 risultano completate e 10 ancora aperte.

        *Attività completate:*
        - Standard grafico, scelta della libreria Typst e diagrammi dei casi d'uso (issue \#112, \#125 e \#113);
        - Sperimentazione dei filtri, dell'esportazione in PDF e di quella in Excel (issue \#118, \#119 e \#120), integrate in `develop`;
        - Correzione dei grafici di Gantt e burndown del Piano di Progetto (issue \#130 e \#134);
        - Verbali del 2026-12-14 e diari di bordo del 2026-12-14 e del 2026-12-21 (issue \#123, \#124, \#110 e \#127).

        *Attività ancora aperte:*
        - Analisi dei Requisiti: i casi d'uso e i requisiti sono stati scritti; restano da integrare le decisioni dei verbali del 2026-12-23 e da completare la verifica (issue \#114, \#128 e \#129);
        - Schede KPI e mappe geografiche: i prototipi sono stati presentati a Ergon nell'incontro dello stesso giorno e vanno adeguati alle indicazioni ricevute (issue \#115, \#116 e \#117);
        - Ruoli utente e permessi dell'assistente AI (issue \#121);
        - Piano di Progetto, verbale interno del 2026-12-18 e Glossario (issue \#126, \#138 e \#90).

        Le sperimentazioni hanno mostrato che le singole funzionalità sono realizzabili. Sono però ancora separate tra loro: il passo successivo è riunirle in un'unica applicazione.
      ],
      decisione: none,
    ),
    (
      id: 84,
      titolo: "Conferma dei requisiti privi di fonte",
      descrizione: [
        Durante la stesura dell'Analisi dei Requisiti sono emersi requisiti non ricavati direttamente dal capitolato o dagli incontri con la proponente, e quindi privi di una fonte. Il gruppo li ha letti uno alla volta per confermarli.

        *Utenti e accesso:*
        - Logout dell'utente autenticato;
        - Generazione, alla creazione di un account, di una password di almeno 15 caratteri;
        - Elenco degli utenti per l'amministratore di gestione;
        - Presenza costante di almeno un amministratore di gestione attivo;
        - Password memorizzate come hash, comunicazioni tramite HTTPS e sessioni gestite tramite token.

        *Dashboard, widget e dati:*
        - Richiesta di conferma prima di uscire dall'editor con modifiche non salvate;
        - Stato vuoto per un widget senza dati, distinto da un errore;
        - Zoom e spostamento della mappa geografica;
        - Rimozione di un singolo filtro e azzeramento di tutti i filtri;
        - Risalita di livello dopo un'esplorazione di dettaglio (drill-up).

        *Assistente AI:*
        - Risposte alle interrogazioni mostrate nel pannello della chat, senza salvarle nella dashboard;
        - Segnalazione delle domande fuori ambito o prive di dati per rispondere;
        - Verifica della validità di una chiave API con una chiamata al fornitore;
        - Accesso ai soli dati delle dashboard accessibili all'utente.

        *Gestione degli errori:*
        - Segnalazione degli errori di esportazione, senza alterare la dashboard;
        - Avviso all'utente in caso di errore tecnico, senza perdere i dati inseriti;
        - Errore di un widget che non impedisce la consultazione degli altri;
        - Avviso all'utente in caso di problemi con il fornitore del modello linguistico, senza bloccare il resto della piattaforma.

        Il gruppo ha osservato che il PoC sarà ancora essenziale: la gestione completa dei casi limite riguarda l'MVP.
      ],
      decisione: [I requisiti elencati sono confermati come obbligatori.],
    ),
    (
      id: 85,
      titolo: "Creazione dell'amministratore di gestione iniziale",
      descrizione: [
        Al primo avvio la piattaforma non contiene account, quindi serve un modo per creare il primo amministratore di gestione. Sono state confrontate una procedura guidata e una configurazione iniziale con dati predefiniti da confermare.
      ],
      decisione: [Al primo avvio il sistema guida la creazione dell'amministratore di gestione, proponendo dati predefiniti che possono essere confermati o modificati e mostrando a schermo la password generata.],
    ),
    (
      id: 86,
      titolo: "Amministratori che possiedono dashboard",
      descrizione: [
        Il gruppo ha discusso che cosa fare quando si vuole disabilitare un amministratore, o retrocederlo a utente base, mentre possiede ancora delle dashboard. L'alternativa al blocco dell'operazione era il trasferimento automatico delle dashboard.
      ],
      decisione: [L'operazione viene bloccata finché le dashboard non sono state trasferite a un altro amministratore o eliminate. Il trasferimento non è automatico.],
    ),
    (
      id: 87,
      titolo: "Ordinamento dell'elenco delle dashboard",
      descrizione: [
        Il requisito prevedeva di mostrare la data dell'ultima modifica, ma di ordinare l'elenco per data di creazione. Il gruppo ha scelto di usare una sola data.
      ],
      decisione: [L'elenco mostra il titolo e la data dell'ultima modifica e può essere ordinato per l'uno o per l'altra, in ordine crescente o decrescente.],
    ),
    (
      id: 88,
      titolo: "Modifica concorrente di una dashboard",
      descrizione: [
        È stato esaminato il caso in cui due utenti modificano la stessa dashboard nello stesso momento. La proposta iniziale prevedeva di ricaricare la versione aggiornata oppure di salvare le proprie modifiche come nuova dashboard.

        Il gruppo ha preferito la soluzione più semplice e comune: il primo salvataggio viene accettato, mentre chi salva dopo viene avvisato e sceglie come procedere.
      ],
      decisione: [Se la dashboard è stata salvata nel frattempo da un altro utente, il sistema avvisa chi sta salvando, che può sovrascriverla con le proprie modifiche oppure scartarle.],
    ),
    (
      id: 89,
      titolo: "Combinazione dei filtri",
      descrizione: [
        La proposta iniziale combinava in OR i valori di uno stesso filtro e in AND i filtri diversi. Il gruppo ha discusso il caso di due filtri che agiscono sulla stessa dimensione con valori incompatibili, ad esempio la regione Veneto e la provincia di Milano.

        Se uno dei due prevalesse, l'utente potrebbe non accorgersi che l'altro non è stato applicato e analizzare dati diversi da quelli che crede di vedere. Una tabella vuota rende invece evidente l'incompatibilità, coerentemente con quanto indicato dalla proponente (D82).
      ],
      decisione: [I filtri si combinano in AND, anche quando agiscono sulla stessa dimensione, e nessuno prevale sugli altri. Una combinazione incompatibile restituisce un risultato vuoto.],
    ),
    (
      id: 90,
      titolo: "Requisiti desiderabili e opzionali",
      descrizione: [
        Il gruppo ha confermato anche le funzionalità che migliorano l'esperienza d'uso senza essere indispensabili.

        *Desiderabili:*
        - Data dell'ultimo aggiornamento dei dati di una dashboard;
        - Valore esatto degli elementi dei grafici e dei marker della mappa tramite tooltip;
        - Ordinamento delle righe di una tabella per colonna;
        - Espansione e compressione dei livelli di una tabella pivot;
        - Possibilità di nascondere e mostrare una serie o una fetta di un grafico dalla legenda, se la libreria di grafici lo consente.

        *Opzionali:*
        - Visualizzazione di un widget a schermo intero, tramite un pulsante sulla card;
        - Zoom su un intervallo dell'asse nei grafici a barre e a linee.
      ],
      decisione: [Le funzionalità elencate sono confermate con la priorità indicata.],
    ),
    (
      id: 91,
      titolo: "Accessibilità dell'interfaccia",
      descrizione: [
        È stato valutato un requisito sull'accessibilità dell'interfaccia, basato sulle linee guida WCAG 2.2 di livello AA, che riguarda il contrasto e l'utilizzo da tastiera.
      ],
      decisione: [Un contrasto adeguato e la possibilità di utilizzo da tastiera, secondo le WCAG 2.2 di livello AA, sono un requisito desiderabile.],
    ),
    (
      id: 92,
      titolo: "Intervallo temporale non valido",
      descrizione: [
        Il gruppo ha discusso il caso di un intervallo in cui la data di inizio è successiva alla data di fine. Oltre al rifiuto da parte del sistema, è stato proposto di prevenire l'errore nell'interfaccia: una volta scelta la data di inizio, le date precedenti non sono selezionabili come fine.
      ],
      decisione: [L'interfaccia impedisce di selezionare un intervallo non valido. Se un intervallo di questo tipo arriva comunque al sistema, viene rifiutato.],
    ),
    (
      id: 93,
      titolo: "Indicatori delle schede KPI",
      descrizione: [
        Dopo il confronto con la proponente sulle schede KPI (D78), il gruppo ha definito gli indicatori minimi da riportare nell'Analisi dei Requisiti. Ai quattro confermati dalla proponente (fatturato netto, margine medio ponderato, quantità e numero di intestatari) si aggiunge il numero di articoli.
      ],
      decisione: [Le schede KPI rendono disponibili almeno cinque indicatori: fatturato netto, margine medio ponderato, quantità, numero di clienti (intestatari distinti) e numero di articoli (articoli distinti).],
    ),
    (
      id: 94,
      titolo: "Valori di dettaglio dei requisiti",
      descrizione: [
        Il gruppo ha fissato i valori rimasti aperti per il caricamento progressivo delle tabelle (D38) e per i limiti di utilizzo dell'assistente AI (D69).
      ],
      decisione: [Le tabelle mostrano inizialmente 50 righe e ne caricano altre con lo scorrimento. I limiti dell'assistente AI sono calcolati su base mensile, sia a livello aziendale sia per singolo utente.],
    ),
    (
      id: 100,
      titolo: "Pianificazione dello sprint 4",
      descrizione: [
        Lo sprint 4 coincide in parte con le festività, quindi il gruppo ha previsto un carico di lavoro ridotto: 9 nuove issue, per circa 24 ore stimate, escluse le verifiche. Le riunioni interne settimanali sono sospese e riprenderanno nel nuovo anno (D58).

        Gli obiettivi dello sprint, in vista della milestone M3, sono l'avvio del PoC e l'avanzamento dei documenti. La milestone si concluderà con lo sprint 5.

        Per il PoC sono previste le seguenti attività:

        - Definire il perimetro e l'architettura (issue \#151);
        - Riorganizzare il codice in backend e frontend (issue \#152);
        - Unificare la specifica della dashboard e i dati dei widget (issue \#153);
        - Realizzare la dashboard in React (issue \#154);
        - Collegare l'assistente AI alla dashboard (issue \#155), attività a priorità bassa che può passare allo sprint 5.

        Per i documenti sono previste le seguenti attività:

        - Controllare l'Analisi dei Requisiti e raccogliere i dubbi per il professor Cardin (issue \#156);
        - Aggiornare metriche e strategia di test nel Piano di Qualifica (issue \#157);
        - Completare le norme di codifica e di test nelle Norme di Progetto (issue \#158);
        - Aggiornare il Piano di Progetto con le informazioni dello sprint 4 (issue \#159).

        Le attività sul codice dipendono dalla definizione del perimetro (issue \#151) e dall'integrazione dei prototipi delle schede KPI e delle mappe. Allo sprint 5 sono rimandati il salvataggio delle dashboard, le mappe, l'esportazione e l'avvio con Docker.

        Le attività ancora aperte dello sprint 3 vengono completate come residuo. Il mantenimento del Glossario (A40, issue \#90) prosegue nello sprint 4, mentre la verifica dei permessi dell'assistente AI (issue \#121) riprenderà nello sprint 5, quando la dashboard del PoC sarà disponibile.

        I rischi principali sono la disponibilità ridotta dei componenti durante le festività e la vicinanza tra il completamento del PoC, previsto entro il 2027-01-20 circa (D58), e gli esami del 2027-01-20 e del 2027-01-22. Il prossimo incontro di SAL con Ergon è fissato per il 2027-01-15.
      ],
      decisione: [Il gruppo adotta la pianificazione dello sprint 4 descritta, con carico ridotto e attività tracciate nelle issue dalla \#151 alla \#159.],
    ),
    (
      id: 101,
      titolo: "Rotazione dei ruoli",
      descrizione: [
        In vista dello sprint 4, il gruppo ha definito la nuova assegnazione dei ruoli in base alle attività pianificate. Poiché più di metà delle ore stimate riguarda il codice del PoC, sono previsti due Programmatori. #EH, uno dei due Programmatori, svolge anche il ruolo di Progettista per la sola issue \#151.

        La nuova assegnazione dei ruoli è la seguente:

        - Responsabile: #MMO;;
        - Amministratore: #LS;;
        - Analista: #MMI;;
        - Programmatore, e Progettista per la issue \#151: #EH;;
        - Programmatore: #BG;;
        - Verificatore: #RP.

        Per evitare sovrapposizioni tra i due Programmatori, #EH si occupa del perimetro del PoC, della specifica della dashboard e dell'assistente AI (issue \#151, \#153 e \#155), mentre #BG si occupa della riorganizzazione del codice e della dashboard in React (issue \#152 e \#154).

        #MMO non era presente alla riunione: il Responsabile uscente comunica l'assegnazione del nuovo ruolo.
      ],
      decisione: [Il gruppo adotta la nuova assegnazione dei ruoli per lo sprint 4: #MMO Responsabile, #LS Amministratore, #MMI Analista, #EH Programmatore e, per la issue \#151, anche Progettista, #BG Programmatore, #RP Verificatore.],
    ),
  ),

  statoAzioni: (
    ([A40], [In corso], [Mantenere aggiornato il Glossario (issue \#90)]),
    ([A56], [Completata], [Integrare nell'Analisi dei Requisiti le decisioni del SAL del 2026-12-14]),
    ([A57], [In corso], [Ripetere i test sulle tabelle pivot e completare la scelta della libreria]),
    ([A58], [Da verificare], [Gestire il contesto della chat con una finestra mobile o un riassunto]),
    ([A59], [In corso], [Configurare la nuova chiave API di Anthropic e confrontare i modelli]),
    ([A63], [In corso], [Aggiornare il Piano di Progetto per lo sprint 3 (issue \#126)]),
    ([A64], [Completata], [Redigere il diario di bordo del 2026-12-21 (issue \#127)]),
    ([A67], [Completata], [Uniformare i diagrammi dei casi d'uso (issue \#113)]),
    ([A68], [In corso], [Verificare la struttura dell'Analisi dei Requisiti (issue \#114)]),
    ([A69], [In corso], [Integrare i casi d'uso dell'autenticazione (issue \#128)]),
    ([A70], [In corso], [Integrare i casi d'uso della persistenza (issue \#129)]),
    ([A71], [Da adeguare (A79)], [Sperimentare le schede KPI (issue \#115)]),
    ([A72], [Da adeguare (A79)], [Sperimentare le mappe geografiche (issue \#117)]),
    ([A73], [Completata], [Prototipare il sistema di filtraggio dei dati (issue \#118)]),
    ([A74], [Completata], [Verificare l'esportazione in PDF di card e dashboard (issue \#119)]),
    ([A75], [Completata], [Verificare l'esportazione in Excel delle tabelle (issue \#120)]),
    ([A76], [In corso], [Verificare i permessi dei tre ruoli nell'assistente AI (issue \#121)]),
    ([A77], [Non svolto], [Ricevimento sull'Analisi dei Requisiti (D57)]),
    ([A83], [Completata], [Verificare i diagrammi dei casi d'uso aggiornati (A67, PR \#137)]),
    ([A84], [Completata], [Inserire nel diario di bordo il calendario delle attività fino alla RTB (issue \#127)]),
    ([A85], [Completata], [Verificare coordinate e valori numerici nei dati di prova per le mappe (issue \#117)]),
    ([A86], [Completata], [Riepilogare in una tabella i casi d'uso di errore]),
    ([A87], [Completata], [Controllare i casi d'uso dei grafici e segnalare le integrazioni necessarie]),
    ([A88], [Completata], [Chiedere a Ergon chiarimenti su confronto dei KPI e creazione manuale dei grafici e sollecitare la firma del verbale del 2026-12-14]),
    ([A89], [In corso], [Redigere il verbale interno del 2026-12-18 (issue \#138)]),
  ),

  azioni: (
    ([A90], [Redigere il verbale interno del 2026-12-23 (issue \#146)], EH, [2026-12-31], [D84-D94, D100, D101]),
    ([A91], [Riportare nell'Analisi dei Requisiti le decisioni della riunione], RP + ", " + MMO, [2026-12-31], [D84-D94]),
    ([A92], [Definire il perimetro e l'architettura del PoC (issue \#151)], EH, [2027-01-10], [D100, D101]),
    ([A93], [Riorganizzare il codice del PoC in backend e frontend (issue \#152)], BG, [2027-01-10], [D100, D101]),
    ([A94], [Unificare la specifica della dashboard e i dati dei widget (issue \#153)], EH, [2027-01-10], [D100, D101]),
    ([A95], [Realizzare la dashboard del PoC in React (issue \#154)], BG, [2027-01-10], [D100, D101]),
    ([A96], [Collegare l'assistente AI alla dashboard del PoC (issue \#155)], EH, [2027-01-10], [D100, D101]),
    ([A97], [Controllare l'Analisi dei Requisiti e raccogliere i dubbi per il professor Cardin (issue \#156)], MMI, [2027-01-10], [D100, D101]),
    ([A98], [Aggiornare metriche e strategia di test nel Piano di Qualifica (issue \#157)], LS, [2027-01-10], [D100, D101]),
    ([A99], [Completare le norme di codifica e di test nelle Norme di Progetto (issue \#158)], LS, [2027-01-10], [D100, D101]),
    ([A100], [Aggiornare il Piano di Progetto con le informazioni dello sprint 4 (issue \#159)], MMO, [2027-01-10], [D100, D101]),
  ),
  doc,
)
