# Roadmap del Flutter starter

Aggiornata il 5 dicembre 2026. Repository pubblico [davidetarsi/flutter-starter](https://github.com/davidetarsi/flutter-starter).

## Obiettivo e base presente

Fornire una base Flutter riutilizzabile, documentata e verificabile per creare nuove app. Le convenzioni derivano dal lavoro su PackLog e dall'adozione in Frequenza. L'organizzazione è feature-first, con contratti Dart, adattatori dati, wiring Riverpod e UI condivisa. I confini sono descritti in [architecture.md](../architecture.md).

La base attuale comprende Riverpod e Freezed generati, GoRouter, Easy Localization IT/EN, tema persistente, token e componenti Material 3 e un esempio offline. Le dipendenze e il lockfile definiscono la configurazione corrente. L'esito delle verifiche vive in [status.md](status.md).

Frequenza è l'app pilota con player e preferiti propri. La gestione dei lavori della radio prosegue nel suo repository. La precedente roadmap congiunta è conservata nella cronologia Git di questo file.

## Ordine di lavoro approvato

Pianificare nel dettaglio solo la fase corrente. Per ciascuna fase implementare, verificare e aggiornare lo stato prima di avanzare.

| Fase | Intervento | Criterio di completamento |
| --- | --- | --- |
| 1. Documentazione e licenza | Allineare README, stato, guide e roadmap al codice. Aggiungere MIT con copyright di Davide Tarsi e istruzioni di attribuzione | Comandi verificati contro gli script, link interni validi, funzionalità presenti e pianificate esplicite |
| 2. Dipendenze e generatori | Verificare SDK e compatibilità di Riverpod, annotations, Freezed, JSON e build_runner. Risolvere il disallineamento analyzer/Dart e valutare Riverpod 3 | Dipendenze risolte in modo riproducibile, generazione riuscita, analisi e test superati, differenze generate controllate |
| 3. Generatore della nuova app | Implementare `tool/create_app.sh`, modalità guidata e flag documentati in new-project.md | Nomi e identificativi coerenti, prerequisiti controllati, destinazioni esistenti protette, errori e retry gestiti, attribuzione MIT copiata |
| 4. Prova di riuso | Creare una seconda app neutra usando il generatore | Analisi, test e build Android riusciti nella nuova app, configurazione e identificativi propri, indipendenza dal checkout originale |
| 5. CI e iOS | Verificare la pipeline pubblicata e lo scaffold iOS | Esito CI registrato con riferimento al run, verifica iOS con toolchain dichiarata, limiti di firma e dispositivo annotati |
| 6. Moduli opzionali | Introdurre le integrazioni una alla volta ed estendere il generatore insieme a ciascun modulo | Ogni modulo selezionabile produce dipendenze, wiring, configurazione di esempio, istruzioni e verifiche pertinenti |

## Fase corrente

Fase 1 completata con documentazione aggiornata e licenza MIT. Fase 2 in verifica sul branch `chore/dependency-alignment`.

SDK mantenuto a Flutter 3.38.5 / Dart 3.10.4. Aggiornare insieme runtime Riverpod, annotazioni e generatori, Freezed, serializzazione JSON e build_runner. Adattare gli accessi ad AsyncValue e i modelli Freezed, preservare il recupero esplicito dell'esempio e la gestione delle scritture del tema. Versionare lockfile e output generati.

Verificare generazione, formattazione, analisi, test del controller e della UI, salvataggi concorrenti e disposal. Compilare l'APK Android e controllare che una nuova generazione lasci invariati i file versionati. Registrare gli esiti in [status.md](status.md).

## Generatore e moduli previsti

La specifica iniziale dei comandi e dei default è in [new-project.md](../new-project.md). Il generatore creerà una nuova directory con progetto nativo, sorgenti del template, configurazione e codice rigenerato. La prova della seconda app userà questo stesso percorso.

I flag per Drift, Supabase e crash reporting saranno aggiunti con l'implementazione e la verifica dei rispettivi moduli. Le opzioni previste sono documentate come proposte.

Stato e verifiche attese delle integrazioni sono in [integrations.md](../integrations.md). Le direzioni concordate comprendono Drift con migrazioni, Supabase per backend e autenticazione, logger locale strutturato, Sentry e Tgram Analytics con eventi tipizzati. Sincronizzazione e provisioning Terraform richiedono una valutazione successiva basata sull'uso concreto.

Ogni integrazione deve seguire i confini architetturali esistenti e una configurazione esplicita. Le guide devono indicare i valori configurabili dal client, le operazioni server e le condizioni per considerare verificato il modulo.
