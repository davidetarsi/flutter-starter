# Frequenza — template Flutter e roadmap di implementazione

Data: 10 novembre 2026. Stato: proposta iniziale da rivedere prima dell'implementazione. Nome provvisorio.

## Obiettivo e scelte iniziali

Creare una piccola radio per scoprire stazioni nel mondo: apri l'app, tocchi «Sintonizza» e ascolti una stazione; un altro tocco porta altrove. Frequenza sarà il primo progetto usato per validare un template Flutter personale derivato selettivamente da PackLog.

Scelte proposte, ancora modificabili: Android come prima piattaforma verificata; UI in italiano con stringhe localizzabili; una schermata principale e un pannello preferiti; nessun account, posizione o backend proprietario. iOS resta una fase successiva di verifica e distribuzione. Il player e Radio Browser appartengono a Frequenza, non al template generico.

Il template deve essere facile da capire, rinominare e personalizzare. La prima struttura è rapida; estrazione pulita, documentazione e verifica del riuso richiedono più attenzione. Non si duplica PackLog e poi si cancella il superfluo.

## Analisi mirata di PackLog

Esaminati nel repository remoto: bootstrap.dart, struttura core/shared/features, feature items, repository e relativo wiring, componenti DsButton/DsErrorState e file del tema. È una ricognizione mirata, non un audit completo; non sono state modificate parti di PackLog né verificata la compilazione.

| Elemento osservato | Decisione per il template | Motivo |
| --- | --- | --- |
| Funzionalità raccolte in features | Conservare l'organizzazione per feature | UI e logica di una funzionalità restano vicine. |
| Tema, spaziature, testi, colori semantici e AppMotion centralizzati | Estrarre convenzioni e un piccolo gruppo di componenti | Riutilizzo del design senza imporre il marchio arancione o le schermate di PackLog. |
| bootstrap.dart integra persistenza, migrazioni, auth e diversi SDK | Scrivere un bootstrap piccolo con composizione esplicita | La micro-app non eredita inizializzazioni estranee. Conservare il principio del primo frame rapido. |
| item_repository.dart contiene sia interfaccia sia provider e importa database/auth | Separare contratto Dart, implementazione e provider | Il contratto deve essere utilizzabile senza Flutter, Riverpod o database. È un miglioramento per la nuova base, non la prova di un bug in PackLog. |
| shared contiene temi ma anche servizi, modelli e provider | Usare ui per il design, core per infrastruttura trasversale e feature per il resto | Evitare che shared diventi un contenitore indistinto. |
| Componenti UI dipendono da costanti e localizzazione di PackLog | Riprendere solo i componenti necessari, rendendo esplicite le dipendenze | Per esempio gli stati di errore ricevono testo/callback senza conoscere il prodotto. |
| Errori generici e rendering utente già separati in parte | Definire pochi errori applicativi tipizzati e una traduzione in messaggi | Timeout e servizio indisponibile devono produrre messaggi e azioni comprensibili. |

Non si avvia un refactoring di PackLog in questa roadmap. Eventuali miglioramenti da riportare saranno un lavoro separato, dopo averli validati nel template.

## Struttura proposta del template

| Percorso | Responsabilità |
| --- | --- |
| lib/main.dart | Entry point minimo. |
| lib/app/bootstrap.dart | Avvio e composizione delle dipendenze. |
| lib/app/app.dart | MaterialApp, tema e localizzazione. |
| lib/app/config/app_config.dart | Configurazione esplicita, con dev/prod solo dove utile. |
| lib/core/errors/ | Errori condivisi realmente necessari. |
| lib/ui/theme/ | Colori semantici, tipografia, spaziature e durate. |
| lib/ui/widgets/ | Pulsante, stato vuoto/errore/caricamento, pochi componenti accessibili. |
| lib/features/example/ | Un esempio piccolo, sostituibile, che dimostra i confini fra layer. |
| test/ | Test delle regole e degli stati osservabili. |
| docs/ | Guida all'architettura, nuova app, nuove feature e release. |
| .github/workflows/ | Formattazione, analisi, test e build verificata. |

Dentro una feature: domain per modelli e contratti Dart, data per adattatori/serializzazione, application per controller e wiring Riverpod, presentation per schermate/widget. Creare solo i layer con una responsabilità concreta. I casi d'uso separati servono quando contengono regole o coordinamento significativo; non per inoltrare ogni chiamata al repository.

Dipendenze ammesse: domain non importa altri layer; data implementa i contratti domain; application coordina domain e riceve adattatori tramite provider; presentation osserva controller e usa componenti UI. Nessuna chiamata HTTP o gestione diretta del player nei widget.

