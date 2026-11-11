# Build e release

SDK fissato: Flutter 3.38.5, Dart 3.10.4. Per CI Android Java 17.

```sh
flutter pub get
bash tool/generate_l10n.sh
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test
flutter analyze --no-pub
flutter test --no-pub --reporter expanded
flutter build apk --release --no-pub
```

`bash tool/check.sh` esegue tutto tranne APK; `--apk` lo include. Il workflow GitHub usa gli stessi passi. L'APK va in build/app/outputs/flutter-apk/app-release.apk.

Lo scaffold firma la build release con la chiave debug, solo per prove locali. Prima dello store: identificativo definitivo, icone, versione crescente, upload key protetta e non commessa, privacy/dichiarazioni dati e licenze delle integrazioni. Eseguire controlli e installare su Android reale. Solo con firma configurata generare AAB: flutter build appbundle --release. Nessuna pubblicazione automatica.

iOS è solo scaffold: build, firma e test richiedono verifica separata.

## Ambiente ristretto

L'SDK Flutter deve essere scrivibile; PUB_CACHE e GRADLE_USER_HOME possono puntare a cache dedicate. Non alterare installazioni personali per aggirare restrizioni. Test Flutter e Gradle richiedono socket locali. Se il sistema li vieta, eseguire i controlli in un normale terminale o nella CI e registrare il limite. Un bundle Dart compilato non è un APK nativo né una prova su dispositivo.
