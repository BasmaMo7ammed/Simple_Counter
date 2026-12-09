import 'package:flutter/material.dart';

import 'screens/counter_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Counter',
      theme: AppTheme.lightTheme,
      home: const CounterScreen(),
    );
  }
}