Stack iniziale implementato: Flutter stable, Riverpod con annotations/generator e build_runner, localizzazione Flutter/ARB. La revisione della base in questa roadmap introduce GoRouter e prevede il passaggio a easy_localization. Versioni fissate insieme dopo controllo dell'SDK installato; non copiare i vecchi vincoli di PackLog. Modelli di dati e stati strutturati immutabili con Freezed. Generare la serializzazione con json_serializable per i modelli che attraversano un confine JSON. HTTP e shared_preferences si aggiungono alla prima feature che li usa.

Dichiarare provider, repository e controller Riverpod con annotazioni e code generation anche nell’app pilota. Centralizzare componenti e token riusabili in lib/ui, e usare quella base nelle feature. I generatori lavorano in sviluppo e non diventano servizi runtime.

Nessuna dipendenza base da Supabase, Drift, analytics, audio, geolocalizzazione o autenticazione. Le integrazioni opzionali saranno ricette documentate, senza costruire subito un framework di moduli o un monorepo.

Il template vive in un repository GitHub dedicato; Frequenza viene generata in un altro repository. Correzioni generiche si riportano intenzionalmente nel template. Generare una seconda app vuota è il controllo finale che dimostra il riuso. Mason potrà automatizzare la creazione più avanti.

## Frequenza: prima versione proposta

- Schermata radio con accensione, «Sintonizza», pausa/riprendi, nome della stazione, Paese e genere/lingua quando disponibili.
- Preferiti locali identificati con stationuuid, con metadati minimi e risoluzione aggiornata dello stream quando possibile.
- Riproduzione in background e a schermo spento, notifica multimediale e controlli di sistema; gestione di cuffie scollegate e interruzioni audio.
- Avvio su azione dell'utente: aprire l'app non produce audio improvviso. Nessun falso numero FM inventato: la manopola rappresenta l'esplorazione delle web radio.
- Scelta iniziale orientata alla varietà geografica: selezionare un Paese fra quelli con candidati disponibili, poi una stazione fra candidati filtrati. Non è una promessa di campionamento uniforme di tutte le stazioni del mondo. Evitare ripetizioni recenti per quanto consentito dal pool.
- Nessuna mappa, feed sociale, registrazione audio, riconoscimento brani, abbonamento o Chromecast nella prima versione. Ricerca avanzata, filtri e sleep timer dopo la validazione del flusso essenziale.

### Servizi e flusso audio

Radio Browser fornisce metadati e URL: l'audio arriva direttamente dai server delle emittenti. L'accesso al catalogo non garantisce funzionamento, disponibilità geografica o diritti di ogni stream. Documentare attribuzioni, collegamento alla stazione, privacy dei contatti diretti e condizioni prima della distribuzione.

Usare discovery dei mirror seguendo le indicazioni del servizio, User-Agent identificativo, countrycode/stationuuid, hidebroken e url_resolved. Fallimento di un mirror: fallback limitato verso un altro; mai una singola istanza fissata come unica dipendenza. Contatore di ascolto secondo le indicazioni API, legato a un'azione di ascolto e non al semplice caricamento del catalogo; il suo fallimento non blocca l'audio.

Prima release con stream HTTPS e formati verificati sul dispositivo; nessun bypass globale di TLS o abilitazione generale di traffico non cifrato. Controllare schema anche sugli URL risolti e sui redirect. La copertura effettiva va misurata nel prototipo: non tutti i Paesi o le stazioni avranno candidati adatti.

Cache dei metadati fino a 24 ore, fallback a dati precedenti con indicazione dello stato; nessuna promessa di ascolto offline. Loghi opzionali con fallback testuale e limiti di dimensione. Preferiti persistenti, cache audio non persistente.

Budget iniziale per costruire il pool: nessuna chiamata prima della prima azione di ascolto; una lista di codici Paese, poi al massimo tre richieste di candidati per sintonizzazione, con massimo 50 record per risposta e paginazione/ordinamento casuale dove supportati. Non scaricare tutto il catalogo. Cache limitata a 1.000 stazioni con espulsione delle meno usate; Paesi e candidati validi sono riusati fra azioni. Con cache vuota e servizio indisponibile mostrare errore; non inventare stazioni. Retry dei mirror limitato a un mirror alternativo per richiesta; questi budget limitano il client, non descrivono quote del servizio.

Stack candidato: just_audio per streaming, audio_service per background/controlli e audio_session per focus/interruzioni. La scelta finale e il numero di plugin si confermano nella prova su telefono.

Limiti iniziali proposti: massimo tre stazioni candidate per «Sintonizza», timeout di connessione di otto secondi per candidato, nessun retry infinito. Se manca la rete fermare il ciclo e mostrare un'azione utile. Criteri da tarare con il prototipo, non garanzie di latenza. Ogni nuova sintonizzazione invalida quella precedente: richieste terminate in ritardo non cambiano la stazione e non partono due audio insieme.

