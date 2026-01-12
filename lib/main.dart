import 'package:flutter/material.dart';
import 'package:flutter_hospital_management/features/common/pages/splash_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hospital Management',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A90E2),
          primary: const Color(0xFF4A90E2),
        ),

        /// 🔵 APP BAR
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4A90E2),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        /// 🔵 TEXTFIELDS
        inputDecorationTheme: InputDecorationTheme(
          prefixIconColor: const Color(0xFF4A90E2),
          labelStyle: const TextStyle(
            color: Color(0xFF4A90E2),
            fontWeight: FontWeight.w600,
          ),
          filled: true,
          fillColor: Color(0xFFE3F2FD),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),

        /// 🔵 BUTTONS
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4A90E2),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        /// 🔵 ICONS
        iconTheme: const IconThemeData(
          color: Color(0xFF4A90E2),
        ),
      ),

      home: const SplashPage(),
    );
  }
}
