// Author: Dinie (2312409)
// App entry point & Material 3 theme.

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const LaundryWatchApp());
}

class LaundryWatchApp extends StatelessWidget {
  const LaundryWatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laundry Watch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
