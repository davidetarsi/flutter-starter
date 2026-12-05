# Architettura

Organizzazione per funzionalità, non per layer globali. Creare soltanto cartelle e astrazioni necessarie.

| Layer | Responsabilità | Dipendenze |
| --- | --- | --- |
| domain | Modelli e contratti | Dart e annotazioni Freezed/JSON |
| data | Adattatori, parsing, persistenza | domain e SDK del servizio |
| application | Wiring e controller | domain; data solo nel wiring |
| presentation | Schermate e interazioni | application, domain, ui |
| app | Configurazione e avvio | Dipendenze necessarie all'avvio |
| ui | Tema e componenti condivisi | Flutter; nessun repository |

ExamplePage osserva exampleControllerProvider. Il controller usa ExampleRepository; il provider collega InMemoryExampleRepository. Il contratto non importa Riverpod. Separare wiring e controller in file distinti quando crescono; per questo esempio un file basta. I widget non costruiscono adattatori e non effettuano I/O.

Reload ignora comandi duplicati durante il caricamento. Una generazione invalidata non riceve risultati obsoleti. Nessun use case che inoltra semplicemente loadItems(): aggiungerlo quando contiene regole reali. Nessun core/errors vuoto: introdurre errori tipizzati quando esistono fallimenti con azioni distinte. I messaggi di errore sconosciuto sono già localizzati e non mostrano eccezioni.

Come in PackLog, i modelli di dati e gli stati strutturati sono immutabili e usano Freezed. I modelli serializzati espongono fromJson/toJson generati. Dichiarare tutti i provider applicativi con @riverpod o @Riverpod, usando keepAlive per i repository e per gli stati che devono sopravvivere alle schermate. Rigenerare e versionare i file dopo modifiche a modelli o provider. Nei test sostituire i repository tramite override.

GoRouter vive in lib/app/routing. L’app usa MaterialApp.router e i delegate Easy Localization. Le impostazioni salvano la modalità del tema con un provider asincrono generato. I cataloghi JSON sono la fonte dei testi e il generatore produce loader e chiavi tipizzate.

Da PackLog: feature-first, token UI, Riverpod e repository. Adattamenti: bootstrap essenziale, contratti senza wiring, componenti senza dipendenze dal prodotto. PackLog non è stato modificato.

## Riverpod 3 e salvataggi asincroni

L'esempio mantiene il recupero degli errori su azione dell'utente con una policy di retry esplicita sul controller. I test verificano il tipo originale dell'errore esposto dalla future del controller. La policy di retry è testata anche con Exception, per cui Riverpod 3 attiverebbe il retry automatico predefinito.

Il tema usa ThemePreference, uno stato Freezed con modalità e indicatore isSaving. Durante la scrittura resta disponibile la modalità precedente e i comandi concorrenti vengono ignorati. Dopo un errore viene ripristinato lo stato precedente e la UI mostra il messaggio localizzato. I risultati asincroni vengono applicati solo alla generazione ancora attiva del provider.
