# Design e accessibilità

AppConfig.seedColor alimenta ColorScheme chiaro/scuro; il tema segue il sistema per default. La scelta Sistema, Chiaro o Scuro si imposta dalla schermata condivisa e si conserva al riavvio. Usare colorScheme e textTheme, non duplicare colori e font nelle schermate. Un seed non certifica il contrasto di ogni personalizzazione.

Usare i token di AppSpacing e i componenti di lib/ui nelle feature. AppButton centralizza i pulsanti con etichetta, AppIconButton quelli a icona e AppMessage i messaggi vuoti o di errore, AppLoading il caricamento e AppSettingsOption le opzioni selezionabili. AppShape raccoglie i raggi e l’altezza minima dei controlli. Estendere il componente condiviso quando emerge una variante generica. Le illustrazioni e i controlli specifici di prodotto restano nella loro feature.

AppMotion.standard restituisce durata zero se il sistema richiede di ridurre il movimento. Usarlo per le transizioni non essenziali.

Prima della release: testo al 200%, display stretto, dark mode, TalkBack/VoiceOver, focus, contrasto e dimensioni dei controlli. I test di layout non sostituiscono la verifica manuale.
