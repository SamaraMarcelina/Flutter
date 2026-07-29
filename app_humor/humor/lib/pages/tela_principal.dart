import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';


import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

class TelaHumor extends StatefulWidget {
  const TelaHumor({super.key});

  @override
  State<TelaHumor> createState() => _TelaHumorState();
}

class _TelaHumorState extends State<TelaHumor> {
  Color corHumor = Colors.grey.shade400;
  double tamanho = 180;
  double borda = 20;

  IconData iconeHumor = Icons.sentiment_neutral;

  String textoHumor = 'Escolha um humor';
  String mensagemExtra = '';

  bool mostrarMensagem = false;

  void alterarHumor(String humor) {
    setState(() {
      mostrarMensagem = false;

      switch (humor) {
        case 'Feliz':
          corHumor = const Color(0xFFFFC857);
          tamanho = 210;
          borda = 45;
          iconeHumor = Icons.sentiment_very_satisfied;
          textoHumor = 'Hoje estou feliz!';
          mensagemExtra = 'Continue espalhando essa alegria!';
          break;

        case 'Calmo':
          corHumor = const Color(0xFF7EC8E3);
          tamanho = 195;
          borda = 80;
          iconeHumor = Icons.self_improvement;
          textoHumor = 'Momento de tranquilidade.';
          mensagemExtra = 'Respire fundo e aproveite esse momento.';
          break;

        case 'Animado':
          corHumor = const Color(0xFFFF8A65);
          tamanho = 220;
          borda = 20;
          iconeHumor = Icons.bolt;
          textoHumor = 'Energia total!';
          mensagemExtra = 'Hoje é um ótimo dia para realizar seus planos!';
          break;
      }
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          mostrarMensagem = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Mood App"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Como você está hoje?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 94, 83, 83),
                ),
              ),

              const SizedBox(height: 35),

              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: tamanho,
                height: tamanho,
                decoration: BoxDecoration(
                  color: corHumor,
                  borderRadius: BorderRadius.circular(borda),
                  boxShadow: [
                    BoxShadow(
                      color: corHumor.withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  iconeHumor,
                  color: Colors.white,
                  size: 95,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                textoHumor,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF444444),
                ),
              ),

              const SizedBox(height: 10),

              AnimatedOpacity(
                opacity: mostrarMensagem ? 1 : 0,
                duration: const Duration(milliseconds: 500),
                child: Text(
                  mensagemExtra,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4B400),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => alterarHumor("Feliz"),
                    child: const Text("😊 Feliz"),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 77, 151, 248),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => alterarHumor("Calmo"),
                    child: const Text("😌 Calmo"),
                  ),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 230, 26, 19),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => alterarHumor("Animado"),
                    child: const Text("⚡ Animado"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}