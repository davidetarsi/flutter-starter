# Creare una nuova app

Template e app devono vivere in repository distinti. Procedura:

1. Con lo stesso SDK generare una directory nuova: `flutter create --empty --platforms=android,ios --org dev.davidetarsi --project-name my_app /percorso/my_app`.
2. Copiare dal template lib/, test/, assets/translations/, analysis_options.yaml, pubspec.yaml, pubspec.lock e tool/, preservando le directory. Copiare le guide utili, non il registro del progetto precedente.
3. Cambiare `name: flutter_starter` in `name: my_app` nel pubspec. Nei soli file Dart di lib/test sostituire `package:flutter_starter/` con `package:my_app/`. Rigenerare i file generati invece di modificarli a mano.
4. Impostare AppConfig e le etichette native: android/app/src/main/AndroidManifest.xml e CFBundleDisplayName in ios/Runner/Info.plist. Le icone Flutter sono placeholder.
5. La generazione al passo 1 crea gli identificativi corretti. Controllare namespace/applicationId, package/percorso MainActivity e PRODUCT_BUNDLE_IDENTIFIER iOS: nome visibile e identificativo sono cose diverse.
6. Eseguire pub get, `bash tool/generate_l10n.sh`, build_runner, `bash tool/check.sh --apk`, quindi flutter run su dispositivo.
7. Inizializzare un nuovo repository. Non copiare .git, .dart_tool, build, android/local.properties, chiavi o configurazioni personali. La configurazione di firma è specifica di ogni app.

Per rimuovere example cambiare prima la route home in lib/app/routing/app_router.dart e sostituire i suoi test. La prova completa di una seconda app appartiene alla validazione successiva del riuso.
