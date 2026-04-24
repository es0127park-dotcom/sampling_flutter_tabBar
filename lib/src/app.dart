import 'package:flutter/material.dart';

import 'screens/sns_tabbar_demo_page.dart';

class TabBarLabApp extends StatelessWidget {
  const TabBarLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TabBar Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        appBarTheme: const AppBarTheme(centerTitle: false),
      ),
      home: const SnsTabBarDemoPage(),
    );
  }
}
