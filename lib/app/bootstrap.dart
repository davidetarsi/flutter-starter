import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'config/app_config.dart';

void bootstrap({AppConfig config = const AppConfig()}) {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: StarterApp(config: config)));
}
