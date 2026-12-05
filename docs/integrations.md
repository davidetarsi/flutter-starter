# Integrazioni opzionali

## Stato attuale

La base integra preferenze del tema tramite shared_preferences e lingua persistente tramite Easy Localization. La tabella indica le integrazioni da aggiungere nelle fasi successive della [roadmap](project/roadmap.md).

| Integrazione | Stato nel template | Collegamento previsto | Verifica essenziale |
| --- | --- | --- | --- |
| Preferenze dell'app | Implementate per tema e lingua | Provider del tema e wrapper di localizzazione | Ripristino al riavvio, errori di scrittura e valori inattesi |
| HTTP | Ricetta da implementare quando richiesta | Adattatore data della feature | Timeout, parsing, URL consentiti e cancellazione |
| Database Drift | Pianificato | Database e DAO con adattatori delle feature | Migrazioni, lettura/scrittura e integrità |
| Backend e autenticazione Supabase | Pianificati | Contratti, adattatori e composizione in app, SQL e policy RLS versionati | Autorizzazioni, sessione e logout |
| Logger locale strutturato | Pianificato | Servizio condiviso e punti di raccolta espliciti | Campi consentiti e gestione degli errori |
| Crash reporting Sentry | Pianificato | Adattatore opzionale inizializzato dal bootstrap | Attivazione, disattivazione e filtraggio dei dati |
| Analytics Tgram Analytics | Pianificati | Adattatore opzionale ed eventi tipizzati | Configurazione, dati raccolti e consenso quando applicabile |
| Audio | Specifico dell'app pilota Frequenza | Servizio e controller dell'app che lo richiede | Focus, background, stop e risorse |
| Sincronizzazione e Terraform | Da valutare in seguito | Regole di sync e provisioning secondo necessità | Conflitti, retry e confini di accesso |

## Contratto dei moduli futuri

Implementare e verificare un modulo alla volta. Ogni opzione aggiunta al generatore deve preparare dipendenze, wiring, configurazione di esempio, istruzioni e controlli pertinenti. La base generata con le sole funzionalità comuni deve restare avviabile autonomamente.

Gli adattatori implementano contratti delle feature e ricevono configurazione esplicita. Le operazioni server, le migrazioni e le impostazioni del fornitore vanno documentate con il modulo. L'interfaccia proposta del generatore è in [new-project.md](new-project.md).

## Configurazione e dati

Trattare i valori compilati nel client, compresi i dart-define, come recuperabili. Le credenziali privilegiate restano sul server. Per Supabase documentare i confini di accesso e le policy RLS. Gli esempi di log ed eventi usano campi in allowlist ed escludono credenziali, dati personali e URL completi. Mantenere TLS attivo e una configurazione di raccolta dati esplicita.
