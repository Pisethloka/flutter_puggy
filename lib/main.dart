import 'package:flutter/material.dart';
import 'package:notebook/screens/login_screen.dart';
import 'package:notebook/screens/main_shell.dart';
import 'package:notebook/screens/notebook_screen.dart';
import 'package:notebook/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'puggyNote',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginScreen(),

    );
  }
}
