import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'pages/home_page.dart';
import 'pages/onboarding_page.dart';
import 'themes/app_theme.dart';
import 'models/history_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ComparisonHistoryAdapter());
  await Hive.openBox<ComparisonHistory>('history_box');
  var settingsBox = await Hive.openBox('settings_box');
  bool introSeen = settingsBox.get('intro_seen', defaultValue: false);
  runApp(
    ProviderScope(
      child: SimilaraApp(startPage: introSeen ? const HomePage() : const OnboardingPage()),
    ),
  );
}

class SimilaraApp extends StatelessWidget {
  final Widget startPage;

  const SimilaraApp({super.key, required this.startPage});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Similara',
      theme: AppTheme.darkTheme,
      home: startPage,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
          child: child!,
        );
      },
    );
  }
}