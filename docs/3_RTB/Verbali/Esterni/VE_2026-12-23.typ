#import "/docs/5_Templates/verbale.typ": *


#show: verbale.with(
  // INFORMAZIONI GENERALI
  titolo: "Verbale riunione",
  data: "2026-12-23",
  versione: false,
  firma: false,
  daFirmare: true,
  mostraRegistro: false,
  autori: (EH,),
  redattore: BG,
  verificatore: RP,
  uso: "Esterno",
  stato: "Da approvare",


  // DETTAGLI DELLA RIUNIONE
  tipoRiunione: "Riunione esterna",
  luogo: "Microsoft Teams",
  oraInizio: "14:30",
  oraFine: "15:20",
  responsabile: EH,
  scriba: BG,
  partecipanti: (
    "Gianluca Carlesso (Ergon S.r.l.)",
    EH + " (Responsabile)",
    RP + " (Analista)",
    MMI + " (Progettista)",
    LS + " (Progettista)",
    BG + " (Verificatore)",
  ),
  assenti: (
    MMO + " (Analista)",
  ),

  // ORDINE DEL GIORNO
  ordineDelGiorno: (
    [Pianificazione del lavoro durante le festività e fino alla revisione RTB.],
    [Chiarimenti sui dubbi rimasti aperti nell'Analisi dei Requisiti.],
    [Presentazione della sperimentazione delle schede KPI.],
    [Presentazione della sperimentazione delle mappe geografiche.],
    [Chiarimenti sul filtraggio dei dati e sull'esportazione in PDF ed Excel.],
    [Data del prossimo incontro di SAL.],
  ),

  // DISCUSSIONE E DECISIONI

  discussione: (
    (
      id: 58,
      titolo: "Pianificazione fino alla revisione RTB",
      descrizione: [
        Il gruppo ha premesso che, dato il poco tempo trascorso dall'incontro precedente, l'avanzamento è stato contenuto, e ha presentato alla proponente il calendario interno per il periodo successivo:

        - *Festività:* avanzamento ridotto, senza le consuete riunioni interne settimanali, che riprenderanno nel nuovo anno.
        - *Dall'inizio di gennaio al 2027-01-20 circa:* aumento dell'impegno, con l'obiettivo di completare il PoC.
        - *Ultima settimana di gennaio:* ultimi aggiustamenti, test finali, preparazione della presentazione e revisione con i professori.

        A febbraio il gruppo inizierà la progettazione e la realizzazione del prodotto finale, con un impegno inizialmente ridotto per gli esami rimanenti e poi crescente. La sessione d'esame di gennaio è stata indicata come il principale fattore di rischio per il rispetto del calendario.
      ],
      decisione: [Il gruppo segue il calendario presentato: avanzamento ridotto durante le festività, completamento del PoC entro il 2027-01-20 circa e revisione RTB nell'ultima settimana di gennaio.],
    ),
    (
      id: 59,
      titolo: "Collegamento per la reimpostazione della password",
      descrizione: [
        Il gruppo ha proposto che il collegamento inviato via email per impostare la password sia valido per 15 minuti e utilizzabile una sola volta. La proponente ha confermato entrambe le scelte, indicando che la durata abituale è compresa tra 15 e 30 minuti.
      ],
      decisione: [Il collegamento per la password è valido 15 minuti e può essere utilizzato una sola volta.],
    ),
    (
      id: 60,
      titolo: "Lunghezza minima della password",
      descrizione: [
        Sulla base del documento NIST SP 800-63B-4, il gruppo ha proposto una lunghezza minima di 15 caratteri. L'alternativa, pari a 8 caratteri, richiederebbe l'autenticazione a due fattori. La proponente ha osservato che gli utenti potrebbero trovarla scomoda, ma ha approvato la scelta per la sua semplicità e per la maggiore sicurezza.
      ],
      decisione: [La password deve avere almeno 15 caratteri. L'autenticazione a due fattori non è richiesta.],
    ),
    (
      id: 61,
      titolo: "Scadenza della sessione per inattività",
      descrizione: [
        Il gruppo ha proposto il logout automatico dopo 25 minuti di inattività, con la possibilità per ciascun utente di modificare la durata. La proponente ha approvato il valore predefinito, ma ha chiesto che la modifica spetti all'amministratore e che l'impostazione sia unica per tutti gli utenti.

        Alla domanda se prevedere anche una durata massima, la proponente ha precisato che un utente che sta usando la piattaforma non deve essere disconnesso.
      ],
      decisione: [La sessione scade dopo 25 minuti di inattività. La durata può essere modificata solo dall'amministratore di gestione, con un valore unico per tutti gli utenti. Gli utenti attivi non vengono disconnessi.],
    ),
    (
      id: 62,
      titolo: "Tentativi di accesso falliti",
      descrizione: [
        Il gruppo ha illustrato la regola prevista per i tentativi di accesso falliti: dopo 5 errori l'account viene bloccato per 15 minuti. La proponente non ha espresso obiezioni.
      ],
      decisione: [Dopo 5 tentativi di accesso falliti l'account viene bloccato per 15 minuti.],
    ),
    (
      id: 63,
      titolo: "Email aziendale e servizio di invio",
      descrizione: [
        Il gruppo ha proposto di associare a ogni utente un'email appartenente al dominio aziendale verificato, impedendo l'invio delle credenziali a indirizzi personali. Ha inoltre chiesto se vi fossero vincoli sul servizio da utilizzare per l'invio delle email.
      ],
      decisione: [Sono ammessi solo indirizzi email del dominio aziendale. La scelta del servizio di invio delle email è lasciata al gruppo.],
    ),
    (
      id: 64,
      titolo: "Comunicazione delle credenziali",
      descrizione: [
        Il gruppo ha chiesto se, alla creazione di un account, l'amministratore debba poter inviare le credenziali via email, visualizzarle a schermo o stamparle.

        La proponente ha escluso la stampa. Ha osservato che, in linea teorica, nemmeno l'amministratore dovrebbe poter vedere la password, ma che nella pratica la visualizzazione a schermo è comoda, perché gli utenti la dimenticano spesso.
      ],
      decisione: [Le credenziali possono essere inviate via email o visualizzate a schermo dall'amministratore. La stampa non è prevista.],
    ),
    (
      id: 65,
      titolo: "Eliminazione di account e dashboard e trasferimento di proprietà",
      descrizione: [
        Riprendendo la decisione D50, secondo cui gli account vengono disabilitati, il gruppo ha proposto che un'eventuale eliminazione consista nell'anonimizzazione di nome utente, email e password, conservando nel database il resto della storia dell'utente. Per le dashboard, invece, la proponente ha indicato che possono essere eliminate direttamente. L'eliminazione è consentita al proprietario della dashboard e, per tutte le dashboard, all'amministratore di gestione.

        Il gruppo ha inoltre proposto di poter trasferire la proprietà delle dashboard quando un amministratore lascia l'azienda. La proponente l'ha ritenuto possibile, ricordando però che un amministratore può accedere a qualsiasi dashboard, anche se non gli è stata assegnata.

        Per il cambio dell'amministratore di gestione, la proponente ha spiegato che di solito si utilizza un account generico, di cui vengono passate le credenziali a chi subentra.
      ],
      decisione: [L'eliminazione di un account ne anonimizza i dati, conservandone la storia; le dashboard possono essere eliminate definitivamente. È previsto il trasferimento di proprietà delle dashboard, che restano comunque accessibili a tutti gli amministratori.],
    ),
    (
      id: 66,
      titolo: "Filtri predefiniti di una dashboard",
      descrizione: [
        Il gruppo ha chiesto se i filtri predefiniti di una dashboard debbano essere impostati dall'amministratore o dal singolo utente, e se i filtri debbano essere azzerati a ogni apertura. La proponente ha indicato che l'impostazione spetta all'amministratore e ha confermato il ripristino a ogni apertura.
      ],
      decisione: [I filtri predefiniti sono impostati dall'amministratore. Alla riapertura di una dashboard i filtri tornano a quelli predefiniti, o restano vuoti se non ce ne sono.],
    ),
    (
      id: 67,
      titolo: "Dimensione minima dei widget",
      descrizione: [
        Il gruppo ha osservato che, sotto una certa dimensione, i widget diventano illeggibili e le informazioni vengono tagliate. Ha quindi proposto una dimensione minima di 3 × 2, oltre la quale il widget può solo essere ingrandito, senza limitare il numero di widget di una dashboard. In alternativa ha proposto taglie predefinite (S, M, L, XL).

        La proponente ha lasciato la scelta al gruppo, esprimendo una preferenza per il minimo di 3 × 2. Vedendo in seguito le taglie già realizzate per le schede KPI, ha indicato che possono essere mantenute.
      ],
      decisione: [Ogni widget ha una dimensione minima di 3 × 2, senza limiti al numero di widget per dashboard. Le taglie già realizzate per le schede KPI possono essere mantenute.],
    ),
    (
      id: 68,
      titolo: "Gerarchie per l'esplorazione dei dati",
      descrizione: [
        Il gruppo ha chiesto quali gerarchie utilizzare per l'esplorazione dei dati a diversi livelli di dettaglio (drill-down), il cui effetto è limitato al widget selezionato. La proponente ha indicato le due gerarchie principali:

        - *Prodotti:* tipo articolo, linea, settore, famiglia, sottofamiglia e articolo.
        - *Clienti:* gruppo d'acquisto, gruppo, intestatario, insegna e punto di consegna. Nei dataset sono spesso valorizzati solo l'intestatario e il punto di consegna.
      ],
      decisione: [L'esplorazione dei dati segue le gerarchie dei prodotti e dei clienti indicate dalla proponente.],
    ),
    (
      id: 69,
      titolo: "Limiti di utilizzo dell'assistente AI",
      descrizione: [
        Il gruppo ha chiesto quali limiti prevedere per l'uso dell'AI, proponendo un numero di richieste giornaliere per utente, un numero di token per richiesta e un tetto massimo.

        La proponente ha suggerito due livelli. A livello aziendale, un numero massimo di richieste mensili o di credito consumato, ottenibile in parte anche con i limiti offerti dai provider, come OpenAI e Anthropic. A livello di singolo utente, un limite sul numero di richieste o sul credito consumato, preferibile al numero di token, che è un'indicazione relativa.
      ],
      decisione: [I limiti dell'AI sono previsti a livello aziendale e per singolo utente, espressi in numero di richieste o credito consumato e non in token.],
    ),
    (
      id: 70,
      titolo: "Proposta di rimozione dei widget da parte dell'AI",
      descrizione: [
        Il gruppo ha chiesto se la proposta di rimozione di alcuni widget da parte dell'assistente AI vada classificata come obbligatoria o come desiderabile, al pari dei suggerimenti di nuovi widget (D47).
      ],
      decisione: [La proposta di rimozione dei widget da parte dell'assistente AI è un requisito desiderabile.],
    ),
    (
      id: 71,
      titolo: "Profilo dell'utente",
      descrizione: [
        Il gruppo ha proposto la modifica del profilo, con nome, cognome e immagine. La proponente ha ritenuto l'immagine una funzionalità gradevole ma poco utilizzata, da realizzare solo se avanza tempo. Il gruppo ha indicato come formati ammessi JPEG, PNG e WebP, con dimensione massima di 3000 × 3000 pixel.
      ],
      decisione: [L'utente può modificare nome e cognome. L'immagine del profilo è un requisito opzionale, nei formati JPEG, PNG e WebP e con dimensione massima di 3000 × 3000 pixel.],
    ),
    (
      id: 72,
      titolo: "Duplicazione di una dashboard",
      descrizione: [
        Il gruppo ha proposto la duplicazione di una dashboard, utile per provare modifiche senza alterare l'originale o per svilupparne due versioni distinte, e ha chiesto con quale priorità classificarla.
      ],
      decisione: [La duplicazione di una dashboard è un requisito desiderabile.],
    ),
    (
      id: 73,
      titolo: "Salvataggio delle combinazioni di filtri",
      descrizione: [
        Il gruppo ha chiesto se sia utile permettere agli utenti di salvare combinazioni personali di filtri. La proponente ha sconsigliato di prevederlo, coerentemente con il ripristino dei filtri a ogni apertura (D66).
      ],
      decisione: [Il salvataggio delle combinazioni di filtri non è previsto.],
    ),
    (
      id: 74,
      titolo: "Lingua dell'interfaccia e dell'assistente AI",
      descrizione: [
        Il gruppo ha chiesto se, oltre all'italiano, sia necessaria una versione in inglese.
      ],
      decisione: [La lingua italiana è sufficiente. La versione inglese è un requisito opzionale.],
    ),
    (
      id: 75,
      titolo: "Tempo di risposta dell'assistente AI",
      descrizione: [
        Il gruppo ha proposto un tempo di risposta dell'assistente AI entro 20 secondi. La proponente l'ha ritenuto ragionevole: gli utenti si stanno abituando ad attendere e il tempo dipende dalla richiesta, con un margine di intervento limitato da parte del gruppo.
      ],
      decisione: [Un tempo di risposta di 20 secondi è accettabile per l'assistente AI.],
    ),
    (
      id: 76,
      titolo: "Interruzione delle interrogazioni generate dall'AI",
      descrizione: [
        Il gruppo ha chiesto se un'interrogazione generata dall'AI possa essere interrotta automaticamente dopo un tempo prefissato, ad esempio 10 secondi. La proponente ha sconsigliato un'interruzione a prescindere, perché la durata dipende dai dati e dal tipo di richiesta, e ha chiesto che sia l'utente a poter fermare l'operazione.
      ],
      decisione: [L'utente può interrompere in qualsiasi momento l'elaborazione dell'AI. Non è previsto un tempo massimo con interruzione automatica.],
    ),
    (
      id: 77,
      titolo: "Browser supportati",
      descrizione: [
        Il gruppo ha chiesto se garantire il supporto ai browser dal 2020 in poi o solo alle versioni più recenti. La proponente ha indicato che le aziende aggiornano ormai i sistemi con molta frequenza, anche per ragioni di sicurezza, e che non è necessario supportare versioni datate.
      ],
      decisione: [La piattaforma supporta l'ultima versione stabile di Chrome, Edge e Firefox.],
    ),
    (
      id: 78,
      titolo: "Schede KPI",
      descrizione: [
        Il gruppo ha presentato il prototipo delle schede KPI con i quattro indicatori iniziali: fatturato netto, margine medio ponderato, quantità e numero di intestatari. Ogni scheda confronta l'anno corrente (linea blu continua) con il precedente (linea tratteggiata) e riporta la variazione percentuale. Sono stati mostrati anche le diverse taglie e i casi limite: valore negativo senza confronto, valore zero, dato non disponibile, dati mancanti nell'andamento ed errore di caricamento.

        Dal confronto sono emerse le seguenti indicazioni:

        - *Indicatori:* quelli presentati sono i più utilizzati; fatturato e margine sono i due fondamentali.
        - *Obiettivi:* quando esiste un obiettivo, ad esempio il budget mensile di fatturato, il dato è di norma già presente nel gestionale e nel grafico prende il posto del valore dell'anno precedente. L'inserimento manuale non è necessario.
        - *Altri periodi di confronto:* il confronto con il mese precedente o su più anni può essere interessante ma non è essenziale. Il riferimento abituale è l'anno precedente, anche perché la stagionalità rende poco significativo il confronto tra mesi consecutivi.
        - *Anno precedente negativo:* per evitare che la variazione percentuale risulti falsata, al denominatore va usato il valore assoluto.
      ],
      decisione: [I quattro indicatori presentati sono confermati. Il confronto avviene con l'anno precedente oppure con l'obiettivo presente nei dati, mentre gli altri periodi sono facoltativi. La variazione percentuale si calcola con il valore assoluto al denominatore.],
    ),
    (
      id: 79,
      titolo: "Mappe geografiche",
      descrizione: [
        Il gruppo ha presentato il prototipo della mappa a bolle interattiva. I clienti vicini sono raggruppati in un'unica bolla, il cui colore dipende dal numero di clienti; aumentando lo zoom compaiono i singoli clienti, con una bolla di dimensione proporzionale all'indicatore scelto. Si possono selezionare l'indicatore, il periodo e la posizione da rappresentare, tra punto di consegna e intestatario.

        Dal confronto sono emerse le seguenti indicazioni:

        - *Coordinate mancanti:* nel dataset fornito, circa il 43% del fatturato del 2025 è associato a clienti senza coordinate. La proponente ha confermato che può capitare anche nei dati reali: in questi casi il dato va trattato come mancante.
        - *Dati logistici:* dati come le consegne giornaliere e i mezzi potrebbero arrivare in futuro, quindi il gruppo ne terrà conto.
        - *Sfondo cartografico:* il gruppo ha scelto OpenStreetMap perché gratuito e per non dipendere da un servizio a pagamento. La proponente ha osservato che i clienti sono abituati a Google Maps, ma ha ritenuto la scelta adatta al progetto.
        - *Mappa per provincia o regione:* non è necessaria. È presente in diversi strumenti di Business Intelligence, ma nell'esperienza della proponente gli utenti non la utilizzano.
      ],
      decisione: [La mappa a bolle con sfondo OpenStreetMap è approvata. I clienti senza coordinate sono trattati come dato mancante e la mappa colorata per provincia o regione non è prevista.],
    ),
    (
      id: 80,
      titolo: "Esportazione in Excel",
      descrizione: [
        Il gruppo ha illustrato la soluzione sperimentata per l'esportazione in Excel, basata su SheetJS e comune alle due librerie di tabelle in valutazione, Tabulator e Simple Table. Ha chiesto se, con il caricamento progressivo delle righe (D38), vadano esportate tutte le righe o solo quelle già visualizzate.

        La proponente ha chiarito che l'esportazione deve sempre essere completa: se le righe che rispettano i filtri sono 100 e l'utente ne sta visualizzando 20, vanno esportate tutte e 100.
      ],
      decisione: [L'esportazione in Excel comprende tutte le righe che rispettano i filtri attivi, anche se non ancora caricate a schermo.],
    ),
    (
      id: 81,
      titolo: "Esportazione in PDF",
      descrizione: [
        Il gruppo ha illustrato l'esportazione in PDF dei singoli widget e dell'intera dashboard, con un'impaginazione dedicata alla stampa e la gestione di più pagine. Ha chiesto se sia preferibile mantenere la disposizione dei widget scelta dall'utente o adottare un'impaginazione ottimizzata per i fogli.

        La proponente ha osservato che una riproduzione del tutto fedele è difficile da ottenere e ha suggerito, come soluzione più semplice, di disporre i widget uno dopo l'altro, in modo che anche le tabelle abbiano lo spazio necessario. L'esportazione può occupare più pagine.
      ],
      decisione: [L'esportazione in PDF della dashboard utilizza un'impaginazione dedicata, anche su più pagine, senza l'obbligo di riprodurre la disposizione a schermo.],
    ),
    (
      id: 82,
      titolo: "Interazione tra filtri globali e filtri locali",
      descrizione: [
        Il gruppo ha illustrato l'approccio sperimentato per il filtraggio: i filtri globali sono applicati lato server tramite DuckDB, quelli locali lato client. Sono stati integrati i filtri per periodo, provincia di consegna, linea di prodotto e agente. Ha poi chiesto come gestire un filtro globale e uno locale che agiscono sulla stessa dimensione.

        La proponente ha chiarito che i filtri globali si applicano a tutti i widget della dashboard, mentre quelli locali solo ai widget del gruppo che li contiene. I due filtri si combinano: con il filtro globale "Veneto", un filtro locale "Venezia" restringe ulteriormente i dati, mentre un filtro locale "Roma" può essere selezionato ma restituisce una tabella vuota.
      ],
      decisione: [I filtri locali agiscono solo sui widget del proprio gruppo e si aggiungono a quelli globali, senza sovrascriverli. Una combinazione incompatibile produce un risultato vuoto.],
    ),
    (
      id: 83,
      titolo: "Conferma delle eliminazioni richieste all'AI",
      descrizione: [
        Il gruppo ha chiesto se sia necessaria una conferma esplicita quando un utente autorizzato chiede all'assistente AI di eliminare una card o una dashboard.
      ],
      decisione: [L'eliminazione di una card o di una dashboard tramite l'assistente AI richiede la conferma esplicita dell'utente.],
    ),
    (
      id: none,
      titolo: "Prossimo incontro",
      descrizione: [
        Il gruppo aveva inizialmente proposto il 2027-01-08. Considerato l'avanzamento ridotto previsto durante le festività, è stato concordato di svolgere il prossimo incontro di SAL venerdì 2027-01-15, prima della sessione d'esame; la proponente è disponibile anche ad anticiparlo di qualche giorno. La cadenza degli incontri durante la sessione sarà valutata in seguito.

        Il gruppo ha inoltre ricordato di aver inviato via email alla proponente il verbale dell'incontro precedente. La proponente resta disponibile a rispondere via email a ulteriori domande.
      ],
      decisione: none,
    ),
  ),

  // AZIONI DA SVOLGERE
  azioni: (
    (
      [A78],
      [Aggiornare l'Analisi dei Requisiti con le decisioni emerse nell'incontro.],
      RP + ", " + MMO,
      "2026-12-31",
      "D59-D83",
    ),
    (
      [A79],
      [Verificare e, dove necessario, adeguare i prototipi delle schede KPI e delle mappe geografiche alle indicazioni della proponente.],
      MMI,
      "2026-12-31",
      "D78, D79",
    ),
    (
      [A80],
      [Verificare e, dove necessario, adeguare l'esportazione in Excel e PDF e il sistema di filtraggio alle indicazioni della proponente.],
      LS,
      "2026-12-31",
      "D80-D82",
    ),
    (
      [A81],
      [Confermare via email alla proponente l'orario del prossimo incontro di SAL.],
      EH,
      "2026-12-31",
      "-----",
    ),
    (
      [A82],
      [Inviare il verbale alla proponente per l'approvazione e la firma.],
      EH,
      "2026-12-31",
      "-----",
    ),
  ),
)
