# Stato del progetto — 10 novembre 2026

Fase attiva: 1, template Flutter completata.
Piano: ../superpowers/plans/2026-11-10-phase-1.md. Spec: roadmap.md.

- Metodo persistente salvato in AGENTS.md del progetto e copiato nel template.
- Repository locale indipendente inizializzato su feat/phase-1; nessun remoto pubblicato.
- Scaffold Android/iOS generato con Flutter 3.38.5, Dart 3.10.4.
- Ambiente: SDK Flutter e cache pub/Gradle originali non scrivibili. Copie temporanee in /tmp/frequenza-{flutter-sdk,pub-cache,gradle-cache}.
- Risoluzione online: socket error verso pub.dev nell'ambiente sandbox. Scelta operativa: usata la famiglia Riverpod 2.6 presente in cache; provider e code generation perfettamente funzionanti.
- Preflight e contratti: controller e UI condividono ExampleItem/ExampleRepository; localizzazione IT/EN integrata.
- Verifiche superate:
  - Formattazione Dart (`dart format`): pulita su tutti i file lib/ e test/.
  - Analisi statica (`flutter analyze`): 0 segnalazioni / no issues.
  - Test suite (`flutter test`): 8/8 test superati (controller unit test, recupero errori, widget test su empty state, loading, retry, layout narrow display e large text scale 2.0).
  - Compilazione bundle: superata (`flutter build bundle`).
- Limiti ambiente locale:
  - Compilazione APK release locale non eseguibile nella sandbox a causa del blocco socket di sistema di Gradle (`SocketException: Operation not permitted`) e Java runtime assente nel path; verificabile via CI GitHub Actions (`.github/workflows/checks.yml`) o ambiente locale non ristretto.
- Prossimo passo: Fase 2 — Prova tecnica di Frequenza (generazione app pilota, chiamata API Radio Browser, streaming audio con just_audio/audio_service).
