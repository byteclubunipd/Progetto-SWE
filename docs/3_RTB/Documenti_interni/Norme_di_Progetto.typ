#import "/docs/5_Templates/documento.typ": *
#import "/docs/5_Templates/base.typ": riempimentoTabella
#import "/docs/3_RTB/Documenti_interni/Glossario.typ": termini

// Norme di Progetto
// Nomenclatura: Norme_di_Progetto vx.y.z.typ

#show: documento.with(
  titolo: "Norme di progetto",
  mostraRegistro: true,
  versione: "0.6.1",
  stato: "In redazione",
  redazione: (EH,RP,MMO),
  verifica: (LS,BG),
  approvazione: "",
  uso: "Interno",
  destinatari: "Tutti i componenti del gruppo ByteClub",
  proprietario: "ByteClub",
  registroModifiche: (
    ("0.6.1", "2026-12-26", "Unite le versioni 0.5.4 e 0.6.0.", MMO, BG),
    ("0.6.0", "2026-12-22", "Recepite le decisioni dei verbali dal 2026-11-13 al 2026-12-14: pianificazione degli sprint, regole sulle issue, rotazione dei ruoli, incontri di SAL, verbali e trascrizione, uso dei servizi LLM, export della project board. Aggiunta la distinzione tra scenari alternativi e di errore. Corretti i comandi di installazione e i percorsi.", EH, BG),
    ("0.5.4", "2026-12-23", "Definiti i casi d'uso di errore, associati all'attore senza «extend», e la rinumerazione dei casi d'uso eliminati prima dell'approvazione. Aggiornati di conseguenza i diagrammi di dettaglio.", RP, BG),
    ("0.5.3", "2026-12-23", "Aggiunte le regole sulle fonti dei requisiti e sul codice di un requisito che cambia priorità.", RP, BG),
    ("0.5.2", "2026-12-22", "Aggiunti nella sezione Diagrammi i diagrammi di dettaglio dei sottocasi e il caso d'uso con il titolo letto dai dati.", RP, BG),
    ("0.5.1", "2026-12-18", "Aggiunte nella sezione Diagrammi le regole sui diagrammi per area e sui percorsi dei diagrammi di attività, e il loro inserimento nell'Analisi dei Requisiti.", RP, BG),
    ("0.5.0", "2026-12-16", "Definita la nomenclatura di requisiti e casi d'uso e la loro gestione nel sorgente. Aggiornata la sezione Diagrammi.", RP, BG),
    ("0.4.1", "2026-12-15", "Aggiunta della sezione Diagrammi: stile grafico, leggibilità e uso del template dei casi d'uso.", RP, BG),
    ("0.4.0", "2026-11-28", "Riorganizzazione del documento e correzione degli errori evidenziati.", EH, LS),
    ("0.3.1", "2026-11-27", "Evidenziazione dei termini da Glossario.", EH, LS),
    ("0.3.0", "2026-11-20", "Aggiornamento delle norme per project board, issue, conteggio ore, gestione delle chiavi API e utilizzo del Glossario.", EH, LS),
    ("0.2.0", "2026-11-16", "Integrazione delle norme relative a gitflow, gestione della documentazione, typst, build, testing e nomenclatura dei commit.", EH, LS),
    ("0.1.0", "2026-11-13", "Prima stesura del documento.", EH, LS),
  ),
  indice: true,
  glossario: termini,
  tabelle: true,
)

= Introduzione

== Scopo del documento

Il presente documento definisce le norme, le procedure e gli strumenti adottati dal gruppo ByteClub per organizzare e gestire le attività relative allo @sviluppo del progetto SmartDashboard.

Le norme hanno lo scopo di stabilire un metodo di lavoro condiviso, favorire la collaborazione tra i componenti e garantire uniformità nello svolgimento delle attività e nella produzione dei prodotti di progetto. Il documento costituisce un riferimento operativo per tutti i membri del gruppo e può essere aggiornato durante il ciclo di vita del progetto in seguito a nuove esigenze o a miglioramenti concordati.

== Scopo del prodotto

Il progetto SmartDashboard, proposto da Ergon Informatica S.r.l., consiste nella realizzazione di una piattaforma di Business Intelligence (BI) end-to-end, self-service e potenziata dall'@intelligenza-artificiale, destinata a supportare l'analisi dei dati aziendali e i processi decisionali.

La piattaforma deve coprire l'intero percorso del dato: dal recupero delle informazioni dal gestionale aziendale (ERP), alla loro conservazione e trasformazione, fino alla consultazione e all'esplorazione mediante @dashboard interattive. L'architettura di riferimento descritta nel @capitolato prevede tre livelli principali:

- *Raw Data Store:* raccoglie una copia fedele e storicizzata dei dati grezzi provenienti dal gestionale;
- *Data Warehouse:* ospita i dati puliti, trasformati e organizzati secondo un modello dimensionale ottimizzato per l'analisi;
- *Web App:* comprende @backend e @frontend e mette a disposizione degli utenti le @funzionalita di consultazione e costruzione delle @dashboard.

La web application deve consentire agli utenti autenticati di creare e personalizzare autonomamente le proprie @dashboard tramite un'interfaccia @drag-and-drop, disponendo e ridimensionando @widget su una griglia. La libreria di visualizzazioni prevista comprende grafici, indicatori @kpi, @gauge, tabelle, tabelle pivot e mappe geografiche. Sono inoltre previste @funzionalita di filtraggio interattivo, personalizzazione dell'interfaccia, persistenza delle configurazioni ed esportazione dei contenuti in formati quali PDF ed @excel:cap.

Un elemento distintivo del prodotto è il layer di @intelligenza-artificiale, basato su un modello linguistico (@llm), che opera nel contesto dei dati e delle @dashboard disponibili sulla piattaforma. Le capacità individuate dal @capitolato comprendono la generazione di visualizzazioni a partire da richieste in linguaggio naturale, la produzione di insight automatici, l'assistenza alla @progettazione delle @dashboard e, come estensione, la spiegazione su richiesta di indicatori e grafici.

Le presenti @norme-di-progetto:cap definiscono le procedure, le convenzioni e gli strumenti adottati dal gruppo ByteClub per organizzare e gestire le attività necessarie alla realizzazione di SmartDashboard. La descrizione dettagliata dei requisiti e delle scelte progettuali è demandata ai documenti specifici di progetto.
== Glossario

La terminologia tecnica e organizzativa utilizzata nel documento è definita nel @glossario:cap di progetto. I termini presenti nel @glossario:cap sono evidenziati nella documentazione e collegati alla relativa definizione.

Chi redige o modifica un documento deve verificare che i termini utilizzati siano coerenti con quelli già definiti. I nuovi termini rilevanti devono essere segnalati per l'inserimento nel @glossario:cap.

La marcatura dei termini non deve essere applicata all'interno di comandi, percorsi e frammenti di codice, perché ne altererebbe il contenuto.

== Riferimenti

=== Normativi

I riferimenti normativi comprendono le norme, gli standard e i vincoli contrattuali applicabili al progetto. L'elenco puntuale deve essere mantenuto coerente con i riferimenti indicati negli altri documenti di progetto e con le indicazioni del @proponente. I riferimenti attualmente adottati sono:

