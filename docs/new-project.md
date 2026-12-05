# Creare una nuova app

## Procedura disponibile

Usare Flutter 3.38.5 / Dart 3.10.4, la configurazione corrente del template. Preparare una nuova directory di destinazione e un identificativo organizzazione proprio. I comandi seguenti assumono che il terminale sia aperto nella radice del template.

1. Generare la nuova app con `flutter create --empty --platforms=android,ios --org it.example --project-name my_app ../my_app`. Per un solo target scegliere `--platforms=android` oppure `--platforms=ios`.
2. Copiare nella destinazione `lib/`, `test/`, `assets/translations/`, `analysis_options.yaml`, `pubspec.yaml`, `pubspec.lock` e `tool/`, preservando le directory. Copiare anche `LICENSE`, conservando `Copyright (c) 2026 Davide Tarsi` e il testo MIT per il codice derivato dal template. Le guide tecniche applicabili possono accompagnare la nuova app.
3. Nel pubspec cambiare `name: flutter_starter` in `name: my_app`. Nei file Dart sorgente di `lib/` e `test/` sostituire `package:flutter_starter/` con `package:my_app/`. Rigenerare i file generati con i comandi del passo 6.
4. Impostare `AppConfig` e le etichette native in `android/app/src/main/AndroidManifest.xml` e `CFBundleDisplayName` in `ios/Runner/Info.plist`, per le piattaforme selezionate. Le icone dello scaffold richiedono personalizzazione.
5. Controllare gli identificativi creati da Flutter. Su Android verificare `namespace`, `applicationId` e package/percorso di MainActivity. Su iOS verificare `PRODUCT_BUNDLE_IDENTIFIER`.
6. Dalla radice della nuova app eseguire i comandi seguenti.

```sh
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build --delete-conflicting-outputs
bash tool/check.sh --apk
flutter run
```

Per una destinazione solo iOS usare `bash tool/check.sh` ed eseguire separatamente la verifica iOS della [guida release](release.md).

7. Inizializzare il repository della nuova app. Conservare file sorgente e licenza, configurare la firma per il proprio prodotto. Lasciare nel checkout originale `.git`, `.dart_tool`, `build`, `android/local.properties`, credenziali e chiavi. Il registro del template in `docs/project/` resta nel repository di origine.

Per sostituire la feature `example` aggiornare la route home in `lib/app/routing/app_router.dart` e i test che la usano. La prova completa della seconda app è prevista nella fase 4 della [roadmap](project/roadmap.md).

## Generatore pianificato

`tool/create_app.sh` deve ancora essere implementato. Il comando seguente descrive l'interfaccia proposta per la fase 3.

```sh
bash tool/create_app.sh \
  --name mia_app \
  --org it.example \
  --display-name "La mia app" \
  --output ../mia_app \
  --platforms android,ios \
  --check
```

Senza argomenti, il comando avvierà una procedura guidata. I flag completi permetteranno l'uso da terminale e nelle automazioni. Una chiamata non interattiva incompleta dovrà indicare i parametri mancanti.

| Flag proposto | Funzione e default proposto |
| --- | --- |
| `--name` | Nome Dart della nuova app, richiesto |
| `--org` | Identificativo organizzazione, richiesto |
| `--display-name` | Nome visibile, default uguale al nome Dart |
| `--output` | Directory di destinazione, richiesta |
| `--platforms` | Piattaforme native, default `android,ios` |
| `--help` | Opzioni ed esempi disponibili |
| `--dry-run` | Mostra operazioni e configurazione previste prima di creare file |
| `--with-example` | Include la feature dimostrativa, default disattivato con home minima |
| `--git` | Inizializza il repository della nuova app, default disattivato |
| `--check` | Esegue analisi e test dopo generazione e risoluzione delle dipendenze, default disattivato |

L'implementazione dovrà controllare prerequisiti e validità degli argomenti, proteggere le destinazioni esistenti e rendere chiari gli errori parziali e il modo di riprovare. Dovrà generare gli identificativi nativi, copiare il codice selezionato, aggiornare import e configurazione, conservare l'attribuzione MIT e rigenerare traduzioni e provider. L'app generata si avvierà con `flutter run` e userà gli stessi comandi di controllo della base.

## Estensioni successive

Le opzioni proposte `--database drift`, `--backend supabase` e `--crash-reporting sentry` saranno introdotte insieme ai relativi moduli della fase 6. Per ciascuna serviranno dipendenze, collegamenti al bootstrap, configurazione di esempio e verifiche. La selezione analytics sarà definita nella fase dedicata all'osservabilità.