Un unico proprietario del player, indipendente dal ciclo di vita della pagina. Pausa deve sospendere l'audio; stop libera la sessione come previsto dalla piattaforma. Tornare in foreground ricostruisce lo stato del player esistente, non ne crea un altro.

Per la radio live «Riprendi» riconnette alla diretta, senza promettere recupero del segmento perso durante la pausa. Dopo stop dalla notifica, mostrare l'ultima stazione in stato fermo, con comando di riascolto. La prova Android comprende configurazione del servizio in foreground e permessi previsti dal target SDK. Rimuovere l'app dalle recenti dovrebbe preservare l'ascolto attivo ove consentito dal sistema; un arresto forzato lo termina e non causa riavvii automatici. Annotare eventuali limiti del dispositivo provato.

### Direzione delle animazioni

Proposta visiva: una piccola radio da viaggio, con manopola e display che rivela il Paese. Da validare con un mockup prima delle animazioni definitive.

1. Inattiva: luce spenta e invito a sintonizzarsi.
2. Ricerca: ago/manopola in movimento e display in transizione, interrompibili.
3. Buffering: indicazione distinta dalla ricerca del catalogo.
4. Ascolto: spia accesa e piccoli movimenti decorativi degli altoparlanti.
5. Pausa/errore: animazioni coerenti con lo stato reale, messaggio e azione accessibili.

Animazioni Flutter integrate e CustomPainter per gli elementi semplici. Rive/Lottie solo se il disegno approvato lo richiede. Nessun visualizzatore dichiarato reattivo al suono senza analisi reale del segnale; nessun permesso microfono per decorazioni. Fruscio di sintonizzazione facoltativo e disattivato di default. Riduzione movimento, semantica dei comandi e layout con testo grande. Niente loop visivi quando l'app non è visibile; il player continua quando richiesto.

## Roadmap con risultati verificabili

Le stime sono ore di lavoro tecnico indicative, non un calendario o una promessa di esecuzione automatica. Escludono attese per feedback, account store, revisione Google e illustrazioni originali complesse. Le dipendenze sono sequenziali: scheletro → prova audio → UI completa → animazioni → build.

| Fase | Attività | Risultato e criterio di uscita | Stima |
| --- | --- | --- | --- |
| 1. Template minimo | Estrarre convenzioni PackLog, separare wiring/contratti, tema parametrico, esempio, istruzioni di rinomina e controlli CI | App neutra compilabile senza servizi esterni; esempio sostituibile; analisi e test verdi | 6–10 h |
| 2. Prova tecnica di Frequenza | Generare l'app dal template; recuperare candidati API; riprodurre stream HTTPS MP3/AAC; provare background sul telefono | Una radio funziona su Android reale anche a schermo spento; risultati registrati per almeno dieci candidati da almeno tre Paesi, inclusi fallimenti; verificato che redirect a HTTP siano rifiutati anche dal player nativo | 4–8 h |
| 3. Esperienza e UI statica | Mockup e scelta direzione; schermata radio, comandi accessibili, preferiti e messaggi | Flusso verificabile con dati finti; copertura inattiva/ricerca/buffering/ascolto/pausa/errore e testo grande | 4–6 h |
| 4. Integrazione affidabile | Repository Radio Browser, mirror, selezione, cache, preferiti, controller, focus audio e controlli sistema | Flusso completo con rete reale; timeout, tap rapidi, stream guasti e riavvio non generano audio concorrente | 8–12 h |
| 5. Animazioni | Manopola, display, spia e dettagli collegati allo stato | Nessun ritardo artificiale all'ascolto; movimento ridotto rispettato e animazioni sospese in background | 4–8 h |
| 6. Build e verifica finale | Test mirati, APK release, misura dimensione/avvio e sessione prolungata; AAB quando identificativo e firma sono configurati | APK installato su dispositivo; checklist manuale conclusa; documentazione release; AAB firmato pronto al caricamento quando credenziali disponibili | 4–6 h |
| 7. Validazione del template | Riportare solo correzioni generiche, verificare l’uso dello starter in Frequenza, generare seconda app neutra, completare guide | Seconda app analizzata/testata e compilata senza audio o riferimenti a Frequenza/PackLog | 2–4 h |

Totale preliminare: 32–54 ore. Prima demo che suona: al termine della fase 2, circa 10–18 ore cumulative. La prova tecnica può far rivedere la stima prima di investire nelle animazioni. Lo scheletro da solo è rapido; la base riutilizzabile comprende anche verifica e documentazione.

## Stato della validazione del template

L’esempio offline usa un modello Freezed con JSON generato e il wiring Riverpod generato. Frequenza esercita le stesse convenzioni su Radio e Preferiti, usa i componenti comuni dello starter nei flussi principali e conserva la lettura dei preferiti v1. Restano la generazione e la verifica di una seconda app neutra seguendo la guida.

