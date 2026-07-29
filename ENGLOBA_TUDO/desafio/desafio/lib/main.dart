import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import './pages/tela2.dart';

void main() { // main-> onde o app começa
  runApp(
    DevicePreview(
      builder: (context) => MeuApp(),
      )
  );
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Adicione esta linha obrigatória que faltou:
      builder: DevicePreview.appBuilder, 
      locale: DevicePreview.locale(context),
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        useMaterial3: true, 
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 179, 94, 228),
          secondary: const Color.fromARGB(255, 66, 26, 82), 
        ),
      ),
      home: Tela2(),
    );
  }
}
