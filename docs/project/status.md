# Stato del Flutter starter

Aggiornato il 5 dicembre 2026.

Repository pubblico [davidetarsi/flutter-starter](https://github.com/davidetarsi/flutter-starter). Branch predefinito verificato `feat/phase-1`.

## Funzionalità presenti

Ricognizione eseguita sui sorgenti, sul pubspec e sugli script del repository.

- Struttura feature-first con contratti Dart, adattatore offline, controller e provider Riverpod generati.
- Modelli Freezed e serializzazione JSON generata.
- Navigazione GoRouter con schermate esempio e impostazioni.
- Tema Sistema/Chiaro/Scuro persistente con shared_preferences.
- Localizzazione italiano/inglese con Easy Localization, loader e chiavi generati, scelta lingua persistente.
- Token e componenti UI condivisi, test dell'esempio e dell'app.
- Scaffold Android/iOS, script di controllo e workflow GitHub con SDK Flutter 3.38.5 e Java 17.

## Verifiche e limiti

| Evidenza | Stato |
| --- | --- |
| Template iniziale | Il registro della fase 1 riportava analisi pulita, 8 test superati e bundle compilato |
| Estensione della base condivisa | Il lavoro del 12 novembre ha introdotto routing, impostazioni, tema persistente ed Easy Localization. La roadmap precedente riportava analisi, test e APK debug ARM64 riusciti |
| Documentazione del 5 dicembre | Licenza MIT con copyright di Davide Tarsi, README e guide allineati, comandi attuali e generatore pianificato documentati. Link e coerenza dei file controllati |
| Analisi, test e build del codice attuale | Da rieseguire nella fase 2. Gli esiti storici descrivono le verifiche di allora |
| Pipeline GitHub pubblicata | Workflow presente, esito del run remoto da verificare nella fase 5 |
| iOS | Scaffold presente, build e collaudo aperti |
| Seconda app neutra | Creazione e verifica aperte |

Le prove audio e i conteggi di test di Frequenza appartengono all'app pilota. La cronologia precedente di questo file conserva quei riferimenti. Questo registro segue le verifiche del template.

## Prossimo passo

Fase 1 della [roadmap](roadmap.md) documentata con licenza MIT approvata dall'autore e istruzioni di attribuzione. Il piano del 10 novembre è storico e descrive la prima implementazione.

Proseguire con la fase 2. Controllare compatibilità di SDK e dipendenze, il warning analyzer/Dart segnalato in precedenza e la migrazione coordinata dei generatori. Registrare versioni risolte ed esiti prima di sviluppare lo script di creazione.

`tool/create_app.sh`, la procedura guidata e i flag sono pianificati in [new-project.md](../new-project.md). Per creare un'app adesso usare la procedura manuale della stessa guida.

Drift, Supabase, logger strutturato, Sentry e Tgram Analytics sono pianificati. La persistenza delle preferenze della base è già presente. I dettagli dei moduli sono in [integrations.md](../integrations.md).
