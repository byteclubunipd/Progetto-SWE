
#import "/docs/5_Templates/verbale.typ": verbale
#import "/docs/5_Templates/base.typ": tutti, BG, EH, MMI, MMO, RP, LS

#show: doc => verbale(
  titolo: "Verbale riunione",
  data: "2026-11-27",
  versione: false,
  autori: (LS,),
  mostraRegistro: false,
  redattore: LS,
  verificatore: MMI,
  uso: "Interno",
  stato: "Approvato",

  tipoRiunione: "Riunione interna",
  luogo: "Canale vocale Discord",
  oraInizio: "14:30",
  oraFine: "17:00",
  responsabile: RP,
  scriba: LS,
  partecipanti: (
    RP + " (Responsabile)",
    EH + " (Amministratore)",
    BG + " (Analista)",
    MMI + " (Programmatore)",
    MMO + " (Progettista)",
    LS + " (Verificatrice)",
  ),
  assenti: (),

  ordineDelGiorno: (
    [Stato delle attività e attività da concludere],
    [Conclusione del primo sprint],
    [Risultati raggiunti durante il primo sprint],
    [Criticità riscontrate e individuazione delle azioni di miglioramento],
    [Pianificazione e organizzazione degli sprint successivi],
    [Definizione degli obiettivi del secondo sprint],
    [Proof of Concept, database e API aziendali],
    [Rotazione dei ruoli e distribuzione delle attività],
    [Data dell'incontro in presenza con Ergon],
    [Sospensione, ripresa e conclusione della riunione interna],
  ),

  discussione: (
    (
      id: 26,
      titolo: "Stato delle attività e attività da concludere",
      descrizione: [
        Il gruppo ha iniziato la riunione esaminando lo stato delle attività assegnate nei verbali precedenti e confrontando il lavoro svolto con quanto pianificato all'inizio del primo sprint.

        Sono state completate le principali attività relative alla redazione della documentazione, all'organizzazione del repository e allo studio preliminare delle tecnologie necessarie per la realizzazione del prodotto.

        In particolare, il gruppo ha preso in esame lo stato delle bozze dell'Analisi dei Requisiti, delle Norme di Progetto, del Piano di Progetto, del Piano di Qualifica e del Glossario. Sono stati inoltre considerati gli aggiornamenti apportati ai template documentali, l'integrazione dei riferimenti ai termini del Glossario e l'allineamento della documentazione pubblicata sul sito web.

        Restano da concludere alcune issue residue, principalmente relative alla verifica della documentazione, oltre alla redazione dei verbali del 2026-11-27, interno ed esterno, e del documento DDB_2026-11-30.

        È stata ribadita l'importanza di mantenere aggiornato lo stato delle issue sul repository, affinché tutti i membri possano avere una visione condivisa dell'avanzamento delle attività e individuare eventuali ritardi o impedimenti.

        È stato inoltre ricordato che i giorni di ritardo delle issue si compilano in automatico, in base alla data di chiusura dell'ultima issue o pull request.
      ],
      decisione: "Le attività residue vengono completate dagli incaricati nel rispetto delle scadenze previste, mantenendo aggiornato lo stato delle issue sul repository.",
    ),

    (
      id: 27,
      titolo: "Conclusione del primo sprint",
      descrizione: [
        Il primo sprint, iniziato l'11 novembre 2026, ha rappresentato una fase iniziale di organizzazione del gruppo, definizione dei processi di lavoro e acquisizione delle conoscenze necessarie per affrontare le successive attività progettuali.

        Il gruppo ha valutato il raggiungimento degli obiettivi inizialmente individuati, considerando sia le attività documentali sia quelle relative allo studio e alla sperimentazione delle tecnologie.

        La maggior parte delle issue pianificate è stata completata. Rimangono alcune issue residue, principalmente relative alla verifica della documentazione, che il gruppo prevede di completare entro la fine della settimana.

        La conclusione dello sprint costituisce inoltre un'occasione per analizzare l'efficacia del metodo di lavoro adottato e individuare possibili miglioramenti da introdurre nelle successive iterazioni.

        Il gruppo ha infine considerato quali risultati presentare durante il successivo incontro di SAL con Ergon.
      ],
      decisione: "Il primo sprint è dichiarato concluso, fatto salvo il completamento delle issue residue.",
    ),

    (
      id: none,
      titolo: "Risultati raggiunti durante il primo sprint",
      descrizione: [
        Il gruppo ha analizzato i principali risultati ottenuti durante il primo sprint, distinguendo gli aspetti organizzativi, documentali e tecnologici.

        Dal punto di vista organizzativo, il gruppo ha definito una prima struttura del proprio modo di lavorare, individuando le responsabilità associate ai diversi ruoli e acquisendo maggiore familiarità con gli strumenti utilizzati per la gestione del progetto.

        In particolare, sono stati raggiunti i seguenti risultati:

        - Definizione delle modalità di organizzazione delle attività attraverso issue, milestone e pull request;
        - Individuazione delle procedure di redazione, verifica e approvazione della documentazione;
        - Predisposizione e aggiornamento dei template documentali;
        - Redazione delle prime versioni dell'Analisi dei Requisiti, delle Norme di Progetto, del Piano di Progetto e del Piano di Qualifica;
        - Redazione e aggiornamento del Glossario;
        - Organizzazione della documentazione e della relativa pubblicazione sul sito web del gruppo;
        - Configurazione e sperimentazione del database a partire dai dati forniti dalla proponente;
        - Verifica preliminare delle API dei servizi LLM;
        - Studio della tecnologia Tailwind CSS e delle possibili soluzioni per lo sviluppo dell'interfaccia.

        Le attività svolte hanno consentito al gruppo di acquisire una conoscenza più concreta del capitolato e delle tecnologie coinvolte, riducendo alcune delle incertezze presenti all'inizio del progetto.


        Un risultato significativo del primo sprint riguarda anche la maggiore consapevolezza acquisita dal gruppo rispetto alla complessità del progetto. Le attività di studio e sperimentazione hanno permesso di passare da una comprensione prevalentemente teorica del capitolato a una conoscenza più concreta delle problematiche tecniche e organizzative da affrontare.

        La configurazione del database, la sperimentazione delle API e lo studio delle tecnologie per l'interfaccia costituiscono una prima riduzione dei rischi tecnologici, consentendo al gruppo di affrontare le successive scelte progettuali sulla base di esperienze pratiche.

        Parallelamente, la predisposizione della documentazione e la definizione del way of working hanno consentito di stabilire una base comune per la collaborazione tra i membri.

        Pur non avendo ancora raggiunto una fase avanzata di implementazione del prodotto, il gruppo considera il primo sprint un passaggio fondamentale per la costruzione delle basi metodologiche, organizzative e tecnologiche necessarie alla prosecuzione del progetto.

        Il gruppo dispone pertanto di una base organizzativa e tecnologica sulla quale impostare le attività del secondo sprint, con particolare attenzione all'Analisi dei Requisiti e alla realizzazione del Proof of Concept.
      ],
      decisione: none,
    ),

    (
      id: none,
      titolo: "Criticità riscontrate e individuazione delle azioni di miglioramento",
      descrizione: [
        Durante il confronto sull'andamento del primo sprint, il gruppo ha individuato alcune criticità legate principalmente alla pianificazione delle attività e all'adattamento a un modello di sviluppo agile.

        Trattandosi della prima esperienza di lavoro del gruppo secondo tale modalità organizzativa, non è stato sempre possibile individuare fin dall'inizio tutte le attività necessarie al raggiungimento degli obiettivi dello sprint.

        Alcune issue sono state definite durante lo svolgimento dello sprint, anziché nella fase iniziale di pianificazione. Questo ha reso più difficile ottenere una visione complessiva del carico di lavoro, valutare le dipendenze tra le attività e distribuire in modo efficace i compiti tra i membri.

        Un'ulteriore criticità riguarda la stima dell'impegno necessario per completare le attività. La limitata esperienza del gruppo non ha ancora consentito di determinare con precisione il numero di issue affrontabili durante uno sprint, né di prevedere adeguatamente il tempo necessario per la verifica e l'approvazione dei documenti.

        La presenza di attività residue relative alla verifica documentale ha inoltre evidenziato la necessità di considerare la verifica come parte integrante della pianificazione, evitando di concentrarla esclusivamente nella fase conclusiva dello sprint.

        Per affrontare tali criticità, il gruppo ha individuato le seguenti possibili azioni di miglioramento:

        - Definire gli obiettivi dello sprint prima di individuare le singole attività;
        - Predisporre le issue principali nella fase iniziale dello sprint;
        - Valutare preventivamente la complessità delle attività e le relative dipendenze;
        - Distinguere le attività prioritarie da quelle che possono essere eventualmente posticipate;
        - Distribuire il carico di lavoro tenendo conto dei ruoli e delle disponibilità dei membri;
        - Prevedere un margine temporale per eventuali imprevisti e attività di verifica;
        - Monitorare con maggiore regolarità lo stato di avanzamento delle issue;
        - Favorire la comunicazione tempestiva di eventuali difficoltà o impedimenti.

        L'obiettivo è rendere il processo di lavoro progressivamente più prevedibile, senza rinunciare alla flessibilità necessaria per gestire eventuali cambiamenti durante lo sviluppo del progetto.
      ],
      decisione: none,
    ),

    (
      id: 28,
      titolo: "Pianificazione e organizzazione degli sprint successivi",
      descrizione: [
        Alla luce delle criticità emerse durante il primo sprint, il gruppo ha discusso come migliorare la pianificazione delle successive iterazioni.

        Il secondo sprint avrà inizio il 2026-11-30 e sarà organizzato considerando un intervallo temporale di due settimane.

        Il gruppo intende adottare una pianificazione maggiormente orientata agli obiettivi, individuando innanzitutto i risultati che si desidera raggiungere entro la conclusione dello sprint e definendo successivamente le attività necessarie per conseguirli.

        La pianificazione degli sprint successivi sarà articolata secondo le seguenti fasi:

        + Individuazione degli obiettivi dello sprint, coerentemente con le milestone e con le esigenze del progetto;
        + Scomposizione degli obiettivi in attività concrete e verificabili;
        + Creazione delle issue necessarie al raggiungimento degli obiettivi individuati;
        + Valutazione delle priorità, della complessità e delle eventuali dipendenze tra le attività;
        + Assegnazione delle issue ai membri del gruppo, considerando i ruoli ricoperti e il carico di lavoro individuale;
        + Definizione delle scadenze e individuazione di un margine per eventuali imprevisti;
        + Monitoraggio dell'avanzamento delle attività durante lo sprint;
        + Valutazione finale dei risultati raggiunti e delle criticità riscontrate.

        Le issue dovranno descrivere in modo sufficientemente preciso il lavoro da svolgere, affinché ciascun membro possa comprendere il risultato atteso e le modalità con cui verificarne il completamento.

        Il gruppo ha inoltre discusso la possibilità di aumentare il numero di issue rispetto al primo sprint, tenendo conto delle conoscenze acquisite e della maggiore familiarità con gli strumenti di lavoro.

        Tale aumento non dovrà tuttavia compromettere la qualità delle attività svolte. Sarà quindi necessario considerare non soltanto il numero di issue, ma anche la loro complessità e il tempo richiesto per completarle.

        Nel primo sprint la domenica era stata mantenuta come giorno di buffer. Il gruppo intende continuare a prevedere un margine per la gestione di ritardi, imprevisti e attività di verifica.

Il gruppo intende modificare l'approccio adottato durante il primo sprint, passando da una pianificazione prevalentemente basata sulle singole attività a una pianificazione basata sui risultati attesi.

Prima di procedere con l'assegnazione dei ruoli e delle attività, sarà necessario individuare ciò che il gruppo intende concretamente ottenere entro la fine delle due settimane. A partire da tali obiettivi, verranno definite le issue necessarie, valutandone la priorità e le eventuali relazioni di dipendenza.

Una volta individuato il carico di lavoro complessivo, il gruppo procederà con la distribuzione dei ruoli e delle attività, cercando di garantire una ripartizione equilibrata dell'impegno e una maggiore coerenza tra le responsabilità assegnate e gli obiettivi dello sprint.

Particolare attenzione sarà dedicata alla formulazione delle issue, che dovranno identificare chiaramente l'attività da svolgere e il risultato atteso. In questo modo sarà possibile ridurre eventuali ambiguità e facilitare la successiva verifica del lavoro prodotto.

Durante lo sprint, il Responsabile monitorerà l'avanzamento delle attività e, qualora emergano impedimenti o nuove necessità, il gruppo valuterà l'opportunità di modificare la pianificazione senza compromettere gli obiettivi principali.

Al termine di ogni sprint, il gruppo intende dedicare un momento di confronto alla valutazione dei risultati raggiunti, delle attività eventualmente rimaste incomplete e delle criticità emerse, utilizzando tali informazioni come base per la pianificazione dello sprint successivo.

L'obiettivo non è rendere la pianificazione immutabile, ma ridurre il numero di modifiche dovute a una definizione iniziale insufficiente delle attività, mantenendo la flessibilità propria del modello agile.
    
      ],
      decisione: "Il gruppo adotta una pianificazione degli sprint orientata agli obiettivi, prevedendo la definizione iniziale delle issue, la valutazione delle priorità e la successiva assegnazione dei ruoli e delle attività. Il numero di issue del secondo sprint viene aumentato rispetto al primo. Il secondo sprint si concluderà il 2026-12-11.",
    ),

    (
      id: none,
      titolo: "Definizione degli obiettivi del secondo sprint",
      descrizione: [
        Il gruppo ha discusso gli obiettivi da perseguire durante il secondo sprint, tenendo conto dei risultati raggiunti nella precedente iterazione e delle attività previste dalla milestone relativa all'analisi dei requisiti e alla validazione tecnologica.

        L'obiettivo principale consiste nell'approfondire la comprensione del prodotto richiesto dalla proponente e individuare le funzionalità e le tecnologie necessarie per la realizzazione del Proof of Concept.

        Per quanto riguarda l'Analisi dei Requisiti, il gruppo intende approfondire i casi d'uso relativi alle funzionalità del sistema e procedere con l'individuazione e la classificazione dei requisiti.

        Particolare attenzione sarà dedicata ai requisiti funzionali obbligatori, alle funzionalità desiderabili, ai requisiti non funzionali e ai vincoli tecnologici e progettuali.

        Parallelamente, il gruppo intende proseguire le attività di validazione tecnologica, valutando le possibili soluzioni per lo sviluppo del frontend, la gestione del layout delle dashboard e la visualizzazione dei dati attraverso grafici.

        Un ulteriore obiettivo riguarda la sperimentazione delle capacità dei servizi LLM di elaborare richieste e produrre risposte coerenti con i dati messi a disposizione dalla proponente.

        Le attività documentali dovranno procedere parallelamente a quelle tecnologiche, mantenendo aggiornati il Piano di Progetto, il Glossario e gli altri documenti interessati dalle decisioni assunte durante lo sprint.

        Le attività saranno formalizzate attraverso le issue del repository, in modo da consentire la tracciabilità del lavoro svolto e il monitoraggio del raggiungimento degli obiettivi.
      ],
      decisione: none,
    ),

    (
      id: 29,
      titolo: "Proof of Concept, database e API aziendali",
      descrizione: [
        Con la conclusione del primo sprint, il gruppo ha rivolto la propria attenzione alle attività necessarie per la realizzazione del Proof of Concept.

        È emersa la necessità di chiarire il perimetro del Proof of Concept, individuando quali funzionalità dovranno essere dimostrate e quale livello di approfondimento sarà necessario raggiungere.

        Il gruppo ha osservato che il Proof of Concept non dovrà rappresentare una versione completa del prodotto finale, ma dovrà consentire di verificare la fattibilità delle principali soluzioni tecnologiche e ridurre i rischi associati alle scelte progettuali.

        A tal fine, si ritiene utile individuare le funzionalità essenziali del sistema, collegandole ai requisiti e alle attività di sperimentazione tecnologica.

        Il gruppo ha inoltre ripreso in esame il database e le API messi a disposizione da Ergon, già configurati e testati durante il primo sprint.

        Le attività precedentemente svolte hanno consentito di acquisire familiarità con la struttura dei dati, con l'utilizzo di Python per la loro elaborazione e con l'integrazione preliminare dei servizi LLM.

        Le successive sperimentazioni dovranno permettere di valutare la capacità del sistema di interagire con i dati disponibili e di produrre risultati coerenti con le richieste dell'utente.

        Per quanto riguarda le componenti di interfaccia, il gruppo intende valutare diverse soluzioni tecnologiche per il frontend, la gestione del layout e la rappresentazione grafica dei dati, prima di procedere con scelte definitive.

        È stata infine ribadita l'importanza di rispettare le modalità di gestione delle chiavi API stabilite durante la riunione del 2026-11-20, evitando la pubblicazione di informazioni riservate nel repository.
      ],
      decisione: "Le attività del Proof of Concept vengono pianificate nelle issue del secondo sprint, a partire dal database e dalle API messi a disposizione da Ergon e dalle attività di analisi e validazione tecnologica.",
    ),
    
(
  id: 30,
  titolo: "Rotazione dei ruoli e distribuzione delle attività",
  descrizione: [
    In vista dell'inizio del secondo sprint, il gruppo ha discusso la nuova assegnazione dei ruoli, tenendo conto degli obiettivi individuati, delle attività previste e delle regole di rotazione definite nelle Norme di Progetto.

    Rispetto al primo sprint, caratterizzato principalmente da attività organizzative e documentali, il secondo sprint richiederà un maggiore approfondimento dell'Analisi dei Requisiti e delle possibili soluzioni tecnologiche da adottare per la realizzazione del Proof of Concept.

    Per questo motivo, il gruppo ha ritenuto opportuno assegnare il ruolo di Analista a due membri, in modo da distribuire il carico di lavoro relativo alla definizione dei casi d'uso e all'individuazione dei requisiti.

    La nuova assegnazione dei ruoli è la seguente:

    - Responsabile: #BG;
    - Analisti: #EH e #LS;
    - Programmatrice: #MMO;
    - Progettista: #RP;
    - Verificatore: #MMI.

  ],
  decisione: "Il gruppo adotta la nuova assegnazione dei ruoli per il secondo sprint, prevedendo due Analisti e nessuna assegnazione esclusiva al ruolo di Amministratore. Le attività vengono distribuite attraverso le issue del repository in funzione degli obiettivi individuati.",
),

    (
      id: 31,
      titolo: "Incontro in presenza con Ergon",
      descrizione: [
        Il gruppo ha discusso la possibilità di organizzare un incontro in presenza presso la sede della proponente Ergon Informatica S.r.l.

        L'incontro rappresenterebbe un'occasione per approfondire il confronto con la proponente, chiarire eventuali dubbi relativi al prodotto richiesto e condividere i progressi raggiunti durante le attività di analisi e sperimentazione tecnologica.

        Considerando le disponibilità dei membri e la pianificazione delle attività progettuali, il gruppo ha individuato come data preferibile il 2026-12-18.

        La data dovrà essere concordata con la proponente durante il successivo incontro esterno, tenendo conto delle disponibilità aziendali.

        Qualora la data venga confermata, il gruppo potrà organizzare le attività precedenti all'incontro in modo da predisporre il materiale necessario e individuare gli eventuali argomenti da approfondire con la proponente.
      ],
      decisione: "Il gruppo propone a Ergon il 2026-12-18 come data per l'incontro in presenza, in attesa di conferma da parte della proponente.",
    ),

    
(
  id: none,
  titolo: "Sospensione, ripresa e conclusione della riunione interna",
  descrizione: [
    Alle ore 15:30 il gruppo ha temporaneamente sospeso la riunione interna sul canale vocale Discord per partecipare all'incontro di SAL con la proponente Ergon Informatica S.r.l., svoltosi sulla piattaforma Microsoft Teams.

    Durante l'incontro con la proponente sono stati presentati i risultati raggiunti nel corso del primo sprint, le attività di sperimentazione relative al database e alle API e la pianificazione delle successive attività progettuali.

    Al termine della riunione esterna, alle ore 16:00, il gruppo ha ripreso la riunione interna sul canale vocale Discord.

    La seconda parte della riunione è stata dedicata al confronto sulle osservazioni emerse durante l'incontro con la proponente, alla definizione delle attività da affrontare nel secondo sprint e al perfezionamento delle modalità di pianificazione e distribuzione del lavoro.

    Il gruppo ha infine riepilogato le decisioni assunte e le attività da svolgere, con particolare attenzione agli obiettivi del secondo sprint, alla rotazione dei ruoli e alle scadenze previste.

    La riunione interna si è conclusa alle ore 17:00.
  ],
  decisione: none,
),

  ),

  statoAzioni: (
    ([A13], [Completata], [Allineare vista web]),
    ([A14], [Completata], [Bozza Analisi dei requisiti]),
    ([A15], [Completata], [Bozza Norme di Progetto]),
    ([A16], [Completata], [Bozza Piano di Progetto]),
    ([A17], [Completata], [Bozza Piano di Qualifica]),
    ([A18], [Completata], [Redazione Glossario]),
    ([A20], [Completata], [Creare e testare il database relazionale con i dati CSV tramite Python e testare le chiavi API tramite FastAPI fornite dall'azienda]),
    ([A24], [Completata], [Studiare la tecnologia Tailwind CSS e individuare eventuali alternative comuni al gruppo]),
    ([A25], [Completata], [Testare la tecnologia Tailwind CSS]),
    ([A26], [Completata], [Ricercare le fonti ufficiali per le tecnologie da utilizzare]),
    ([A28], [Completata], [Preparare diario di bordo del 2026-11-23]),
    ([A29], [Completata], [Redigere verbale interno del 2026-11-20]),
    ([A30], [Completata], [Evidenziare termini da glossario nel Piano di Progetto]),
    ([A31], [Completata], [Evidenziare termini da glossario nelle Norme di Progetto]),
    ([A32], [Completata], [Evidenziare termini da glossario nell'Analisi dei requisiti]),
    ([A33], [Completata], [Aggiornare i template in modo da supportare i termini da glossario]),
    ([A34], [Completata], [Inserire il file .env.example come placeholder per il file delle chiavi API]),
  ),

  
  azioni: (
    (
      [A35],
      [Redigere verbale interno del 2026-11-27],
      LS,
      [2026-12-02],
      [D26],
    ),
    (
      [A36],
      [Redigere verbale esterno del 2026-11-27],
      MMO,
      [2026-12-02],
      [D26],
    ),
    (
      [A37],
      [Aggiungere il documento DDB_2026-11-30],
      BG,
      [2026-11-29],
      [D26],
    ),
    (
      [A40],
      [Mantenere aggiornato il Glossario (issue \#90)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A41],
      [Aggiornare il Piano di Progetto (issue \#91)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A42],
      [Definire i casi d'uso dell'autenticazione (issue \#93)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A43],
      [Definire i casi d'uso per la persistenza (issue \#94)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A44],
      [Definire i requisiti funzionali obbligatori (issue \#95)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A45],
      [Testare e valutare le risposte AI in relazione ai dati disponibili (issue \#96)],
      [Da assegnare],
      [2026-12-11],
      [D29],
    ),
    (
      [A46],
      [Valutare i framework frontend (issue \#97)],
      [Da assegnare],
      [2026-12-11],
      [D29],
    ),
    (
      [A47],
      [Sperimentare i framework frontend (issue \#98)],
      [Da assegnare],
      [2026-12-11],
      [D29],
    ),
    (
      [A48],
      [Valutare le librerie di layout (issue \#99)],
      [Da assegnare],
      [2026-12-11],
      [D29],
    ),
    (
      [A49],
      [Valutare le librerie di charting (issue \#100)],
      [Da assegnare],
      [2026-12-11],
      [D29],
    ),
    (
      [A50],
      [Definire i requisiti funzionali desiderabili (issue \#102)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A51],
      [Definire i requisiti non funzionali (issue \#104)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
    (
      [A52],
      [Definire i requisiti di vincolo (issue \#106)],
      [Da assegnare],
      [2026-12-11],
      [D28],
    ),
  ),
  doc,
)