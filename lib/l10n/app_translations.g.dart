// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader {
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String, dynamic> _en = {
    "welcomeTitle": "A fresh start",
    "welcomeBody": "A small foundation, ready for your next idea.",
    "loading": "Loading",
    "errorTitle": "Something went wrong",
    "errorBody": "The content could not be loaded. You can try again.",
    "emptyTitle": "No items yet",
    "emptyBody": "Your content will appear here when it is available.",
    "reload": "Reload",
    "retry": "Try again",
    "settings": "Settings",
    "appearance": "Appearance",
    "themeSystem": "System",
    "themeLight": "Light",
    "themeDark": "Dark",
    "language": "Language",
    "italian": "Italian",
    "english": "English",
    "themeSaveError": "Could not save the theme. Try again.",
    "pageNotFound": "Page not found",
    "backHome": "Back to home",
  };
  static const Map<String, dynamic> _it = {
    "welcomeTitle": "Una nuova partenza",
    "welcomeBody": "Una piccola base, pronta per la tua prossima idea.",
    "loading": "Caricamento",
    "errorTitle": "Qualcosa non ha funzionato",
    "errorBody": "Non è stato possibile caricare i contenuti. Puoi riprovare.",
    "emptyTitle": "Ancora nessun elemento",
    "emptyBody": "Quando ci saranno contenuti, li troverai qui.",
    "reload": "Ricarica",
    "retry": "Riprova",
    "settings": "Impostazioni",
    "appearance": "Aspetto",
    "themeSystem": "Sistema",
    "themeLight": "Chiaro",
    "themeDark": "Scuro",
    "language": "Lingua",
    "italian": "Italiano",
    "english": "Inglese",
    "themeSaveError": "Impossibile salvare il tema. Riprova.",
    "pageNotFound": "Pagina non trovata",
    "backHome": "Torna alla home",
  };
  static const Map<String, Map<String, dynamic>> mapLocales = {
    "en": _en,
    "it": _it,
  };
}
