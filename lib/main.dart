import 'package:flutter/material.dart';

export 'home_screen.dart';

import 'home_screen.dart';

void main() => runApp(const MiniStore());

class MiniStore extends StatelessWidget {
  const MiniStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Store',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F0F1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFCE9BC3),
          primary: const Color(0xFFC07DAA),
          secondary: const Color(0xFFE8C6D9),
          surface: const Color(0xFFF9F2F5),
          background: const Color(0xFFF5F0F1),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F0F1),
          foregroundColor: Color(0xFF3D2D32),
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFF8EAF0),
          selectedItemColor: Color(0xFFB75E8C),
          unselectedItemColor: Color(0xFF7D6A73),
          type: BottomNavigationBarType.fixed,
        ),
      ),
      home: const MainScreen(),
    );
  }
}
