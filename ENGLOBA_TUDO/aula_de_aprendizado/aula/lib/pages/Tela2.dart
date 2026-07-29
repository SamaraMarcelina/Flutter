import 'package:flutter/material.dart';
import 'Tela3.dart';


class Tela2 extends StatefulWidget {
  const Tela2({super.key});

  @override
  State<Tela2> createState() => _Tela2State();
}

class _Tela2State extends State<Tela2> {
  String mensagem = 'Clique em uma opção';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Revisao"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.star, // corrigido
                size: 40,
                color: Colors.amberAccent,
              ),

              const SizedBox(height: 30),

              const Text(
                'conteudo',
                style: TextStyle(fontSize: 40),
              ),

              const SizedBox(height: 30),

              const Text(
                'outro texto',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 40),
              ),

              const SizedBox(height: 30),

              Container(
                width: 200,
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'O conteudo',
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                mensagem,
                style: const TextStyle(fontSize: 29),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        mensagem = 'oiiii';
                      });
                    },
                    child: const Text('Mudar texto'),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // BOTÃO CORRIGIDO
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TelaDetalhes(),
                    ),
                  );
                },
                icon: const Icon(Icons.animation),
                label: const Text('Ir para animação'),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            mensagem = 'botao nada nada';
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}