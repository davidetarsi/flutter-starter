# Architettura

Organizzazione per funzionalità, non per layer globali. Creare soltanto cartelle e astrazioni necessarie.

| Layer | Responsabilità | Dipendenze |
| --- | --- | --- |
| domain | Modelli e contratti | Dart, nessun framework o data |
| data | Adattatori, parsing, persistenza | domain e SDK del servizio |
| application | Wiring e controller | domain; data solo nel wiring |
| presentation | Schermate e interazioni | application, domain, ui |
| app | Configurazione e avvio | Dipendenze necessarie all'avvio |
| ui | Tema e componenti condivisi | Flutter; nessun repository |

ExamplePage osserva exampleControllerProvider. Il controller usa ExampleRepository; il provider collega InMemoryExampleRepository. Il contratto non importa Riverpod. Separare wiring e controller in file distinti quando crescono; per questo esempio un file basta. I widget non costruiscono adattatori e non effettuano I/O.

Reload ignora comandi duplicati durante il caricamento. Una generazione invalidata non riceve risultati obsoleti. Nessun use case che inoltra semplicemente loadItems(): aggiungerlo quando contiene regole reali. Nessun core/errors vuoto: introdurre errori tipizzati quando esistono fallimenti con azioni distinte. I messaggi di errore sconosciuto sono già localizzati e non mostrano eccezioni.

Da PackLog: feature-first, token UI, Riverpod e repository. Adattamenti: bootstrap essenziale, contratti senza wiring, componenti senza dipendenze dal prodotto. PackLog non è stato modificato.
