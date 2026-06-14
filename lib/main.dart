import 'package:flutter/material.dart';
import 'screens/deals_list_screen.dart';

void main() {
  runApp(const GameDealsApp());
}

class GameDealsApp extends StatelessWidget {
  const GameDealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Deals',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const DealsListScreen(),
    );
  }
}
