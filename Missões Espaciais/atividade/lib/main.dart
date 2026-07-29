import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'pages/tela_missao.dart';
void main() {
  runApp(
    DevicePreview(
      builder: (context) => CentralMissoesApp(),
    ),
  );
}

class CentralMissoesApp extends StatelessWidget {
  const CentralMissoesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Central Estelar',
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFFFFC0CB), 
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 252, 252), 
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFFA8072), 
          secondary: Color(0xFFE0F7FA), 
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 240, 135, 135),
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Color(0xFFFA8072)),
          titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFAFAFA), 
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF0F0F0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color.fromARGB(255, 0, 0, 0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFFC0CB), width: 1.5),
          ),
        ),
      ),
      home: const TelaMissao(),
    );
  }
}