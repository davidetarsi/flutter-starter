# Flutter starter

Base minima: Flutter, Riverpod e Freezed con code generation, componenti Material 3 condivisi, GoRouter, tema persistente Sistema/Chiaro/Scuro, italiano/inglese via Easy Localization e una feature offline sostituibile. Nessun account o servizio esterno. Android come prima piattaforma; scaffold iOS incluso ma non verificato.

## Avvio

SDK: **Flutter 3.38.5 / Dart 3.10.4**; lockfile versionato.

```sh
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Controlli: `bash tool/check.sh`; aggiungere `--apk` per compilare anche Android release. La firma è quella debug dello scaffold: non è una release pronta per lo store.

| Cosa cambiare | Percorso |
| --- | --- |
| Nome e colore | lib/app/config/app_config.dart |
| Bootstrap e composizione | lib/app/ |
| Contratti e modelli Dart | lib/features/example/domain/ |
| Sorgente dei dati | lib/features/example/data/ |
| Provider e controller | lib/features/example/application/ |
| Schermata | lib/features/example/presentation/ |
| Tema e componenti | lib/ui/ |
| Testi | assets/translations/it.json e en.json |
| Route e impostazioni | lib/app/routing e lib/app/presentation |

## Guide

[Architettura](docs/architecture.md) · [Nuova app](docs/new-project.md) · [Nuova feature](docs/add-feature.md) · [Design](docs/design-system.md) · [Integrazioni](docs/integrations.md) · [Release](docs/release.md) · [Stato verifiche](docs/project/status.md).

## Limiti iniziali

Usa Riverpod **2.6**, disponibile nella cache locale. L'ambiente blocca il download da pub.dev: non sono le ultime versioni. Migrare a Riverpod 3 aggiornando insieme runtime, annotations e generator, poi rieseguire i controlli. Il generatore segnala inoltre analyzer per Dart 3.9 con SDK 3.10: generazione riuscita, warning da risolvere con dipendenze aggiornate.

La presenza di test e CI non dimostra che siano passati: consultare lo stato verifiche. Nessuna misura di prestazioni, dimensione APK o prova su dispositivo è implicita in questa consegna.
