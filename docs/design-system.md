# Design e accessibilità

AppConfig.seedColor alimenta ColorScheme chiaro/scuro; il tema segue il sistema. Usare colorScheme e textTheme, non duplicare colori e font nelle schermate. Un seed non certifica il contrasto di ogni personalizzazione.

AppSpacing centralizza distanze/larghezza massima; le pagine scorrono e non fissano l'altezza del testo. AppButton riusa FilledButton e disabilita i comandi durante il caricamento. AppMessage riceve testi/callback senza dipendere dalla localizzazione.

AppMotion.standard restituisce durata zero se il sistema richiede di ridurre il movimento. Usarlo per le transizioni non essenziali.

Prima della release: testo al 200%, display stretto, dark mode, TalkBack/VoiceOver, focus, contrasto e dimensioni dei controlli. I test di layout non sostituiscono la verifica manuale.
