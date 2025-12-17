import 'package:flutter/material.dart';
import 'screens/register_form_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Fit Life',
      theme: ThemeData(primarySwatch: Colors.red, useMaterial3: true),
      home: const RegisterFormScreen(),
    );
  }
}
