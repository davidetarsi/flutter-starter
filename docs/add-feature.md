# Aggiungere o sostituire una feature

1. Definire comportamento e test: successo, vuoto, errore e recupero; sorgenti controllabili per operazioni asincrone.
2. In features/nome/domain aggiungere modelli immutabili e contratto minimo. Niente Ref, Widget o client HTTP.
3. In data implementare il contratto; parsing e persistenza restano nell'adattatore.
4. In application collegare il repository tramite provider annotato. Il controller coordina caricamento e comandi. Considerare duplicati, invalidazione e disposal.
5. In presentation osservare lo stato e gestire loading/data/empty/error. Mai mostrare error.toString() agli utenti.
6. Collegare la home o aggiungere routing se necessario. Aggiornare entrambi gli ARB e rigenerare provider/localizzazione.
7. Eseguire i controlli e verificare testo grande. Non duplicare test di getter o dei meccanismi già coperti dal framework.

L'esempio attuale mostra l'intero flusso; sostituire home e test prima di cancellarlo.

Per ogni feature, usare modelli Freezed e provider Riverpod annotati. Usare i componenti e i token di lib/ui per le interazioni comuni. Eseguire build_runner e aggiornare i file generati prima di eseguire analisi e test.
