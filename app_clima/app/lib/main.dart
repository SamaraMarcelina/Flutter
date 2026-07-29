import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'pages/tela_clima.dart';
void main() {
  runApp(
    DevicePreview(
      builder: (context) => ClimaAgora(),
    ),
  );
}

class ClimaAgora extends StatelessWidget {
  const ClimaAgora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Clima Agora",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xffF4F6FA),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff2196F3),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff2196F3),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        cardTheme: CardThemeData(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),

      home: const TelaClima(),
    );
  }
}
