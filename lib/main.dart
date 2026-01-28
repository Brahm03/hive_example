import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:liny_app/constants/theme/app_theme.dart';
import 'package:liny_app/screens/home_screen.dart';
import 'package:liny_app/screens/splash_screen.dart';
import 'package:liny_app/screens/uzum_screen.dart';
import 'package:liny_app/service/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService().init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
      light: AppTheme.light,
      dark: AppTheme.dark,
      initial: AdaptiveThemeMode.system,
      builder: (light, dark) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: light,
        darkTheme: dark,
        title: 'Liny app',
        home: UzumScreen(),
      ),
    );
  }
}
