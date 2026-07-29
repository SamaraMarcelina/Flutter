import 'package:flutter/material.dart';
import 'package:meu_app/pages/tela_home.dart';
import '../widgets/card_icone.dart'; 


class TeladDesign2 extends StatelessWidget {
  const TeladDesign2({super.key});

  @override
  Widget build(BuildContext context) {
    // Buscando as cores do tema definido lá no MaterialApp
    final cores = Theme.of(context).colorScheme;

    return Scaffold(
      // Barra superior do aplicativo
      appBar: AppBar(
        title: const Text(
          'Samara Marcelina',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 4,
          ),
        ),
        backgroundColor: cores.secondary, 
        centerTitle: true,
      ),
      
      // Corpo principal do aplicativo com rolagem para não cortar a tela
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Título Principal
              const Text(
                'Aurora',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 134, 30, 58),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Foto da Princesa Aurora
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15), 
                  child: Image.network(
                    'https://static.wikia.nocookie.net/disneyprincesas/images/c/c1/1060582_122224079_2.jpg/revision/latest/scale-to-width-down/250?cb=20141005164814&path-prefix=pt-br',
                    height: 238,
                    width: 200,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Caixa com bordas arredondadas contendo o texto da história
              Container(
                padding: const EdgeInsets.all(16.0), // Espaço para o texto não tocar na borda
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 252, 244, 247), // Fundo suave rosa/vinho
                  borderRadius: BorderRadius.circular(16.0), // Bordas arredondadas
                  border: Border.all(
                    color: const Color.fromARGB(255, 134, 30, 58).withOpacity(0.2), // Linha fina da borda
                    width: 1,
                  ),
                ),
                child: const Text(
                  'O nascimento da Princesa Aurora foi um dos momentos mais aguardados de todo o reino. Para celebrar a chegada da herdeira, o Rei Stefan e a Rainha Leah organizaram uma cerimônia grandiosa, repleta de alegria e música. O ponto alto da festa ficou por conta das três fadas madrinhas — Flora, Fauna e Primavera —, que trouxeram presentes mágicos para abençoar a vida da pequena princesa.',
                  style: TextStyle(
                    fontSize: 16, 
                    height: 1.5,
                    color: Color.fromARGB(255, 134, 30, 58),
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
