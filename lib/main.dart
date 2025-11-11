import 'package:flutter/material.dart';
import 'package:developerhubwaak1/presentation/pages/login_page.dart';
import 'package:developerhubwaak1/theme.dart' as app_theme;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData lightTheme = app_theme.AppTheme.light;
    final ThemeData darkTheme = app_theme.AppTheme.dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const LoginPage(),
    );
  }
}
