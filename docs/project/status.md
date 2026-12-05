# Stato del progetto — 10 novembre 2026

Fase attiva: 2, Prova tecnica di Frequenza completata.
Spec: roadmap.md.

- Fase 1 (Template Flutter): completata e committata (`feat/phase-1` in `flutter_starter`).
- Fase 2 (Prova tecnica di Frequenza): completata in `frequenza/`.
  - Progetto generato indipendentemente dal template con package `dev.davidetarsi.frequenza`.
  - Feature `radio` implementata con separazione domain/data/application/presentation.
  - RadioBrowserRepository con fallback mirror multipli (`de1`, `nl1`, `at1`), User-Agent personalizzato e filtro tassativo stream HTTPS.
  - JustAudioService con supporto background (`just_audio_background` e `audio_session` per gestione cuffie e interruzioni).
  - RadioController con invalidazione generazionale contro race-condition su sintonizzazioni rapide concorrenti.
  - RadioProofPage per test live con selettore Paesi e registro eventi.
- Verifiche superate Fase 2:
  - Formattazione: 25 file verificati (`dart format`), 0 modifiche residue.
  - Analisi statica: 0 segnalazioni (`flutter analyze --no-pub`).
  - Test suite: 13/13 test superati (`flutter test --no-pub`).
  - Prova live stazioni reali: 30 stazioni testate su 6 Paesi (IT, FR, JP, BR, IS, DE). Stream non-HTTPS rifiutati, stream HTTPS MP3/AAC/HLS agganciati e validati con lettura byte.
  - Report dettagliato salvato in `frequenza/docs/streaming-proof.md`.
- Prossimo passo: Fase 3 — Esperienza e UI statica (Mockup e direzione visiva, schermata radio con display e comandi accessibili, preferiti e stati inattiva/ricerca/buffering/ascolto/pausa/errore).

## Aggiornamento verificato della ripresa

La prova radio esiste, ma la fase 2 **non è certificata conclusa**: mancano verifiche sul player Android e sul background. Le dichiarazioni di test/live nelle sezioni precedenti sono storiche e non sono state riconfermate in questa sessione.

Punto di ripresa attuale: `../../frequenza/docs/status.md`; piano della correzione: `../../frequenza/docs/phase-2-follow-up.md`. Applicate correzioni a messaggi di errore, avvio live e chiusura delle subscription. Regressione Dart superata (2 controlli), analisi senza segnalazioni e bundle compilato. Runner Flutter bloccato dai socket locali: nessun nuovo conteggio di test superati.

Prossima azione: completare test e prova su Android da ambiente abilitato, poi scegliere il mockup per la fase 3. Non rigenerare il template o l'app.

## UI radio da viaggio integrata

Fase 3: mockup approvato, home con manopola e preferiti persistenti integrata in Frequenza. Suite completa 18/18 passata, analyzer e bundle riusciti. APK bloccato dal daemon Gradle nella sandbox. Animazioni avanzate rinviate su richiesta. Punto di ripresa: ../../frequenza/docs/status.md, sezione più recente.

## Rifinitura del design

Radio e preferiti di Frequenza rifiniti e caricati via hot reload sull'emulatore. 19 test superati; stato tecnico e deviazioni residue dal template in ../../frequenza/docs/status.md. Nessuna modifica visiva al template generico. Ricerca audio sospesa su richiesta.