- Regolamento del @progetto didattico di Ingegneria del Software, anno accademico 2026/2027 (#link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")[testo del regolamento]);
- @capitolato C7 - SmartDashboard e documentazione tecnica di Ergon Informatica S.r.l. (#link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf")[testo del capitolato]);
- standard ISO/IEC/@ieee 12207, usato come riferimento per i @processo:pl del ciclo di vita del software.

=== Informativi

Il @capitolato *C7-SD – SmartDashboard: piattaforma di Business Intelligence self-service potenziata da AI*, fornito da Ergon Informatica S.r.l., costituisce il riferimento principale per gli obiettivi, i requisiti e l'architettura di riferimento del prodotto.

Sono riferimenti informativi i documenti e le risorse utilizzati per comprendere il dominio, le tecnologie e le modalità di realizzazione del prodotto. Rientrano in questa categoria i materiali forniti dal @proponente, la documentazione ufficiale degli strumenti adottati e gli altri documenti interni del gruppo.

= Processi Primari

== Fornitura

Il gruppo ByteClub svolge le attività di fornitura in coordinamento con il @proponente Ergon Informatica S.r.l.

Il responsabile costituisce il principale riferimento per i rapporti con il @proponente e coordina la preparazione degli incontri, la raccolta delle informazioni e la comunicazione delle decisioni. Prima di ogni incontro devono essere individuati gli argomenti da discutere e, quando necessario, predisposte domande e richieste di chiarimento.

Le decisioni e le informazioni rilevanti emerse dagli incontri devono essere riportate nei verbali e nei documenti pertinenti. Le attività conseguenti devono essere assegnate ai componenti responsabili e, quando possibile, registrate come @issue con una scadenza.

Gli incontri di @sal con il @proponente si tengono indicativamente ogni due settimane, al termine degli @sprint e preferibilmente di venerdì. Data e orario vengono concordati di volta in volta, tenendo conto delle disponibilità di entrambe le parti, e il responsabile li comunica via email al @proponente. Durante l'incontro il gruppo presenta i risultati dello @sprint e discute i dubbi emersi.

Le decisioni prese con il @proponente che riguardano il prodotto devono essere riportate nell'@analisi-dei-requisiti e nelle @issue interessate, che vengono aggiornate anche nella priorità.

Il gruppo deve mantenere allineati gli obiettivi di progetto, i vincoli concordati con il @proponente e la @pianificazione delle attività.

== Sviluppo

Il @processo di @sviluppo comprende le attività necessarie alla realizzazione del prodotto, dalla comprensione dei requisiti fino alla verifica del prodotto integrato.

Le attività devono essere pianificate e assegnate in modo da rendere identificabili l'obiettivo, il responsabile, il risultato atteso e le eventuali dipendenze. La project board @github costituisce il riferimento operativo per il monitoraggio delle attività.

=== Analisi dei requisiti

L'@analisi-dei-requisiti ha lo scopo di individuare e descrivere le esigenze e i vincoli del prodotto.

I requisiti devono essere formulati in modo chiaro, non ambiguo e verificabile. Quando necessario, il gruppo deve richiedere chiarimenti al @proponente prima di procedere con la @progettazione o l'implementazione.

Le informazioni raccolte devono essere documentate nell'@analisi-dei-requisiti. Ogni requisito deve poter essere identificato e collegato, per quanto possibile, alle attività di @progettazione, @sviluppo e verifica che ne derivano.

Eventuali modifiche ai requisiti devono essere comunicate al gruppo, valutate e tracciate secondo il @processo di gestione dei cambiamenti.

==== Nomenclatura dei requisiti

Ogni requisito è identificato da un codice univoco nel formato:

`R[Tipo][Priorità][Numero]`

dove il Tipo può essere:

- `F`: funzionale;
- `Q`: di qualità;
- `P`: prestazionale;
- `V`: di vincolo;

e la Priorità può essere:

- `OB`: obbligatorio;
- `DE`: desiderabile;
- `OP`: opzionale.

Il Numero dipende dal tipo di requisito:

- per i requisiti funzionali è composto da area e progressivo, separati da un punto. L'area identifica il gruppo di funzionalità (ad esempio 3 per la creazione e gestione delle @dashboard) ed è la stessa per tutte le priorità; il progressivo parte da 1 all'interno di ciascuna combinazione di area e priorità;
- per gli altri requisiti è un progressivo che parte da 1 all'interno di ciascuna combinazione di tipo e priorità.

#figure(
  table(
    columns: (1fr, 2fr),
    fill: riempimentoTabella,
    [#strong[Codice]], [#strong[Significato]],
    [`RFOB3.2`], [Requisito funzionale obbligatorio, area 3, secondo dell'area.],
    [`RFDE7.1`], [Requisito funzionale desiderabile, area 7, primo dell'area.],
    [`RQOB4`], [Quarto requisito di qualità obbligatorio.],
    [`RPDE2`], [Secondo requisito prestazionale desiderabile.],
    [`RVOB1`], [Primo requisito di vincolo obbligatorio.],
  ),
  caption: [Esempi di codici dei requisiti],
)

Dopo l'approvazione dell'@analisi-dei-requisiti un codice non viene riassegnato: se un requisito è eliminato, il suo numero resta inutilizzato.

Poiché la priorità fa parte del codice, un requisito che cambia priorità riceve un nuovo codice, con il primo progressivo libero della nuova combinazione di area e priorità. Il vecchio codice segue la regola dei requisiti eliminati.

==== Fonti dei requisiti

Ogni requisito indica almeno una fonte, che ne giustifica l'esistenza e gli eventuali valori numerici. Sono fonti ammesse:

- il @capitolato, indicandone la sezione;
- un verbale esterno o una comunicazione scritta del @proponente;
- uno standard o una guida di riferimento riconosciuta, come NIST, OWASP o WCAG;
- il verbale interno in cui il gruppo ha confermato il requisito, per le scelte del gruppo: conseguenze tecniche di decisioni già prese, buone pratiche di qualità, sicurezza e usabilità.

I verbali si citano con la data e il codice della decisione, ad esempio «VE 2026-12-14, D43». Un requisito senza fonte non è ancora concordato: va confermato dal gruppo in una riunione interna o, se introduce un comportamento o un valore visibile agli utenti, dal @proponente.

==== Nomenclatura dei casi d'uso

I casi d'uso sono identificati da un ID gerarchico nel formato:

`UC_[NN]` oppure `UC_[NN].[M]`, `UC_[NN].[M].[K]`, ...

`NN` è il progressivo a due cifre del caso d'uso principale. Ogni ulteriore livello, separato da un punto, è il progressivo di un sottocaso d'uso all'interno del padre. Ad esempio `UC_01.2` è il secondo sottocaso di `UC_01` e `UC_01.2.1` è il primo sottocaso di `UC_01.2`.

Sono sottocasi i casi d'uso che dettagliano, estendono o specializzano un caso d'uso padre e non hanno significato senza di esso (ad esempio la visualizzazione di un errore di autenticazione). Un obiettivo che l'@attore può perseguire in modo autonomo è un caso d'uso principale.

I casi d'uso di errore descrivono un esito in cui il caso d'uso di partenza non raggiunge le proprie postcondizioni di successo. Sono casi d'uso a sé, con precondizioni, trigger e postcondizioni propri, e nei diagrammi sono associati direttamente all'@attore: non si collegano al caso d'uso di partenza con «extend». Un'estensione aggiunge comportamento a un caso d'uso che resta responsabile delle proprie postcondizioni, e chi la modella deve fare attenzione a non modificarne lo scenario principale o le postcondizioni (#link("https://www.math.unipd.it/~rcardin/swea/2022/Diagrammi%20Use%20Case.pdf")[R. Cardin, Diagrammi dei casi d'uso], diapositive 22-23); un errore invece termina senza raggiungerle. Per la tracciabilità un caso d'uso di errore è numerato come sottocaso del caso d'uso in cui si verifica, viene richiamato nei suoi scenari di errore e, nel sorgente, indica quel caso d'uso nel campo `errore-di`.

Quando un caso d'uso viene eliminato prima dell'approvazione dell'@analisi-dei-requisiti, i casi d'uso successivi si rinumerano, insieme ai riferimenti, perché non restino numeri liberi.

==== Scenari alternativi e scenari di errore

Nella descrizione di un caso d'uso gli scenari alternativi e gli scenari di errore sono riportati in voci distinte:

- gli *scenari alternativi* raggiungono le stesse postcondizioni dello scenario principale seguendo un percorso diverso;
- gli *scenari di errore* descrivono i casi in cui le postcondizioni dello scenario principale non vengono raggiunte. Ogni scenario di errore rimanda al caso d'uso che lo rappresenta, il quale ha postcondizioni proprie.

I casi d'uso di errore usano la stessa codifica degli altri casi d'uso e sono numerati come sottocasi del caso d'uso a cui appartengono, senza una serie separata. Sono inoltre raccolti in una tabella di riepilogo nell'@analisi-dei-requisiti.

==== Gestione di requisiti e casi d'uso nel sorgente

L'@analisi-dei-requisiti è divisa in due file, nella cartella `docs/3_RTB/Documenti_esterni/Analisi_dei_requisiti/`:

- `_requisiti_e_casi_duso.typ` contiene i dati dei requisiti e dei casi d'uso e le funzioni che li impaginano;
- `Analisi_dei_Requisiti.typ` contiene il testo del documento, i diagrammi e l'impaginazione.

Ogni requisito e ogni caso d'uso è scritto una sola volta, nella sezione dei dati del primo file. Tabelle per tipo e priorità, schede dei casi d'uso, matrici di tracciamento, riepilogo e link sono generati in compilazione e non devono essere scritti o aggiornati a mano. In particolare:

- per aggiungere un requisito si aggiunge una voce alla lista `requisiti`;
- per aggiungere un caso d'uso si aggiunge una voce alla lista `casi-uso`, dopo il suo eventuale padre; i campi disponibili sono i parametri della funzione `scheda-uc`;
- il collegamento tra un requisito e i casi d'uso si indica soltanto nel campo `uc` del requisito: i requisiti associati a un caso d'uso sono ricavati da lì;
- nel testo un caso d'uso si cita con `@uc-[ID]`, ad esempio `@uc-01.2`;
- i diagrammi si assegnano ai casi d'uso in `Analisi_dei_Requisiti.typ`, nella chiamata `lista-casi-uso(diagrammi: (..), attivita: (..))`: `diagrammi` associa all'ID di un caso d'uso la figura da mostrare sotto il suo titolo, `attivita` il diagramma di attività da mostrare in fondo alla sua scheda (si veda la sezione Diagrammi).

La compilazione si interrompe con un messaggio di errore in caso di codici duplicati, codici non conformi alla nomenclatura o collegamenti a casi d'uso inesistenti.

=== Progettazione

La @progettazione definisce le soluzioni architetturali e tecniche con cui soddisfare i requisiti individuati.

Le scelte progettuali devono essere documentate in modo comprensibile e coerente con i requisiti, tenendo conto dei vincoli tecnologici, delle dipendenze e delle caratteristiche del prodotto.

Le decisioni che incidono significativamente sull'architettura o sulle tecnologie adottate devono essere condivise con il gruppo e, quando opportuno, sottoposte al confronto con il @proponente.

=== Codifica

La codifica consiste nella realizzazione delle @funzionalita previste mediante il codice sorgente.

I componenti devono attenersi agli standard di progetto descritti nella sezione dedicata, utilizzare il @repository condiviso e sviluppare le modifiche su branch dedicati, evitando di apportare modifiche direttamente ai branch principali.

Il codice deve essere organizzato in modo leggibile e mantenibile. Le modifiche devono essere circoscritte e coerenti con l'attività assegnata. Quando disponibili, devono essere aggiunti o aggiornati @test automatici relativi alle @funzionalita realizzate.

Le credenziali e le informazioni riservate non devono essere inserite nel codice sorgente o nel @repository.

=== Integrazione

L'integrazione consiste nell'unione delle modifiche realizzate dai diversi componenti e nella verifica della loro compatibilità.

Le modifiche sviluppate su branch dedicati vengono proposte mediante @pull-request:cap. Ogni @pull-request:cap deve avere un titolo descrittivo, spiegare lo scopo delle modifiche e indicare le @issue eventualmente collegate.

Prima dell'integrazione devono essere controllati la coerenza delle modifiche, il corretto funzionamento dei prodotti interessati e l'eventuale presenza di regressioni. L'integrazione in `develop` avviene dopo la revisione e l'approvazione; l'integrazione in `main` avviene quando la versione è considerata stabile e pronta per il rilascio.

In caso di conflitto, il componente coinvolto deve analizzare le modifiche in contrasto e risolverle preservando il lavoro valido degli altri componenti. Se necessario, deve confrontarsi con gli autori delle modifiche interessate. Non devono essere eliminate o sovrascritte modifiche altrui senza averne verificato il contenuto e l'impatto.

=== Testing

Il testing ha lo scopo di individuare malfunzionamenti e verificare che il comportamento del prodotto sia coerente con quanto previsto.

I @test devono essere definiti in relazione ai requisiti e alle @funzionalita implementate. Quando disponibili, devono essere automatizzati e mantenuti aggiornati insieme al codice.

Per la pipeline di generazione della documentazione sono presenti @test automatici nel file `test/test_build_documents.py`. I @test controllano la compilazione, il catalogo HTML, i collegamenti e la gestione degli errori senza richiedere la compilazione effettiva dei documenti @typst.

I @test della pipeline possono essere eseguiti dalla cartella principale del @repository mediante:

```bash
python -m unittest discover -s test -p "test_build_documents.py" -v
```

Prima di aprire una @pull-request:cap è consigliato eseguire i @test automatici e, successivamente, la build completa, così da verificare sia il comportamento della pipeline sia la generazione degli artefatti.

= Processi di Supporto

== Documentazione

La documentazione accompagna tutte le fasi del progetto e deve descrivere in modo coerente le decisioni, le attività e i prodotti realizzati.

=== Template e convenzioni

I documenti devono essere redatti utilizzando i template condivisi nella cartella `docs/5_Templates`. I template costituiscono il riferimento comune per struttura e formattazione e non devono essere modificati nella loro struttura generale senza un accordo del gruppo.

La redazione deve rispettare la terminologia del @glossario:cap, mantenere coerenza con gli altri documenti e riportare informazioni corrette, complete e aggiornate.

=== Struttura dei documenti

La documentazione è organizzata all'interno della cartella `docs`, secondo la seguente suddivisione:

- `docs/1_Diario_di_bordo/`: diari di bordo;
- `docs/2_Candidatura/`: documenti relativi alla candidatura;
- `docs/3_RTB/`: documenti della fase @rtb:cap;
- `docs/4_PB/`: documenti della fase @pb:cap;
- `docs/5_Templates/`: sorgenti @typst riutilizzabili e relativi asset;
- `docs/6_Output/`: PDF generati, organizzati con una struttura analoga a quella dei sorgenti.

I file il cui nome inizia con `_` sono parti importate da altri documenti: la build automatica non li compila e non ne produce un PDF.

All'interno delle cartelle dedicate ai verbali, i documenti devono essere distinti in `Interni/` ed `Esterni/`. I file `.gitkeep` possono essere utilizzati per mantenere nel @repository le cartelle altrimenti vuote.

=== Nomenclatura dei documenti

Per verbali e diari di bordo si utilizza il formato:

`[VE/VI/DDB]_YYYY-MM-DD`

dove `VE` identifica un verbale esterno, `VI` un verbale interno e `DDB` un diario di bordo. La data deve essere espressa nel formato anno-mese-giorno.

Per i documenti tecnici si utilizza il formato:

`Nome_documento vx.y.z`

La versione è composta da tre numeri: `x` identifica le modifiche sostanziali al contenuto, `y` le modifiche alla struttura e `z` le modifiche allo stile.

=== Ciclo di vita documentale

Ogni documento attraversa le fasi di redazione, verifica e approvazione.

Il @redattore è responsabile della stesura e dell'aggiornamento del documento. Prima di considerare conclusa la redazione, deve controllare la completezza e la coerenza dei contenuti, il rispetto del template e l'utilizzo corretto della terminologia.

La verifica deve essere svolta da un componente diverso dal @redattore. Deve comprendere almeno:

- correttezza e completezza delle informazioni;
- coerenza con gli altri documenti;
- rispetto delle convenzioni redazionali;
- correttezza della compilazione @typst, quando applicabile.

I documenti devono essere aggiornati quando cambiano le decisioni progettuali o le informazioni in essi contenute. Le modifiche devono essere tracciabili attraverso la cronologia del @repository e, quando previsto, attraverso il registro delle modifiche del documento.

Per ogni riunione rilevante deve essere redatto un verbale utilizzando il template condiviso. Il verbale deve riportare almeno data e tipologia della riunione, luogo o piattaforma, orario, partecipanti e assenti, ordine del giorno, argomenti discussi, decisioni e azioni da svolgere. Le azioni devono essere assegnate ai componenti responsabili e, quando possibile, associate a una scadenza.

Decisioni e azioni sono identificate da un codice:

- `D[N]` per le decisioni;
- `A[N]` per le azioni, ciascuna con il riferimento alla decisione da cui deriva, quando presente.

Ciascuna numerazione è progressiva e unica per tutti i verbali, interni ed esterni: prima di assegnare un codice si controlla l'ultimo utilizzato, così da evitare duplicati. Ogni verbale interno riporta inoltre lo stato delle azioni precedenti.

Per le riunioni interne svolte sul canale vocale @discord il gruppo si avvale di un bot in Python che registra l'audio e ne produce automaticamente una trascrizione. La trascrizione è un supporto alla redazione e non sostituisce il verbale: il @redattore ne controlla il contenuto e riporta soltanto gli argomenti, le decisioni e le azioni rilevanti.

I verbali esterni, dopo la verifica interna, devono essere inviati al @proponente per l'approvazione e la firma.

=== Strumenti di documentazione

La documentazione viene redatta utilizzando @typst. I template `base.typ`, `documento.typ`, `verbale.typ` e `diario_di_bordo.typ` forniscono rispettivamente impostazioni condivise e strutture per le principali tipologie documentali. I file `*_vuoto.typ` costituiscono versioni minimali da copiare per creare nuovi documenti.

@typst deve essere installato nell'ambiente di lavoro del componente che redige o verifica la documentazione. L'installazione può essere effettuata mediante il gestore di pacchetti disponibile nel sistema operativo:

- Windows: `winget install --id Typst.Typst`;
- macOS: `brew install typst`;
- Linux: `sudo apt install typst`, se disponibile nella distribuzione, oppure `cargo install typst-cli`.

L'installazione può essere verificata eseguendo `typst --version`. I comandi devono essere eseguiti dalla cartella principale del @repository. Per compilare un sorgente in PDF si utilizza:

```bash
typst compile --root . percorso/sorgente.typ percorso/destinazione.pdf
```

Per mantenere la compilazione aggiornata durante la modifica del sorgente si può utilizzare:

```bash
typst watch --root . percorso/sorgente.typ percorso/destinazione.pdf
```

Gli asset utilizzati dai template devono essere conservati nella cartella `docs/5_Templates/assets/`.

Il gruppo utilizza inoltre script Python e workflow automatizzati per supportare la compilazione e la pubblicazione. Lo script `.github/scripts/build_documents.py` individua i sorgenti @typst, li compila in PDF, aggiorna il catalogo del sito e prepara i contenuti pubblicabili nella cartella `website/build/`.

La build completa viene avviata dalla cartella principale del @repository mediante:

```bash
python .github/scripts/build_documents.py
```

Il comando richiede che @typst sia installato e aggiorna i PDF in `docs/6_Output/` e il sito generato in `website/build/`. La documentazione destinata alla consultazione viene pubblicata attraverso @github Pages.

=== Diagrammi

I diagrammi dei casi d'uso e i diagrammi di attività sono realizzati direttamente in @typst con il template `docs/5_Templates/uml.typ`, basato sul pacchetto `@preview/fletcher`. Non devono essere inseriti come immagini esterne.

*Stile grafico.* Colori, spessori e dimensioni del testo sono definiti una sola volta in `docs/5_Templates/base.typ` (voci `diagramma*`) e riprendono la palette delle tabelle dei documenti:

- casi d'uso: ellisse con riempimento lilla chiaro (`tabellaTotale`) e tratto scuro;
- riquadro di sistema: riempimento azzurro chiarissimo (`tabellaRigaPari`), con il nome del sistema in grassetto sopra il riquadro, allineato al suo bordo destro: gli attori esterni al riquadro, come quelli «system», non lo spostano;
- associazioni e generalizzazioni: linea continua grigio scuro; `extend` e `include`: freccia tratteggiata con etichetta «extend» o «include»;
- condizione di un'estensione: nota con l'angolo piegato, collegata alla freccia «extend» con una linea a pallini (`estende(a, b, condizione: [...], nota: (x, y))`). Ogni freccia «extend» ha la sua nota, sia nei diagrammi d'area sia in quelli di dettaglio;
- testo nero a 9pt (etichette 8pt, titolo di sistema 10pt).

*Linguetta.* Il riquadro di sistema può avere una linguetta in alto a sinistra (parametro `cornice`). Si usa solo nei diagrammi di dettaglio, cioè quelli che mostrano i sotto-casi di un unico caso d'uso, e riporta codice e nome del caso d'uso padre (ad esempio «UC_01 - Autenticazione»). Nei diagrammi generali, che raggruppano più casi d'uso di primo livello, non si usa.

*Leggibilità.* Un diagramma più largo o più alto della pagina viene ridotto automaticamente. Se la scala scende sotto il 70% la compilazione si interrompe con un errore: in tal caso si riduce `spazio` o si divide il diagramma in due figure. La soglia può essere cambiata per un singolo diagramma con il parametro `scala-minima`, da usare solo se le alternative non sono praticabili. I colori sono scelti per mantenere il contrasto anche nel PDF stampato in bianco e nero.

*Uso.* Si importa il template e si compone il diagramma con le funzioni `attore`, `caso-uso`, `associazione`, `estende`, `includi`, `generalizza`, inserendolo in una `figure` con didascalia:

```typ
#import "/docs/5_Templates/uml.typ": diagramma-uc, attore, caso-uso, associazione
#figure(
  diagramma-uc("SmartDashboard", racchiudi: (<uc1>,),
    attore((0, 0), "Utente", <utente>),
    caso-uso((1, 0), "UC_01", "Autenticazione", <uc1>),
    associazione(<utente>, <uc1>),
  ),
  caption: [Casi d'uso relativi all'autenticazione],
)
```

Sono inoltre disponibili `attore-sistema`, per gli attori non umani come i servizi esterni, `riquadro`, per raggruppare i casi d'uso in sottosistemi, anche annidati, e `caso-uso-da`, per un caso d'uso con codice e titolo letti dai dati. Se una linea di associazione verso il centro di un caso d'uso sfiora un'ellisse vicina, con `associazione(a, b, mira: (x, y))` la si aggancia al bordo di `b` dal lato del punto `(x, y)`.

Le coordinate sono celle di una griglia (x verso destra, y verso il basso). Esempi completi si trovano nell'Analisi dei Requisiti, sezione Lista casi d'uso. Per cambiare lo stile di tutti i diagrammi si modificano solo le voci `diagramma*` di `base.typ`.

*Diagrammi per area.* Nell'@analisi-dei-requisiti ogni caso d'uso compare in un diagramma: i casi d'uso principali nel diagramma della loro area, i sottocasi nel diagramma di dettaglio del caso d'uso padre. I casi d'uso principali sono raggruppati per area funzionale (ad esempio autenticazione e sessione, @dashboard, gestione degli utenti e dei gruppi) e il diagramma di ciascuna area è posto sotto il primo caso d'uso dell'area. Nei diagrammi d'area i casi d'uso si inseriscono con `caso-uso-da(casi, pos, id)`, che legge codice e titolo dai dati: il titolo resta così allineato alla scheda e non va riscritto nel diagramma. Quando si aggiunge un caso d'uso principale, lo si inserisce nel diagramma della sua area. Se l'area diventa troppo grande per una figura leggibile, la si divide in due aree, ognuna con il proprio diagramma. Quando un caso d'uso viene eliminato, va tolto anche dal diagramma.

*Diagrammi di dettaglio.* I sottocasi di un caso d'uso (varianti, funzioni opzionali, errori) compaiono in un diagramma di dettaglio, posto sotto il caso d'uso padre e composto con `diagramma-dettaglio-uc`. Si indicano il padre, i suoi attori e, per ogni sottocaso che non è un errore, il tipo di relazione: «extend» oppure generalizzazione (`specializza: true`). Posizioni, titoli, linguetta e condizioni sono ricavati automaticamente. La condizione di ogni estensione è il trigger del sottocaso e compare in una nota posta sopra il tratto orizzontale della sua freccia; se serve un testo diverso lo si indica con `condizione`. I casi d'uso di errore, riconosciuti dal campo `errore-di`, sono disposti in colonna sotto il caso d'uso padre e associati direttamente ai suoi attori, senza «extend»; stanno in una figura separata da quella delle estensioni e delle specializzazioni. Un errore comune a più casi d'uso si rappresenta passando tutti i padri: il diagramma è posto sotto il primo. Se i sottocasi sono troppi per una pagina, li si divide in più figure con un criterio esplicito, ad esempio funzioni ed errori. Nell'@analisi-dei-requisiti la funzione `dettaglio(padri, ..)` crea la figura con la didascalia, che si può sostituire con `didascalia`.

*Diagramma generale.* Si compone con `diagramma-generale-uc`, elencando i casi d'uso per area: posizioni e titoli sono ricavati automaticamente. Per aggiungere un caso d'uso si inserisce una riga nella sua area; le aree si distribuiscono su più figure, in modo che nessun diagramma generale occupi un'intera pagina.

*Diagrammi di attività.* Si realizzano solo per i casi d'uso il cui scenario contiene ramificazioni o cicli: non si produce un diagramma per un flusso lineare, né per uno che ripete un diagramma già presente. Si compongono con `diagramma-attivita` e le funzioni `nodo-iniziale`, `nodo-finale`, `azione`, `decisione`, `flusso`, rispettando le seguenti regole:

- due corsie, «Utente» e «Sistema»: ogni azione sta nella corsia di chi la esegue;
- azioni in rettangoli arrotondati con lo stesso riempimento dei casi d'uso, decisioni e fusioni in rombi bianchi;
- la condizione di ogni ramo è scritta sulla freccia, tra parentesi quadre;
- azioni, rami ed esiti corrispondono a scenario principale, scenari alternativi e scenari di errore del caso d'uso;
- un ritorno a un passo precedente (ad esempio un nuovo tentativo dopo un errore) entra in un nodo di fusione, mai direttamente in un'azione;
- i flussi non si incrociano e non passano sopra azioni o nodi: i ritorni si fanno passare per righe o colonne libere della griglia;
- la didascalia riporta codice e titolo del caso d'uso («Diagramma di attività di UC_XX: Titolo») e la figura è richiamata nel testo.

Il diagramma si passa senza `figure` nel parametro `attivita` di `lista-casi-uso`, con l'ID del caso d'uso come chiave. La figura viene posta in fondo alla scheda, dopo gli scenari che rappresenta. Didascalia, etichetta (`fig-attivita-uc-[ID]`) e richiamo nella scheda sono generati automaticamente e non vanno scritti a mano.

== Gestione della Configurazione

=== Versionamento

Il @repository @github del gruppo costituisce il riferimento centrale per la conservazione e la gestione dei prodotti di progetto. Tutti i componenti devono utilizzare il @repository condiviso e mantenere sincronizzata la propria copia locale con quella remota.

Prima di iniziare una nuova attività è opportuno aggiornare il @repository locale, così da ridurre il rischio di conflitti e lavorare su una versione recente dei prodotti.

Le modifiche ai documenti e agli altri artefatti devono essere tracciabili attraverso la cronologia @git. Quando previsto, i documenti devono riportare le informazioni relative alla versione e alle modifiche effettuate, secondo quanto definito dai rispettivi template.

=== Nomenclatura branch

Il gruppo adotta una strategia di branching ispirata a @gitflow. I branch principali sono:

- `main`: contiene le versioni stabili dei prodotti, considerate pronte per il rilascio;
- `develop`: contiene le modifiche integrate e costituisce il riferimento per lo @sviluppo.

Le attività che richiedono modifiche devono essere svolte su branch dedicati, creati a partire da `develop`. I branch dedicati devono avere una denominazione descrittiva e utilizzare un prefisso coerente con la tipologia dell'attività.

Esempi:

- `feature/gestione-utenti`;
- `docs/analisi-requisiti`;
- `fix/correzione-workflow`.

Per i verbali e i diari di bordo si applica la convenzione `[VE/VI/DDB]_YYYY-MM-DD`. Per i documenti tecnici si applica la convenzione `Nome_documento vx.y.z`, descritta nella sezione relativa alla struttura documentale.

=== Repository e struttura

Il @repository @github del gruppo contiene il codice sorgente, la documentazione, i template, gli script e i workflow necessari allo svolgimento del progetto.

La struttura deve mantenere separati i sorgenti @typst dai PDF generati, collocando questi ultimi in `docs/6_Output/`. I componenti devono evitare di introdurre duplicazioni non necessarie e rispettare l'organizzazione delle cartelle condivisa dal gruppo.

== Gestione della Qualità

=== Obiettivi di qualità

Il gruppo si impegna a mantenere i prodotti di progetto corretti, coerenti, comprensibili e manutenibili.

La qualità deve essere considerata durante tutte le fasi del ciclo di vita: analisi, @progettazione, codifica, integrazione, testing e documentazione. Le attività devono essere svolte nel rispetto dei requisiti, delle convenzioni condivise e delle decisioni approvate dal gruppo.

=== Metriche

Il monitoraggio della qualità e dell'avanzamento può utilizzare dati quali:

- numero e stato delle @issue;
- completamento delle @milestone;
- rispetto delle scadenze;
- ore effettivamente impiegate rispetto a quelle preventivate;
- esito dei @test e delle verifiche;
- numero e tipologia delle anomalie individuate.

I valori devono essere interpretati in relazione alla fase progettuale e agli obiettivi definiti. Le metriche, con i relativi codici e le soglie di accettazione, sono definite nel @piano-di-qualifica:cap.

== Verifica

=== Analisi statica

L'analisi statica consiste nel controllo dei prodotti senza eseguirli. Può essere applicata al codice sorgente, alla documentazione e ai file di configurazione.

Il controllo deve individuare, quando applicabile, errori evidenti, incongruenze, violazioni delle convenzioni e problemi che possono essere rilevati mediante ispezione o strumenti automatici.

=== Analisi dinamica

L'analisi dinamica consiste nel controllo del comportamento del prodotto durante l'esecuzione. Viene svolta mediante @test, verificando che le @funzionalita si comportino secondo quanto previsto dai requisiti.

I @test devono essere collegati, per quanto possibile, ai requisiti e alle @funzionalita interessate. Gli esiti rilevanti e le anomalie individuate devono essere documentati e comunicati al gruppo.

=== Walkthrough e inspection

Il gruppo può utilizzare revisioni dei prodotti per individuare errori e verificare la conformità alle norme stabilite.

Nel walkthrough il @redattore o l'autore accompagna i revisori nell'esame del prodotto, illustrandone struttura e contenuto. Nell'inspection il prodotto viene esaminato in modo più sistematico rispetto a criteri e convenzioni definiti.

Le anomalie individuate devono essere comunicate al responsabile del prodotto e, quando necessario, registrate come @issue. La revisione deve verificare che le correzioni apportate risolvano i problemi senza introdurne di nuovi.

== Validazione

La @validazione ha lo scopo di accertare che il prodotto realizzato risponda alle esigenze del @proponente e agli obiettivi concordati.

La @validazione deve essere condotta facendo riferimento ai requisiti e alle condizioni d'uso previste. Eventuali discrepanze tra il comportamento atteso e quello osservato devono essere documentate, discusse con il gruppo e, quando necessario, sottoposte al @proponente.

Le modalità e i criteri dettagliati di @validazione devono essere definiti nel @piano-di-qualifica:cap e nei documenti relativi ai requisiti.

= Processi Organizzativi

== Gestione del Processo

Per la gestione e lo @sviluppo del progetto SmartDashboard, il gruppo ByteClub adotta una metodologia di lavoro ispirata ai principi @agile:cap, organizzando le attività in modo iterativo e incrementale.

Il ciclo di lavoro è suddiviso in @sprint della durata indicativa di due settimane, all'inizio dei quali il gruppo definisce gli obiettivi del periodo, seleziona le attività prioritarie dal backlog e le assegna ai componenti sotto forma di @issue sulla project board di @github. Durante lo @sprint, l'avanzamento viene monitorato in modo continuo attraverso l'aggiornamento degli stati delle @issue e mediante incontri periodici di allineamento interno, tra cui la riunione settimanale di coordinamento.

Al termine di ciascuno @sprint il gruppo verifica i risultati raggiunti rispetto a quanto pianificato, analizza le ore effettivamente impiegate e valuta eventuali criticità o scostamenti. Questo approccio consente di adattare tempestivamente la @pianificazione, raccogliere feedback continui anche dal @proponente e migliorare progressivamente sia il prodotto sia i processi interni.

=== Pianificazione dello sprint

La @pianificazione è orientata agli obiettivi: prima si stabiliscono i risultati da raggiungere, poi le attività necessarie per ottenerli. Si articola nelle seguenti fasi:

+ individuazione degli obiettivi dello @sprint, coerenti con le @milestone e con le esigenze del progetto;
+ scomposizione degli obiettivi in attività concrete e verificabili;
+ creazione delle @issue corrispondenti;
+ valutazione di priorità, complessità e dipendenze tra le attività;
+ assegnazione dei ruoli e delle @issue, tenendo conto del carico di lavoro e delle disponibilità individuali;
+ definizione delle scadenze, con un margine per imprevisti e attività di verifica;
+ monitoraggio dell'avanzamento durante lo @sprint;
+ valutazione finale dei risultati e delle criticità.

Le @issue relative alle attività pianificate devono essere create entro i primi due giorni lavorativi dello @sprint, preferibilmente in un'unica sessione. La verifica fa parte della @pianificazione e non deve essere concentrata negli ultimi giorni dello @sprint. Se durante lo @sprint emergono impedimenti o nuove necessità, il gruppo può modificare la @pianificazione preservando gli obiettivi principali.

=== Conclusione dello sprint

Al termine dello @sprint il gruppo ne dichiara la conclusione in una riunione interna, in cui riesamina i risultati, le attività incomplete, le ore impiegate, i rischi incontrati e i miglioramenti da adottare. Le @issue rimaste aperte vengono completate a breve, se residuali, oppure riportate nello @sprint successivo; la scelta e la motivazione sono annotate nel verbale. L'esito del riesame è riportato nel @piano-di-progetto:cap.

=== Ruoli

Il gruppo ByteClub è composto da sei membri, che collaborano alla realizzazione del progetto e condividono la responsabilità del risultato finale.

Per organizzare il lavoro vengono individuati i seguenti ruoli:

- *@responsabile:* coordina il gruppo, pianifica le attività, monitora le scadenze e gestisce i rapporti con il @proponente e con il docente e cura il diario di bordo;
- *@amministratore:* gestisce gli strumenti e gli ambienti di lavoro condivisi, il @repository e gli aspetti organizzativi relativi all'infrastruttura;
- *@analista:* si occupa dell'@analisi-dei-requisiti, della comprensione delle esigenze e della definizione delle @funzionalita;
- *@progettista:* definisce le soluzioni progettuali e l'organizzazione architetturale del sistema;
- *@programmatore:* implementa le @funzionalita e si occupa della @manutenzione del codice sorgente;
- *@verificatore:* controlla la correttezza e la qualità dei prodotti, verificando il rispetto dei requisiti e delle norme.

I ruoli possono essere assegnati e riassegnati in funzione delle esigenze delle singole fasi. L'assegnazione di un ruolo non implica che un componente possa svolgere esclusivamente le attività associate a esso.

All'inizio di ogni periodo di lavoro il gruppo individua i responsabili delle principali attività, tenendo conto di competenze, preferenze, disponibilità, carico di lavoro e necessità di distribuire le responsabilità in modo equilibrato.

I ruoli vengono ridiscussi all'inizio di ogni @sprint. Un componente può mantenere lo stesso ruolo in @sprint successivi, se il gruppo lo ritiene utile. Quando le attività lo richiedono, lo stesso ruolo può essere assegnato a più componenti: in questo caso a ciascuno viene associata fin dalla @pianificazione un'area di lavoro distinta, per evitare sovrapposizioni. Un ruolo può anche non essere assegnato in modo esclusivo; le attività che gli competono vengono allora distribuite tramite le @issue. L'assegnazione dei ruoli è riportata nel verbale della riunione in cui viene decisa.

Il responsabile coordina le attività, monitora l'avanzamento, verifica il rispetto delle scadenze, facilita la comunicazione e segnala eventuali problemi organizzativi.

=== Gestione delle issue

Le attività operative sono rappresentate mediante @issue su @github. Ogni @issue deve:

- descrivere un'attività circoscritta, completabile in tempi ragionevoli: le attività troppo generiche vengono scomposte prima di stimarne le ore;
- indicare il risultato atteso e una Definition of Done, sotto forma di elenco di condizioni verificabili;
- riportare le etichette pertinenti, ciascuna con una descrizione che ne chiarisca il significato.

Oltre ai campi standard, la project board utilizza:

- *Ruolo:* ruolo con cui viene svolta l'attività;
- *@sprint:* periodo di lavoro al quale è associata l'attività;
- *Data inizio:* data in cui il componente inizia effettivamente a lavorare;
- *Data fine:* data di completamento dell'attività, comprensiva della revisione e, normalmente, della chiusura della @pull-request:cap;
- *Priorità:* livello di urgenza, scegliendo tra Critica, Alta, Media e Bassa;
- *Conteggio:* indica se le ore sono considerate produttive ai fini del monte ore;
- *Ore impiegate:* tempo effettivamente dedicato, da registrare alla chiusura;
- *@sviluppo:* @pull-request:cap che realizza e chiude l'@issue.

Ogni @issue può assumere uno dei seguenti cinque stati:

- *Waiting Requirements:* l'attività è in attesa della definizione o del completamento dei requisiti necessari;
- *Todo:* l'attività è pianificata, ma non è ancora iniziata;
- *In Progress:* l'attività è attualmente in corso;
- *Waiting Review:* l'attività è stata completata ed è in attesa di revisione o verifica;
- *Done:* l'attività è stata completata e le verifiche previste sono concluse.

Gli stati devono essere aggiornati tempestivamente. Alla chiusura di un'@issue devono essere compilati i campi richiesti; quando l'attività e le relative verifiche sono concluse, la @issue deve essere chiusa.

Il gruppo organizza il lavoro in periodi, durante i quali vengono definiti obiettivi e scadenze. Al termine di ciascun periodo vengono valutati il lavoro completato e gli eventuali scostamenti. L'avanzamento viene monitorato attraverso lo stato delle @issue, il completamento delle @milestone, l'aggiornamento dei documenti, le riunioni interne e il rispetto delle scadenze.

=== Conteggio delle ore

Ogni componente deve registrare il tempo dedicato alle attività compilando il campo *Ore impiegate* delle @issue. I dati vengono esportati dalla project board, che permette di monitorare le ore per ruolo e le ore rimanenti. L'export, in formato TSV, deve comprendere la colonna `Created` e sostituire il file presente nella cartella del @piano-di-progetto:cap mantenendone il nome: da esso vengono generati in compilazione i consuntivi e i diagrammi di Gantt e di Burndown. Al termine di ogni @sprint il gruppo aggiorna il monte ore, confronta i valori effettivi con quelli preventivati e utilizza i risultati per pianificare lo @sprint successivo e aggiornare il @piano-di-progetto:cap.

== Gestione dell'Infrastruttura

Il gruppo utilizza strumenti condivisi per la gestione del codice, della documentazione, delle attività e della comunicazione.

@github è la piattaforma principale per @repository, branch, @issue, @milestone, @pull-request:cap, project board e pubblicazione della documentazione tramite @github Pages.

@discord viene utilizzato per la comunicazione e per lo svolgimento delle riunioni a distanza. Le comunicazioni relative alle attività devono essere chiare e consentire a tutti i componenti di comprendere decisioni, assegnazioni e modifiche alla @pianificazione.

Per le comunicazioni rapide con il @proponente si utilizza il gruppo @whatsapp dedicato, mentre gli incontri di @sal a distanza si svolgono su Microsoft Teams.

=== Chiavi API e servizi LLM

Il prodotto non è legato a un solo fornitore di modelli linguistici: fornitore e modello sono impostazioni configurabili della piattaforma.

Le chiavi @api fornite dal @proponente per i servizi OpenAI e Anthropic sono informazioni riservate e possono essere utilizzate per le attività di @sviluppo del @poc:cap e del prodotto finale. Ogni componente deve configurare localmente le credenziali tramite un file `.env`, che non deve essere inserito nel @repository, condiviso o reso pubblico.

Il @repository deve contenere un file `.env.example` con i nomi delle variabili e valori segnaposto, senza credenziali effettive. Quando le chiavi sono necessarie nei workflow automatizzati, devono essere configurate tramite @github-action secrets. Tutti i componenti devono limitare l'utilizzo delle chiavi allo stretto necessario e impedirne la divulgazione.

Le chiavi hanno un limite di utilizzo e possono avere una scadenza. Per contenere i consumi:

- nelle fasi preliminari e nei @test automatici si usano risposte simulate (mock) o insiemi di dati ridotti;
- prima di prove estese si valuta il consumo di token previsto;
- il superamento dei limiti o il malfunzionamento di una chiave viene segnalato al gruppo e, tramite il responsabile, al @proponente.

Il gruppo può utilizzare sia OpenAI sia Anthropic, in base al compito. I confronti tra servizi devono riguardare modelli di fascia equivalente e considerare la qualità delle risposte e il consumo di token. Per i modelli Anthropic si utilizza Claude Opus, come consigliato dal @proponente.

== Miglioramento del Processo

Le norme costituiscono il riferimento condiviso per l'organizzazione del lavoro del gruppo ByteClub. Il gruppo deve valutare periodicamente l'efficacia delle procedure adottate, anche sulla base delle difficoltà riscontrate, degli scostamenti di @pianificazione e delle anomalie emerse durante lo @sviluppo.

Le proposte di miglioramento devono essere condivise e discusse dal gruppo. Le modifiche approvate devono essere riportate nel presente documento, sottoposte a verifica e tracciate nel registro delle modifiche.

Quando viene individuato un problema operativo o tecnico, questo deve essere comunicato al gruppo e, se necessario, registrato come @issue, descrivendone comportamento, impatto e modalità di risoluzione.

== Formazione

I componenti devono acquisire le conoscenze necessarie per utilizzare correttamente gli strumenti e le tecnologie adottate dal gruppo.

Quando un'attività richiede competenze non ancora disponibili, il gruppo deve individuare il materiale informativo o le attività di approfondimento utili. Le conoscenze acquisite che risultano rilevanti per il lavoro comune devono essere condivise con gli altri componenti e, quando opportuno, riportate nella documentazione.

Il riferimento principale per lo studio delle tecnologie è la loro documentazione ufficiale. In caso di necessità il gruppo può chiedere al @proponente riferimenti mirati.

= Standard di Progetto

== Norme di codifica

=== Convenzioni sui nomi

I nomi di file, variabili, funzioni, classi e altri elementi del codice devono essere descrittivi e coerenti con le convenzioni del linguaggio e del framework utilizzati.

La convenzione specifica da applicare deve essere uniforme all'interno dello stesso modulo o componente. Quando il progetto adotta uno standard ufficiale per una tecnologia, tale standard costituisce il riferimento principale.

=== Indentazione e formattazione

Il codice deve essere formattato in modo uniforme e leggibile. L'indentazione, gli spazi e le interruzioni di riga devono seguire le convenzioni del linguaggio o gli strumenti di formattazione adottati.

Le modifiche di sola formattazione devono essere mantenute, per quanto possibile, separate dalle modifiche funzionali, così da facilitare la revisione.

=== Commenti e intestazioni

I commenti devono chiarire le parti del codice il cui scopo o funzionamento non risulta immediatamente evidente. Devono essere mantenuti aggiornati e non devono ripetere semplicemente ciò che è già espresso dal codice.

Le intestazioni dei file devono essere utilizzate quando previste dalle convenzioni della tecnologia o del progetto.

=== Lingua

La documentazione di progetto è redatta in lingua italiana, salvo termini tecnici, nomi propri, identificatori e convenzioni che è opportuno mantenere nella lingua originale.

Nel codice sorgente, i nomi degli identificatori e i commenti devono seguire una convenzione uniforme per ciascun componente. La scelta deve privilegiare chiarezza e coerenza.

== Strumenti

=== Controllo di versione (Git)

@git:cap viene utilizzato per il controllo di versione dei prodotti. I componenti devono effettuare commit coerenti e circoscritti, con messaggi chiari e concisi.

Il gruppo adotta una versione semplificata della convenzione Conventional Commits, secondo il formato:

`<tipo>: <descrizione>`

Le tipologie ammesse sono:
#figure(
  table(
    columns: (1fr, 2fr),
    fill: riempimentoTabella,
    [#strong[Tipo]], [#strong[Utilizzo]],
    [feat], [Aggiunta di una funzionalità.],
    [fix], [Correzione di un bug.],
    [docs], [Modifiche alla documentazione.],
    [style], [Modifiche alla formattazione del codice.],
    [refactor], [Riorganizzazione del codice.],
    [test], [Aggiunta o modifica dei test.],
    [chore], [Attività di @manutenzione e configurazione.],
  ),
  caption: [Tipologie di commit]
) <nome_tabella>

Esempi:

```text
feat: add user registration
fix: correct login validation
docs: update installation instructions
style: improve navigation layout
refactor: simplify database connection
test: add registration tests
chore: update gitignore
```

=== Comunicazione

La comunicazione interna avviene principalmente tramite @discord. Il canale utilizzato deve permettere di condividere informazioni operative, coordinare le attività e organizzare le riunioni.

Le decisioni rilevanti non devono rimanere esclusivamente nei messaggi: devono essere riportate nei verbali o nei documenti pertinenti. Eventuali strumenti alternativi potranno essere adottati dal gruppo in seguito a una @decisione condivisa.

Le riunioni interne sono utilizzate per coordinare il lavoro, discutere problemi e prendere decisioni organizzative e progettuali. Il gruppo ha stabilito una riunione interna con cadenza settimanale, indicativamente il venerdì alle ore 14:30; variazioni di data o orario devono essere comunicate a tutti i componenti.

Le riunioni esterne coinvolgono soggetti al di fuori del gruppo, come il @proponente o il docente. Il responsabile coordina l'organizzazione degli incontri e i rapporti con gli interlocutori.

=== Ticketing e Issue tracking

@github Issues e @github Projects vengono utilizzati per descrivere, assegnare e monitorare le attività. Le @issue devono avere un titolo chiaro e una descrizione sufficiente a comprendere il risultato atteso. Devono essere valorizzati i campi previsti dalla project board e mantenuti aggiornati stato, assegnatario, priorità e scadenza, quando applicabili.

Le @milestone raggruppano le attività in funzione di traguardi significativi. Ogni @milestone deve identificare un risultato, contenere le attività necessarie al suo completamento e avere una scadenza indicativa.

=== Build automation

Gli script e i workflow automatizzati sono utilizzati per ridurre le attività manuali e rendere ripetibili la compilazione e la pubblicazione della documentazione.

La pipeline dei documenti utilizza lo script `.github/scripts/build_documents.py` e i workflow presenti in `.github/workflows/`. Le modalità di esecuzione e i comandi sono descritti nella sezione relativa agli strumenti di documentazione.

=== IDE e editor

I componenti possono utilizzare l'IDE o l'editor più adatto alle attività assegnate, purché gli strumenti scelti consentano di rispettare le convenzioni di progetto e di utilizzare correttamente le tecnologie adottate.

Le configurazioni personali dell'ambiente di @sviluppo non devono introdurre dipendenze non condivise o impedire agli altri componenti di compilare ed eseguire i prodotti.

= Gestione dei Cambiamenti

== Change request

Qualsiasi componente può segnalare la necessità di modificare requisiti, documenti, codice, procedure o altri prodotti di progetto.

Le richieste di modifica devono essere descritte in modo da chiarire il motivo della richiesta, gli elementi interessati, il risultato atteso e le eventuali conseguenze note. Quando la modifica richiede attività operative, deve essere registrata mediante una @issue o collegata a una @issue esistente.

== Processo di approvazione

Le richieste di modifica devono essere condivise con il gruppo e valutate in relazione a impatto, priorità, impegno richiesto, dipendenze e coerenza con gli obiettivi di progetto.

Le modifiche che incidono sui requisiti o su decisioni concordate con il @proponente devono essere sottoposte al confronto con quest'ultimo, quando necessario. Le modifiche ai prodotti software e alla documentazione devono seguire le procedure di revisione e integrazione definite nelle sezioni precedenti.

Una modifica non deve essere considerata approvata fino a quando il gruppo non abbia concordato come procedere e, quando applicabile, aggiornato la @pianificazione e i documenti interessati.

== Tracciabilità modifiche

Le modifiche devono essere tracciabili attraverso gli strumenti adottati dal gruppo:

- le @issue descrivono le attività e le richieste;
- le @pull-request:cap documentano le modifiche proposte e la relativa revisione;
- la cronologia @git conserva le modifiche ai file;
- il registro delle modifiche dei documenti riporta le revisioni documentali;
- i verbali registrano le decisioni rilevanti prese durante le riunioni.

Quando possibile, @issue, @pull-request:cap, commit e documenti interessati devono essere collegati tra loro, così da consentire di ricostruire il motivo della modifica e il percorso seguito per la sua approvazione e realizzazione.