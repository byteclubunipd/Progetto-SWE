// Nomenclatura: VI_YYYY-MM-DD.typ oppure VE_YYYY-MM-DD.typ,
// senza versione nel nome.
//
// Prima della pull request: sostituire i "DA COMPLETARE" e controllare i punti
// con "VERIFICARE", poi cancellare quei commenti.

#import "/docs/5_Templates/verbale.typ": *

#show: verbale.with(
  // INFORMAZIONI GENERALI
  titolo: "Verbale riunione",
  data: "2026-11-27",
  versione: false,
  firma: true,
  daFirmare: true,
  mostraRegistro: false,
  // INFORMAZIONI SUL DOCUMENTO
  autori: (MMO,),
  redattore: MMO,
  verificatore: "DA COMPLETARE",
  uso: "Esterno",
  stato: "Da verificare",

  // DETTAGLI DELLA RIUNIONE
  tipoRiunione: "Riunione esterna",
  luogo: "Microsoft Teams",
  oraInizio: "15:30", // VERIFICARE: la trascrizione inizia con "Buongiorno" e finisce con "buona giornata", controllare l'orario
  oraFine: "16:00",
  responsabile: RP,
  scriba: "DA COMPLETARE",
  partecipanti: (
    "Gianluca Carlesso (Ergon S.r.l.)",
    BG + " (Analista)",
    EH + " (Amministratore)",
    MMI + " (Programmatore)",
    MMO + " (Progettista)",
    RP + " (Responsabile)",
    LS + " (Verificatrice)",
  ),
  assenti: (),

  // ORDINE DEL GIORNO
  ordineDelGiorno: (
    [Proposta di una data per l'incontro in presenza presso la sede dell'azienda.],
    [Presentazione dei progressi sul PoC relativo a database, Python e API.],
    [Confronto sull'utilizzo dei servizi LLM di OpenAI e Anthropic.],
    [Verifica della comprensione dei dati e dello schema del Data Warehouse.],
    [Presentazione dello stato dello sprint e dei prossimi passi.],
    [Confronto sul modello agile e sull'organizzazione degli sprint.],
  ),

  // DISCUSSIONE E DECISIONI
  discussione: (
    (
      id: none,
      titolo: "Proposta di data per l'incontro in presenza",
      descrizione: [
        Il gruppo ha proposto il 2026-12-18 come giornata per l'incontro in presenza presso la sede dell'azienda. La proponente ha indicato che dovrà prima confrontarsi con la sua collega e che confermerà la data in un secondo momento. // VERIFICARE: la trascrizione è poco chiara su chi debba essere consultato

        Essendo il 2026-12-18 un venerdì, l'incontro di SAL di quel giorno potrebbe svolgersi in presenza, al posto della consueta chiamata.
      ],
      decisione: none,
    ),
    (
      id: none,
      titolo: "Avanzamento del PoC su database e API",
      descrizione: [
        Il gruppo ha presentato i risultati ottenuti sul database fornito dalla proponente e sull'utilizzo di Python e delle API dei servizi LLM.

        - *Analisi dei dati forniti:* sono stati analizzati i file CSV e la documentazione HTML messa a disposizione dalla proponente. Il dataset risulta suddiviso in due parti: acmeOLAP, il database di partenza con i dati grezzi, e acmeOLAP_DWH, il Data Warehouse di esempio.
        - *Database:* è stato adottato DuckDB, come consigliato dalla proponente. Sono stati creati due schemi, uno per i dati grezzi (raw) e uno per il Data Warehouse, corrispondenti alle due parti del dataset e popolati dai rispettivi file CSV. // VERIFICARE: nomi esatti degli schemi (chiedere a MMI)
        - *Test automatici:* una suite di test, eseguita da terminale, verifica i dati di ciascuna tabella (circa una ventina) e il funzionamento delle chiavi API. Sono stati eseguiti 36 test, tutti superati.
        - *Servizio FastAPI:* è stato realizzato un piccolo servizio per avere una visualizzazione grafica dei risultati, mostrato alla proponente in condivisione schermo. Le verifiche di funzionamento sono eseguite tramite script Python con controlli interni, validati e corretti. // VERIFICARE: tipo di verifiche mostrate (health check?), chiedere a MMI
        - *Prove con le API LLM:* sono state provate le API di Anthropic e di OpenAI, che sono le uniche componenti a consumare token. In un test semplice, in cui la risposta attesa era "funziona", Anthropic ha risposto in meno di un secondo e OpenAI in circa un secondo e mezzo, con un consumo di token diverso. I modelli utilizzati sono Claude 5.5 per Anthropic e GPT-5 mini per OpenAI. // VERIFICARE: famiglia del modello Anthropic (Opus o Sonnet?), chiedere a MMI
        - *Criticità riscontrate:* alcuni codici con zeri iniziali non venivano letti correttamente e gli script forniti hanno richiesto un adattamento per DuckDB.
        - *Chiavi API:* non vengono pubblicate nel repository, ma custodite in locale da ciascun membro del gruppo.

        Per quanto riguarda l'ordine di grandezza dei valori di fatturato, il gruppo ha riferito di aver inizialmente dubitato che potessero essere frutto di un'allucinazione dell'LLM, ma i valori sono risultati coerenti con i dati.
      ],
      decisione: none,
    ),
    (
      id: 26,
      titolo: "Scelta dei servizi LLM e confronto tra modelli",
      descrizione: [
        Il gruppo ha chiesto se la proponente preferisse OpenAI o Anthropic e quali fossero le risorse disponibili in termini di token. La proponente ha risposto che è possibile scegliere entrambi: in azienda utilizzano OpenAI per alcuni progetti e Anthropic per altri, anche per ragioni storiche. La sua preferenza personale va ad Anthropic, ma ha lasciato la scelta al gruppo.

        La proponente ha inoltre osservato che il confronto delle prestazioni tra i due servizi va fatto tra modelli di fascia equivalente, ad esempio Claude Opus 5.5 e il corrispettivo di punta di OpenAI, perché confrontare modelli di fascia diversa rende i tempi di risposta non paragonabili. Il gruppo ha spiegato di aver utilizzato Anthropic principalmente per maggiore familiarità con i suoi modelli.
      ],
      decisione: [Il gruppo può utilizzare sia OpenAI sia Anthropic, scegliendo liberamente in base al compito. Il confronto tra i due servizi va fatto su modelli di fascia equivalente.],
    ),
    (
      id: none,
      titolo: "Comprensione dei dati e schema del Data Warehouse",
      descrizione: [
        La proponente ha chiesto se il gruppo avesse compreso il significato delle tabelle e la struttura dello schema dimensionale, con la tabella dei fatti (il fatturato) al centro e le altre tabelle collegate attorno. Il gruppo ha risposto che le tabelle contengono dati di fatturato e che ha approfondito lo schema a stella e a fiocco di neve; pur differendo da quanto studiato all'università, la struttura è risultata comprensibile.
      ],
      decisione: none,
    ),
    (
      id: none,
      titolo: "Stato dello sprint e prossimi passi",
      descrizione: [
        - *Sprint 1:* è stato concluso, salvo alcune issue residue, principalmente di verifica dei documenti, che il gruppo prevede di completare entro la fine della settimana.
        - *Documentazione:* durante lo sprint sono stati redatti, tra gli altri, il Piano di Progetto, le Norme di Progetto e il Piano di Qualifica.
        - *Organizzazione del gruppo:* lo sprint è stato dedicato soprattutto alla gestione interna e alla verifica del rispetto del way of working. Il gruppo ha riscontrato difficoltà iniziali nel definire le necessità, i compiti e la suddivisione del lavoro; ora il way of working è definito e verrà applicato con maggiore attenzione.
        - *Sprint 2 e 3:* sono raccolti in un'unica milestone e riguardano la comprensione dell'Analisi dei Requisiti, l'individuazione di ciò che il PoC dovrà presentare e l'avvio della sua realizzazione. Le parti dell'analisi necessarie per il PoC verranno definite al prossimo incontro.
        - *Sito web della documentazione:* il gruppo lo ha mostrato alla proponente; contiene i documenti approvati e i collegamenti al repository.
      ],
      decisione: none,
    ),
    (
      id: none,
      titolo: "Interfaccia e tema scuro",
      descrizione: [
        Per la parte di interfaccia, il gruppo ha indicato che il lavoro sul CSS procede in linea con quanto pianificato. Ha inoltre comunicato l'intenzione di realizzare il tema scuro come tema predefinito, valutando in seguito l'aggiunta della possibilità di passare a un tema chiaro. // VERIFICARE: reazione della proponente sul tema scuro e chi ha realizzato il tema, la trascrizione è confusa
      ],
      decisione: none,
    ),
    (
      id: none,
      titolo: "Modello agile e organizzazione degli sprint",
      descrizione: [
        Il gruppo ha riferito che la difficoltà maggiore è stata adattarsi al modello agile: nel primo sprint sono state definite poche issue, poi aggiunte man mano, mentre sarebbe preferibile definirle tutte all'inizio, lasciando un margine per correzioni e imprevisti. Ha chiesto come venga gestito il modello agile in azienda.

        La proponente ha spiegato che in azienda utilizzano il modello agile, adattandolo al progetto e alle sue dimensioni. Nel mondo reale i requisiti e le idee dei clienti cambiano spesso, quindi è frequente dover rivedere la pianificazione. Ha ritenuto normale che, senza esperienza pregressa, il gruppo debba aggiungere o spostare attività in corso d'opera e prevedere un margine per gli imprevisti. Ha consigliato di dedicare più tempo alla pianificazione degli sprint e alla scelta delle issue da includere, perché con il procedere del progetto e il chiarirsi delle idee il lavoro diventa più spedito.

        Il gruppo ha indicato che, dai prossimi sprint, definirà le issue in modo preciso all'inizio, assegnando una priorità (bloccanti o effettivamente necessarie) e valutandone la difficoltà. Trattandosi del primo sprint, non dispone ancora di dati su quante issue riesca a completare per sprint.
      ],
      decisione: none,
    ),
    (
      id: none,
      titolo: "Prossimo incontro",
      descrizione: [
        Il prossimo incontro di SAL è previsto tra due venerdì, quindi il 2026-12-11, coerentemente con la cadenza bisettimanale. Il gruppo invierà un messaggio o un'email alla proponente per confermare giorno e orario. // VERIFICARE: chiarire se l'incontro in presenza del 2026-12-18 è separato da quello dell'11
      ],
      decisione: none,
    ),
  ),

  // AZIONI DA SVOLGERE

  azioni: (
    (
      [A35],
      [Confermare la disponibilità della proponente per l'incontro in presenza del 2026-12-18.],
      "Gianluca Carlesso",
      "DA COMPLETARE",
      "-----",
    ),
    (
      [A36],
      [Inviare un messaggio o un'email alla proponente per confermare giorno e orario del prossimo incontro di SAL.],
      RP,
      "DA COMPLETARE",
      "D16",
    ),
    (
      [A37],
      [Inviare il verbale alla proponente per l'approvazione e la firma.],
      BG,
      "DA COMPLETARE",
      "-----",
    ),
  ),
)