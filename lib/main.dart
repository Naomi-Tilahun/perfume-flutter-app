import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'pages/get_started_page.dart';

void main() {
  runApp(const PerfumeApp());
}

class PerfumeApp extends StatelessWidget {
  const PerfumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfume Flutter App',
      theme: AppTheme.lightTheme,
      home: const GetStartedPage(),
    );
  }
}