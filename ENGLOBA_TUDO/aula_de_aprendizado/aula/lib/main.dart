import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import './pages/Tela2.dart';

void main() { // main-> onde o app começa
  runApp(
    DevicePreview(
      builder: (context) => MeuApp(),
      )
  );
}

class MeuApp extends StatelessWidget { // StatelessWidget ele define como estatico
  const MeuApp({super.key}); //id

  @override
  Widget build(BuildContext context) {
    return MaterialApp( //MaterialApp -> configura o app
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData( //theme -> Define o visual principal
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 183, 58, 116)),
        useMaterial3: true,
      ),
      
      home: const Tela2(), //home -> chama a primeira tela
    );
  }
}

