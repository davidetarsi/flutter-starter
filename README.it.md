# Flutter starter

[English](README.md) · **Italiano**

Template Flutter di Davide Tarsi per app organizzate per funzionalità. Include Riverpod e Freezed con code generation, GoRouter, componenti Material 3 condivisi, tema persistente Sistema/Chiaro/Scuro, localizzazione italiano/inglese con Easy Localization e una feature offline sostituibile.

## Avvio

Usare Flutter **3.38.5 / Dart 3.10.4**, versione indicata dal progetto e dalla CI, con il lockfile versionato. Servono Flutter nel PATH e accesso a pub.dev per risolvere le dipendenze. Per Android occorrono Android SDK, licenze SDK accettate e Java 17 come nella CI. Per iOS occorre un Mac con la toolchain Xcode configurata. Verificare l'ambiente con `flutter doctor -v`.

```sh
git clone https://github.com/davidetarsi/flutter-starter.git
cd flutter-starter
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build
flutter run
```

`flutter run` richiede un dispositivo o un emulatore disponibile. Usare `flutter devices` per elencarli e `flutter run -d <device-id>` per sceglierne uno. Il template include scaffold Android e iOS. Android è la piattaforma di riferimento; la verifica iOS è ancora aperta.

## Comandi disponibili

Eseguire i comandi dalla radice del repository.

| Comando | Risultato |
| --- | --- |
| `bash tool/generate_l10n.sh` | Genera loader e chiavi dalle traduzioni JSON |
| `dart run build_runner build` | Rigenera modelli, serializzazione e provider |
| `bash tool/check.sh` | Risolve dipendenze, rigenera, verifica formato, analizza ed esegue i test |
| `bash tool/check.sh --apk` | Aggiunge la compilazione APK release ai controlli |
| `flutter run -d <device-id>` | Avvia l'app sul dispositivo selezionato |

L'APK usa attualmente la firma debug dello scaffold. La configurazione per lo store è descritta nella [guida release](docs/release.md). Gli esiti delle verifiche sono nel [registro del template](docs/project/status.md).

## Personalizzazione e riuso

| Cosa cambiare | Percorso |
| --- | --- |
| Nome e colore | `lib/app/config/app_config.dart` |
| Bootstrap e composizione | `lib/app/` |
| Contratti e modelli Dart | `lib/features/example/domain/` |
| Sorgente dei dati | `lib/features/example/data/` |
| Provider e controller | `lib/features/example/application/` |
| Schermata | `lib/features/example/presentation/` |
| Tema e componenti | `lib/ui/` |
| Testi | `assets/translations/it.json` e `en.json` |
| Route e impostazioni | `lib/app/routing/` e `lib/app/presentation/` |

Per creare un'app con identificativi propri seguire la [procedura di creazione](docs/new-project.md). Il generatore `tool/create_app.sh` e i relativi flag sono pianificati. La guida ne documenta l'interfaccia proposta; la creazione attuale segue la procedura manuale.

## Integrazioni e limiti aperti

La base usa shared_preferences per il tema e Easy Localization per la lingua persistente. Drift, Supabase, logger strutturato, Sentry e Tgram Analytics sono previsti nella [roadmap](docs/project/roadmap.md). Stato e criteri delle integrazioni sono nella [guida dedicata](docs/integrations.md).

Il branch `chore/dependency-alignment` usa Riverpod 3.0.3 e Freezed 3.2.3 con Flutter 3.38.5 / Dart 3.10.4. Generazione, analisi, 11 test e compilazione APK sono riusciti in CI. La migrazione resta aperta fino al salvataggio del nuovo lockfile e dei sorgenti generati e al controllo finale delle differenze. Restano aperte la prova di una seconda app generata, la verifica della CI pubblicata e quella iOS.

## Guide

[Architettura](docs/architecture.md) · [Nuova app](docs/new-project.md) · [Nuova feature](docs/add-feature.md) · [Design](docs/design-system.md) · [Integrazioni](docs/integrations.md) · [Release](docs/release.md) · [Roadmap](docs/project/roadmap.md) · [Stato](docs/project/status.md).

## Contribuire

Contributi benvenuti: vedi [CONTRIBUTING.md](CONTRIBUTING.md) (in inglese). Chi partecipa segue il [codice di condotta](CODE_OF_CONDUCT.md); i problemi di sicurezza si segnalano come indicato nella [policy di sicurezza](SECURITY.md).

## Autore e licenza

Creato da [Davide Tarsi](https://github.com/davidetarsi). Distribuito con [licenza MIT](LICENSE).

Nel riuso e nella distribuzione di copie o porzioni sostanziali del template conservare l'avviso `Copyright (c) 2026 Davide Tarsi` e il testo della licenza. La guida alla nuova app include questo passaggio.
