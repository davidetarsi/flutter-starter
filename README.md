# Flutter starter

**English** · [Italiano](README.it.md)

A Flutter template for feature-first apps. It includes Riverpod and Freezed with code generation, GoRouter, shared Material 3 components, a persistent System/Light/Dark theme, Italian and English localization with Easy Localization, and an offline example feature you can replace.

## Getting started

Use Flutter **3.38.5 / Dart 3.10.4**, the version used by the project and by CI, with the committed lockfile. Android needs the Android SDK with accepted licenses and Java 17; iOS needs a Mac with Xcode. Check your setup with `flutter doctor -v`.

```sh
git clone https://github.com/davidetarsi/flutter-starter.git
cd flutter-starter
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build
flutter run
```

`flutter run` needs a device or an emulator: `flutter devices` lists them, `flutter run -d <device-id>` picks one. Android is the reference platform; iOS has a scaffold but has not been verified yet.

## Commands

Run them from the repository root.

| Command | What it does |
| --- | --- |
| `bash tool/generate_l10n.sh` | Generates the loader and the keys from the JSON translations |
| `dart run build_runner build` | Regenerates models, serialization and providers |
| `bash tool/check.sh` | Resolves dependencies, regenerates, checks formatting, analyzes and runs the tests |
| `bash tool/check.sh --apk` | Also builds a release APK |
| `flutter run -d <device-id>` | Runs the app on the selected device |

The APK is signed with the scaffold's debug key. Store signing is described in the [release guide](docs/release.md).

## Making it your own

| What to change | Where |
| --- | --- |
| Name and colour | `lib/app/config/app_config.dart` |
| Bootstrap and composition | `lib/app/` |
| Dart contracts and models | `lib/features/example/domain/` |
| Data source | `lib/features/example/data/` |
| Providers and controllers | `lib/features/example/application/` |
| Screen | `lib/features/example/presentation/` |
| Theme and components | `lib/ui/` |
| Texts | `assets/translations/it.json` and `en.json` |
| Routes and settings | `lib/app/routing/` and `lib/app/presentation/` |

To create an app with its own identifiers, follow the [new app guide](docs/new-project.md). A generator script, `tool/create_app.sh`, is planned; until then the steps are manual.

## Integrations and open points

The theme is stored with shared_preferences and the language with Easy Localization. Drift, Supabase, structured logging, Sentry and Tgram Analytics are on the [roadmap](docs/project/roadmap.md); their status is in the [integrations guide](docs/integrations.md).

Still open: the generator script, a second app created from the template, and the iOS build.

## Guides

The guides are in Italian for now: [Architecture](docs/architecture.md) · [New app](docs/new-project.md) · [New feature](docs/add-feature.md) · [Design](docs/design-system.md) · [Integrations](docs/integrations.md) · [Release](docs/release.md) · [Roadmap](docs/project/roadmap.md) · [Status](docs/project/status.md).

## Contributing

Contributions are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md). Everyone taking part follows the [Code of Conduct](CODE_OF_CONDUCT.md); security problems go through the [security policy](SECURITY.md).

## Author and license

Created by [Davide Tarsi](https://github.com/davidetarsi). Released under the [MIT License](LICENSE).

When you reuse or redistribute the template, or substantial parts of it, keep the `Copyright (c) 2026 Davide Tarsi` notice and the license text. The new app guide includes this step.
