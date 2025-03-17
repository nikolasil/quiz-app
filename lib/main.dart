import 'package:flutter/material.dart';
import 'package:multiple_choice_quiz/services/local_storage_service.dart';
import 'screens/home_screen.dart';

late ValueNotifier<ThemeMode> themeNotifier;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool? isDark = await LocalStorageService.getThemePreference();

  themeNotifier = ValueNotifier(
    (isDark != null && isDark) ? ThemeMode.dark : ThemeMode.light,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Multiple Choice Quiz',
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.blue,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
          ),
          themeMode: currentMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