## Evoluzione dello starter secondo le convenzioni PackLog

Lo starter diventa la base di riferimento per le nuove app. I flussi comuni seguono le convenzioni di PackLog. Frequenza adotta i componenti applicabili dopo che la nuova base è verificata.

- Base sempre presente. GoRouter con navigazione centralizzata, Riverpod e Freezed generati, easy_localization come in PackLog per le stringhe visibili e accessibili, italiano e inglese come esempio, tema chiaro/scuro/sistema con preferenza persistente.
- Design system. Centralizzare token semantici, tipografia, spaziature, raggi, elevazione, dimensioni dei controlli e movimento. Riutilizzare i componenti generici di PackLog dove servono. La radio avrà un tema di prodotto centralizzato per scocca, display, manopola ed equalizzatore.
- Integrazioni attivabili. Drift con DAO e prova di migrazione. Supabase come default proposto per autenticazione e backend, con SQL e policy RLS versionati. Il sync locale resta un modulo con regole esplicite. Terraform opzionale per il provisioning del progetto, da valutare dopo la prova locale.
- Osservabilità. Logger strutturato locale, Sentry per errori e analytics tipizzati attivabili con configurazione esplicita. Tgram Analytics è il fornitore scelto per gli eventi prodotto. La relativa integrazione è prevista nella fase di osservabilità. Gli esempi usano campi in allowlist e tengono credenziali, dati personali e URL completi fuori dagli eventi.
- Frequenza resta la prova di adozione. Nessuna CI nuova richiesta adesso. La prova con una seconda app neutra resta aperta.

Preferiti asincroni e base condivisa implementati. GoRouter collega home e impostazioni. Easy Localization genera loader e chiavi dai cataloghi IT/EN. Lingua e tema si ripristinano al riavvio. Frequenza usa la stessa base e centralizza il proprio stile radio. Analisi e test superati in entrambi, APK debug ARM64 compilati. Restano i moduli opzionali e la prova della seconda app neutra.

## Verifiche che contano

- Selezione: dati vuoti/malformati, preferenza geografica, assenza di candidati e ripetizioni recenti.
- Rete: timeout, mirror indisponibile, URL non consentito/redirect, cache scaduta e assenza di connessione.
- Concorrenza: vecchia richiesta completata dopo una nuova; tap ripetuti; timeout mentre arriva un evento del player; un solo audio attivo.
- Persistenza: preferiti dopo riavvio, entry non più presente nel catalogo e record locali corrotti recuperabili.
- UI: controlli coerenti con lo stato reale, errori comprensibili, accessibilità e testo ingrandito.
- Dispositivo reale: almeno 30 minuti a schermo spento, cambio Wi-Fi/dati, cuffie scollegate, interruzione audio, stop dalla notifica e ritorno nell'app. Annotare versione Android e dispositivo; un emulatore non dimostra queste condizioni.

Comandi di verifica previsti: dart format --output=none --set-exit-if-changed ., flutter analyze, flutter test, flutter build apk --release. Per lo store: flutter build appbundle --release con firma e identificativo definiti. Non creare chiavi di produzione non concordate né commetterle. I test del template restano indipendenti dai servizi online; i controlli manuali degli stream documentano una fotografia della disponibilità, non una garanzia futura.

## Documentazione da consegnare con il codice

README per partenza rapida; architecture.md per confini e dipendenze; new-project.md per nome/package/icona/configurazione; add-feature.md con una feature esempio; design-system.md per tema e movimento; integrations.md per ricette opzionali; release.md per build/firma/checklist. Frequenza aggiunge radio-browser.md con API, cache, limiti, errori e funzionamento audio.

Prima della fase 1 serve validare questa roadmap; la direzione visiva si sceglie invece sul mockup della fase 3, prima della UI definitiva e delle animazioni. Template e prova tecnica non dipendono da quella scelta. Non sono ancora stati creati template o codice prodotto, eseguite build o provati stream reali. Account Google Play, firma definitiva e pubblicazione sono passaggi successivi, non prerequisiti per la prima demo installabile.

## Fonti consultate

- PackLog: https://github.com/davidetarsi/PackLog — file indicati nell'analisi mirata.
- Radio Browser: https://api.radio-browser.info/ e https://docs.radio-browser.info/
- just_audio: https://pub.dev/packages/just_audio
- audio_service: https://pub.dev/packages/audio_service
- Very Good Core, riferimento per qualità di base: https://cli.vgv.dev/docs/templates/core
- Erengun, riferimento selettivo per UI e documentazione: https://github.com/Erengun/Flutter-Riverpod-Quickstart-Template

Questa roadmap definisce perimetro e milestone; firme Dart e passi di implementazione per ciascun file saranno fissati dopo la validazione, senza anticipare dettagli prima della prova audio.
