import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/local/local_storage.dart';
import 'presentation/providers/providers.dart';
import 'presentation/providers/theme_provider.dart';
import 'presentation/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print('--- Oros App Starting ---');

  // Initialize Hive for local storage
  await Hive.initFlutter();

  // Initialize LocalStorage
  final localStorage = LocalStorage();
  await localStorage.init();
  setLocalStorageInstance(localStorage);

  runApp(
    const ProviderScope(
      child: OrosApp(),
    ),
  );
}

class OrosApp extends ConsumerWidget {
  const OrosApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'Oros - CleanKenya',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
