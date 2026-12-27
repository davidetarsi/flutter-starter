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
| Analisi, test e build del branch di migrazione | Analisi senza segnalazioni, 11 test superati e APK release compilato con firma debug dello scaffold. Commit sorgente verificato `ff4ff9419291208f16e8733a9765076dfa7a89aa` |
| Pipeline GitHub | Run 2 della base pubblicata riuscito. Il run 7 del branch passa il comando completo di controllo e build, poi fallisce sul confronto con i sorgenti generati ancora da versionare |
| iOS | Scaffold presente, build e collaudo aperti |
| Seconda app neutra | Creazione e verifica aperte |

Le prove audio e i conteggi di test di Frequenza appartengono all'app pilota. La cronologia precedente di questo file conserva quei riferimenti. Questo registro segue le verifiche del template.

## Fase 2 in verifica

Branch di lavoro `chore/dependency-alignment`. SDK mantenuto a Flutter 3.38.5 / Dart 3.10.4. Il resolver ha selezionato Riverpod e generatori 3.0.3, Freezed 3.2.3, build_runner 2.15.1 e analyzer 8.4.0. La generazione riesce e l'analisi non segnala problemi.

La gestione del tema usa uno stato Freezed con modalità e indicatore di salvataggio, preserva il tema durante la scrittura e scarta aggiornamenti successivi al disposal. Due regressioni verificano scritture concorrenti e completamento dopo disposal. Il controller esempio conserva il recupero su azione dell'utente con retry esplicito.

La [CI del branch, run 7](https://github.com/davidetarsi/flutter-starter/actions/runs/47573195528), ha superato generazione, formattazione, analisi, 11 test e compilazione APK release (47,2 MB, firma debug dello scaffold). Il warning analyzer/Dart e l'opzione rimossa di build_runner sono risolti nella generazione verificata. Il 19 dicembre 2026 lockfile e sorgenti generati sono stati rigenerati con `bash tool/check.sh` (analisi pulita, 11 test superati) e versionati: il confronto `git diff --exit-code -- lib` non ha più output da aggiungere.

Il 27 dicembre 2026 è stata trovata la causa della CI rossa sul confronto dei file generati: `easy_localization:generate` scrive le lingue nell'ordine del file system, che cambia tra la CI e la macchina di sviluppo. Ora `tool/sort_l10n.dart` le ordina (soluzione già usata in Frequenza). Anche `pubspec.lock` era stato risolto con un SDK più recente: rigenerato con Flutter 3.38.5 e incluso nel controllo delle differenze. `bash tool/check.sh`: 13 test superati. Tolto il passaggio temporaneo che raccoglieva gli output.

## Prossimo passo

Fase 1 della [roadmap](roadmap.md) documentata con licenza MIT approvata dall'autore e istruzioni di attribuzione. Il piano del 10 novembre è storico e descrive la prima implementazione.

Unire la fase 2 dopo la CI verde sul branch. La fase seguente è il generatore della nuova app.

`tool/create_app.sh`, la procedura guidata e i flag sono pianificati in [new-project.md](../new-project.md). Per creare un'app adesso usare la procedura manuale della stessa guida.

Drift, Supabase, logger strutturato, Sentry e Tgram Analytics sono pianificati. La persistenza delle preferenze della base è già presente. I dettagli dei moduli sono in [integrations.md](../integrations.md).
