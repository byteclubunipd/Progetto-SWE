// Nomenclatura: VI_YYYY-MM-DD.typ oppure VE_YYYY-MM-DD.typ,
// senza versione nel nome.
//

#import "/docs/5_Templates/verbale.typ": *


#show: verbale.with(
  // INFORMAZIONI GENERALI
  titolo: "Verbale riunione",
  data: "2026-12-14",
  versione: false,
  firma: false,
  daFirmare: true,
  mostraRegistro: false,
  // INFORMAZIONI SUL DOCUMENTO
  autori: (EH,),
  redattore: EH,
  verificatore: BG,
  uso: "Esterno",
  stato: "Da approvare",


  // DETTAGLI DELLA RIUNIONE
  tipoRiunione: "Riunione esterna",
  luogo: "Microsoft Teams",
  oraInizio: "15:00",
  oraFine: "15:30", 
  responsabile: EH, 
  scriba: RP, 
  partecipanti: (
    "Gianluca Carlesso (Ergon S.r.l.)",
    EH + " (Responsabile)",
    RP + " (Analista)",
    BG + " (Verificatore)",
    MMI + " (Progettista)",
    LS + " (Progettista)",
  ),
  assenti: (
    MMO + " (Analista)",
  ),

  // ORDINE DEL GIORNO
  ordineDelGiorno: (
    [Presentazione dei test sulle librerie per grafici e tabelle pivot.],
    [Chiarimenti su misure, volumi e livello di dettaglio dei dati delle tabelle pivot.],
    [Chiarimenti sulle mappe geografiche.],
    [Problemi riscontrati nell'uso delle API dei servizi LLM.],
    [Chiarimenti sui dubbi emersi dalla prima stesura dell'Analisi dei Requisiti.],
    [Data del prossimo incontro di SAL.],
  ),

  // DISCUSSIONE E DECISIONI

  discussione: (
    (
      id: 36,
      titolo: "Test delle librerie per grafici e tabelle",
      descrizione: [
        Il gruppo ha presentato i risultati dei test svolti sulle librerie di visualizzazione: Apache ECharts e Plotly.js per i grafici, PivotSpec con Tabulator e Simple Table per le tabelle e le tabelle pivot. Sono stati mostrati i grafici a barre, a linee, a torta e gli indicatori a quadrante (gauge), che coprono la maggior parte dei requisiti relativi ai grafici. Per i grafici il gruppo è orientato verso Apache ECharts, mentre per le tabelle la scelta è ancora aperta.

        Il gruppo ha illustrato la differenza principale tra le due soluzioni per le tabelle: con Tabulator la pivot viene calcolata lato server, mentre Simple Table può calcolarla direttamente nel browser, permettendo ad esempio di scambiare righe e colonne senza una nuova richiesta. Il gruppo ha chiesto se la proponente avesse una preferenza tra le due modalità.
      ],
      decisione: [La scelta tra il calcolo della pivot lato server e lato browser è lasciata al gruppo, sulla base delle prestazioni misurate.],
    ),
    (
      id: 37,
      titolo: "Misure da supportare nelle tabelle pivot",
      descrizione: [
        Il gruppo ha chiesto quali misure debbano essere supportate (somme, medie, medie ponderate, conteggi, conteggi distinti, percentuali, rapporti), per valutare quale libreria richieda meno sviluppo di funzioni personalizzate.

        La proponente ha indicato che si usano principalmente le operazioni aritmetiche di base (somma, moltiplicazione, divisione) e molto spesso i conteggi distinti. Le medie sono usate meno, e di solito si ottengono come misura derivata, dividendo il totale di una misura per il totale di un'altra. La mediana e misure simili non sono necessarie.

        La proponente ha inoltre osservato che, con un database come DuckDB alle spalle, eseguire l'aggregazione lato server riduce molto i tempi di caricamento rispetto al trasferimento via rete dei record per aggregarli nel browser.
      ],
      decisione: [Le misure da supportare sono le operazioni aritmetiche di base, le misure derivate e, obbligatoriamente, il conteggio distinto. L'aggregazione lato server è l'orientamento generale consigliato.],
    ),
    (
      id: 38,
      titolo: "Volumi, prestazioni e visualizzazione delle righe",
      descrizione: [
        La proponente ha consigliato di verificare le prestazioni con estrazioni più dettagliate rispetto a quelle per canale, ad esempio per punto di consegna o per articolo, eventualmente con linea, settore e famiglia: i dati aggregati per canale producono pochi record e non mettono in evidenza le differenze tra le librerie.

        Alla domanda sui volumi massimi di una singola pivot, la proponente ha indicato che il dato aggregato non dovrebbe superare le 10.000 righe, perché deve poter essere interpretato dall'utente. Il gruppo ha riferito che nei test entrambe le librerie restano sotto il secondo fino a 100.000 righe, mentre Simple Table oltre le 500.000 righe arriva a 2-3 secondi.

        Sulla modifica in tempo reale di righe e colonne, la proponente ha sconsigliato il ricaricamento della pagina e ha suggerito di mostrare inizialmente le prime 50-100 righe, dando all'utente la possibilità di visualizzarne altre, idealmente tramite scorrimento. Per quanto riguarda il livello di dettaglio dei dati forniti alla pivot, ogni widget avrà la propria query e la pivot si baserà sui dati restituiti da quella query.
      ],
      decisione: [Il volume di riferimento per una singola pivot è di 10.000 righe aggregate. Le righe vengono caricate progressivamente (prime 50-100, poi a scorrimento) senza ricaricare la pagina, e ogni widget lavora sui dati restituiti dalla propria query.],
    ),
    (
      id: 39,
      titolo: "Modifica delle tabelle da parte dell'assistente AI",
      descrizione: [
        Il gruppo ha chiesto se l'assistente AI debba poter modificare anche l'aspetto grafico della pivot (ad esempio rendere in grassetto la prima colonna) o soltanto la sua configurazione, come avviene nei test attuali tramite la modifica di file JSON.

        La proponente ha indicato che l'aspetto grafico resta su una configurazione standard: il gruppo definisce un modello di tabella e l'AI ne modifica i dati e la configurazione. Possono essere previste alcune opzioni di formattazione nella specifica, ad esempio la colorazione alternata delle righe.
      ],
      decisione: [L'assistente AI modifica la configurazione e i dati delle tabelle, non il layout grafico, che segue un modello standard con alcune opzioni di formattazione predefinite.],
    ),
    (
      id: 40,
      titolo: "Mappe geografiche",
      descrizione: [
        Il gruppo ha chiesto chiarimenti sul requisito delle mappe geografiche. La proponente ha spiegato che si intendono mappe in stile Google Maps, in cui a partire da latitudine, longitudine e un valore numerico viene mostrato un marker nella posizione corrispondente. Un esempio d'uso è il responsabile della logistica che visualizza le consegne della giornata, la distribuzione dei clienti sul territorio e il mezzo che servirà ciascun punto.

        Il gruppo ha osservato che Apache ECharts offre il supporto alle mappe.
      ],
      decisione: [Le mappe geografiche sono un requisito da lasciare tra gli ultimi da sviluppare.],
    ),
    (
      id: 41,
      titolo: "Tema chiaro e scuro e gestione del contesto con le API LLM",
      descrizione: [
        Il gruppo ha riferito che i test sul cambio tra tema chiaro e scuro e sulla modifica tramite AI della specifica JSON tipizzata della dashboard non hanno evidenziato problemi.

        È emerso però un problema di contesto: se il modello chiede un chiarimento e l'utente risponde, il modello non ricorda la richiesta precedente. La proponente ha spiegato che le API funzionano senza memoria: a ogni chiamata va inviato l'intero contesto della conversazione, come fanno le applicazioni di chat. Per contenere il consumo di token si possono adottare due strategie: una finestra mobile (sliding window) di dimensione fissa, oppure la generazione periodica di un riassunto della conversazione, richiesto al modello stesso quando il contesto si avvicina al limite, da inviare al posto della cronologia completa.
      ],
      decisione: [Il gruppo gestirà il contesto della conversazione lato applicazione, inviandolo a ogni chiamata e adottando una finestra mobile o un riassunto periodico.],
    ),
    (
      id: 42,
      titolo: "Chiave API di Anthropic e scelta del modello",
      descrizione: [
        Il gruppo ha mostrato che le chiamate all'API di Anthropic restituiscono l'errore 502 per chiave non valida. La proponente ha comunicato che la chiave precedente era a tempo e che ne invierà una nuova, con un limite di utilizzo.

        La proponente ha inoltre consigliato di utilizzare Claude Opus anziché Claude Fable, che consuma molti token ed è destinato a casi molto specifici. Il gruppo ha confermato l'intenzione di svolgere test comparativi tra modelli e provider, valutandone il consumo di token e la qualità delle risposte.
      ],
      decisione: [La proponente invierà una nuova chiave API di Anthropic. Il gruppo utilizzerà Claude Opus e svolgerà test comparativi tra modelli e provider.],
    ),
    (
      id: 43,
      titolo: "Recupero e reimpostazione della password",
      descrizione: [
        Il gruppo ha chiesto se sia richiesto un sistema di recupero della password. La proponente ha indicato che è opportuno prevedere l'invio di un'email con un collegamento per reimpostare la password, e che l'amministratore di gestione deve poter reimpostare la password degli utenti assegnandone una nuova.
      ],
      decisione: [Sono previsti il recupero della password tramite email e la reimpostazione della password degli utenti da parte del amministratore di gestione.],
    ),
    (
      id: 44,
      titolo: "Gerarchia degli attori",
      descrizione: [
        Il gruppo ha proposto una gerarchia in cui l'amministratore è una specializzazione dell'utente autenticato, e ha chiesto se l'amministratore di gestione, che gestisce utenti, permessi e limiti delle API, debba poter fare anche ciò che fanno gli altri utenti.

        La proponente ha confermato che l'amministratore di gestione deve poter anche visualizzare e modificare le dashboard: è tipicamente utente tecnico, con configurazioni aggiuntive come le chiavi dell'AI, a cui gli altri si rivolgono quando un dato non torna, e deve quindi poter accedere a quei dati.
      ],
      decisione: [L'amministratore di gestione eredita le funzionalità degli altri utenti, compresa la visualizzazione e la modifica delle dashboard, oltre alle configurazioni tecniche.],
    ),
    (
      id: 45,
      titolo: "Durata della sessione",
      descrizione: [
        Il gruppo ha proposto una scadenza della sessione dopo circa 10 minuti di inattività. La proponente l'ha ritenuta troppo breve: un utente, ad esempio un commerciale, può restare al telefono per un quarto d'ora e ritrovarsi disconnesso.
      ],
      decisione: [Il tempo di inattività prima della scadenza della sessione va aumentato rispetto ai 10 minuti proposti.],
    ),
    (
      id: 46,
      titolo: "Modifica della password al primo accesso",
      descrizione: [
        Poiché gli account vengono creati dall'amministratore di gestione, il gruppo ha chiesto se l'utente debba essere obbligato a modificare la password al primo accesso.
      ],
      decisione: [La modifica della password al primo accesso non è obbligatoria: l'utente può mantenere quella assegnata.],
    ),
    (
      id: 47,
      titolo: "Classificazione dei requisiti dell'assistente AI",
      descrizione: [
        Il gruppo ha spiegato di aver classificato i requisiti dell'AI in base al suo ruolo: tra gli obbligatori le funzionalità attive, in cui è l'utente a chiedere all'AI di analizzare i dati o creare grafici; tra i desiderabili quelle proattive, in cui è l'AI a segnalare incongruenze o a suggerire widget.

        La proponente ha ritenuto ragionevole la divisione, ma ha chiesto di includere almeno una funzionalità di base in cui l'AI fornisce indicazioni e spiegazioni sui dati visualizzati. I suggerimenti di grafici e la segnalazione di incongruenze possono restare in secondo piano.
      ],
      // DA CONFERMARE: dalla trascrizione non è chiaro se la funzionalità di base vada tra gli obbligatori o tra i desiderabili.
      decisione: [La classificazione proposta è mantenuta, aggiungendo una funzionalità di base di spiegazione dei dati visualizzati. I suggerimenti di widget e la segnalazione di incongruenze restano tra i requisiti desiderabili.],
    ),
    (
      id: 48,
      titolo: "Aggiornamento dei dati",
      descrizione: [
        Il gruppo ha chiesto se l'aggiornamento dei dati debba avvenire automaticamente a intervalli regolari o su richiesta dell'utente. La proponente ha sconsigliato l'aggiornamento automatico: durante un'analisi prolungata, un ricaricamento con dati variati farebbe perdere il lavoro svolto.
      ],
      decisione: [I dati vengono aggiornati su richiesta dell'utente, tramite un apposito pulsante.],
    ),
    (
      id: 49,
      titolo: "Permessi di esportazione",
      descrizione: [
        Il gruppo ha chiesto se l'esportazione debba essere disponibile a tutti gli utenti o soggetta a un'autorizzazione dell'amministratore.
      ],
      decisione: [L'esportazione può essere disponibile a tutti gli utenti. La possibilità di disabilitarla per alcuni utenti è da classificare tra i requisiti desiderabili o opzionali.],
    ),
    (
      id: 50,
      titolo: "Disabilitazione degli account",
      descrizione: [
        Il gruppo ha chiesto se un account debba poter essere eliminato o soltanto disabilitato. La proponente ha indicato che di norma un account non viene eliminato, perché conserva la tracciabilità delle operazioni svolte dall'utente.
      ],
      decisione: [Gli account degli utenti vengono disabilitati e non eliminati.],
    ),
    (
      id: 51,
      titolo: "Proprietà e condivisione delle dashboard",
      descrizione: [
        Il gruppo ha chiesto se una dashboard creata da un amministratore resti sua o sia condivisa con gli altri amministratori, che potrebbero quindi modificarla.
      ],
      decisione: [La dashboard resta all'amministratore che l'ha creata, che sceglie a quali utenti renderla visibile.],
    ),
    (
      id: 52,
      titolo: "Gruppi di utenti",
      descrizione: [
        Il gruppo ha chiesto se sia utile poter raggruppare gli utenti, ad esempio per team di progetto, in modo da assegnare una dashboard a un gruppo e renderla disponibile automaticamente a tutti i suoi membri. La proponente ha confermato che generalmente è una funzionalità utile.
      ],
      decisione: [È prevista la possibilità di raggruppare gli utenti e di assegnare le dashboard a un gruppo.],
    ),
    (
      id: none,
      titolo: "Prossimo incontro",
      descrizione: [
        Il prossimo incontro di SAL cade nella settimana di Natale. La proponente è disponibile lunedì 2026-12-21 in tarda mattinata (non prima delle 10:30) e martedì 2026-12-22 in tarda mattinata o nel pomeriggio; non è disponibile mercoledì 2026-12-23 dopo le 15:30 né il 2026-12-25. Il gruppo valuterà anche un ricevimento con il professor Cardin sull'Analisi dei Requisiti prima di fissare la data, e la comunicherà via email.
      ],
      decisione: none,
    ),
  ),

  // AZIONI DA SVOLGERE

  // DA CONFERMARE: incaricati e scadenze
  azioni: (
    (
      [A55],
      [Comunicare via email alla proponente giorno e orario del prossimo incontro di SAL.],
      EH,
      "2026-12-17",
      "-----",
    ),
    (
      [A56],
      [Aggiornare l'Analisi dei Requisiti con le decisioni emerse nell'incontro.],
      RP,
      "2026-12-21",
      "D43-D52",
    ),
    (
      [A57],
      [Ripetere i test di prestazione delle tabelle pivot su estrazioni per articolo o punto di consegna e completare la scelta della libreria.],
      MMI,
      "2026-12-21",
      "D36-D38",
    ),
    (
      [A58],
      [Gestire il contesto della conversazione con l'assistente AI tramite finestra mobile o riassunto.],
      LS,
      "2026-12-23",
      "D41",
    ),
    (
      [A59],
      [Configurare la nuova chiave API di Anthropic e svolgere i test comparativi tra modelli e provider.],
      RP,
      "2026-12-23",
      "D42",
    ),
    (
      [A60],
      [Inviare il verbale alla proponente per l'approvazione e la firma.],
      EH,
      "2026-12-17",
      "-----",
    ),
  ),
)
