import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const FlutterThaiHotLineApp());
}

class FlutterThaiHotLineApp extends StatelessWidget {
  const FlutterThaiHotLineApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'สายด่วนไทย',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE53935),
          primary: const Color(0xFFE53935),
          secondary: const Color(0xFF43A047),
        ),
        textTheme: GoogleFonts.sarabunTextTheme(),
        useMaterial3: true,
      ),
      home: const SplashScreenUI(),
    );
  }
}
