import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize simple JSON database and ensure default admin
  await AppDatabase.instance.init();

  runApp(const ProviderScope(child: DeportivoApp()));
}
