# Integrazioni opzionali

Aggiungere servizi soltanto quando servono, con configurazione e verifica proprie.

| Integrazione | Collegamento | Verifica essenziale |
| --- | --- | --- |
| HTTP | data della feature | Timeout, parsing, URL consentiti e cancellazione |
| Preferenze | adattatore con contratto minimo | Riavvio e dati corrotti |
| Database | infrastruttura dedicata più adapter feature | Migrazioni e integrità |
| Auth | modulo separato, composizione in app | Autorizzazioni e logout |
| Analytics | adattatore opzionale Tgram Analytics ed eventi tipizzati | Dati raccolti e stato senza consenso |
| Audio | modulo specifico dell'app | Focus, background, stop e risorse |

Niente segreti nel client o nei dart-define: i valori compilati sono recuperabili. Usare un servizio server quando il modello di sicurezza lo richiede. Non disabilitare TLS. Queste sono ricette di integrazione, non moduli già implementati.
