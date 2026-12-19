# Contributing to Flutter starter

Thanks for wanting to help! Bug reports, ideas and pull requests are all
welcome. This page explains how to get the template running and what a good
pull request looks like.

## Before you start

- **Small fixes** (a typo, a clearer instruction, an obvious bug): open a pull
  request directly.
- **Anything bigger** (a new feature, a new integration, a new dependency):
  [open an issue](https://github.com/davidetarsi/flutter-starter/issues/new/choose)
  first, so we can agree on the idea before you spend time on it. The template
  stays small on purpose: something only one app needs belongs in that app.
- Issues labelled
  [`good first issue`](https://github.com/davidetarsi/flutter-starter/labels/good%20first%20issue)
  are a good place to start.

## Running the template

You need Flutter **3.38.5** (the version used in CI) with Android tooling and
Java 17. No account, key or secret is needed.

```bash
git clone https://github.com/davidetarsi/flutter-starter.git
cd flutter-starter
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build
flutter run
```

## Checks

Before opening a pull request, run the same script CI runs:

```bash
bash tool/check.sh
```

It regenerates translations and code, checks formatting, runs
`flutter analyze` and `flutter test`. Generated files (`*.g.dart`,
`*.freezed.dart`, translation keys) are committed: if the script changes them,
commit the changes too, or CI will fail.

## How the code is organised

The code is feature-first: each folder in `lib/features/` holds one feature,
split into layers. The full rules are in
[`docs/architecture.md`](docs/architecture.md) (in Italian); the essentials:

- **domain**: models and contracts, pure Dart. Models and structured states
  are Freezed classes; contracts don't import Riverpod.
- **data**: adapters, parsing and persistence behind the domain contracts.
- **application**: annotated Riverpod providers (`@riverpod`) and controllers.
- **presentation**: screens and interactions. Widgets never build adapters or
  do I/O.
- **lib/app** holds configuration, bootstrap and routing; **lib/ui** the theme
  and shared components, with no dependency on any repository.

Some more rules:

- Use the tokens and components in `lib/ui` before writing new ones.
- Every user-facing text goes in both `assets/translations/it.json` and
  `assets/translations/en.json`.
- No empty abstractions: add a use case or a typed error when it holds a real
  rule, not before.
- Never commit secrets, signing keys or local SDK paths.

## Branches and pull requests

1. Fork the repository and create a branch from **`develop`**, named after the
   change: `fix/short-description`, `feat/short-description`,
   `docs/short-description`.
2. Write commits in the
   [Conventional Commits](https://www.conventionalcommits.org) style:
   `fix(theme): …`, `feat(example): …`. English or Italian are both fine.
3. Open the pull request against **`develop`**, never `main`: `main` only
   receives releases from `develop`.
4. Fill in the pull request template. Add screenshots when the UI changes.
5. CI runs the checks on every pull request. The maintainer reviews it, may
   ask for changes, and merges it when it is ready.

## License

By submitting a contribution you agree that it is released under the
[MIT License](LICENSE), the same license as the project.

## Code of conduct

Everyone taking part in this project follows the
[Code of Conduct](CODE_OF_CONDUCT.md).
