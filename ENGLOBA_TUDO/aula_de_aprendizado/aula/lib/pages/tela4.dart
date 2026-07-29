import 'package:flutter/material.dart';


// StatefulWidget -> usado quando algo vai mudar na tela
class TelaAnimatedContainer extends StatefulWidget {
  const TelaAnimatedContainer({super.key});

  @override
  State<TelaAnimatedContainer> createState() {
    return _TelaAnimatedContainerState();
  }
}

// Classe de estado (onde ficam as variáveis que mudam)
class _TelaAnimatedContainerState extends State<TelaAnimatedContainer> {

  bool expandido = false; // variável booleana (true/false)

  @override
  Widget build(BuildContext context) {
    return Scaffold( // estrutura base da tela
      appBar: AppBar(
        title: const Text('AnimatedContainer'), 
      ),

      body: SafeArea( // evita áreas como notch do celular
      child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20), // espaçamento geral
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // centraliza na vertical
              children: [
                const Text(
                  'Animação',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Clique no card para animar tamanho, cor e borda.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                GestureDetector(// DETECTA CLIQUE
                  onTap: () {// se clicar ni limite do ontainer ele muda de statadp
                    setState(() {
                      expandido = !expandido; // alterna entre true e false   
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(seconds: 1),// duração da animação
                    width: expandido ? 300 : 130, // TAMANHO MUDA
                    height: expandido ? 300 : 130,
                    decoration: BoxDecoration(
                      color: expandido ? const Color.fromARGB(255, 212, 33, 102) : const Color.fromARGB(255, 255, 134, 170), // COR MUDA 
                      borderRadius: BorderRadius.circular(// BORDA MUDA (mais arredondada quando expandido)
                        expandido ? 30 : 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}