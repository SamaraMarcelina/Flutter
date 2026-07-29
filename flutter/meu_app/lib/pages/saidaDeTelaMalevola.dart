import 'package:flutter/material.dart';
import 'package:meu_app/pages/tela_home.dart';
import '../widgets/card_icone.dart'; 


class TeladDesign3 extends StatelessWidget {
  const TeladDesign3({super.key});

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
                'Malévola',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 74, 20, 140), // Roxo escuro
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Foto da Malévola
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15), 
                  child: Image.network(
                    'https://static.wikia.nocookie.net/disneyprincesas/images/7/73/Maleficent-SB.png/revision/latest?cb=20131211012747&path-prefix=pt-br', // Imagem oficial da Malévola animada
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
                  color: const Color.fromARGB(255, 243, 229, 245), // Fundo suave lilás/roxo
                  borderRadius: BorderRadius.circular(16.0), // Bordas arredondadas
                  border: Border.all(
                    color: const Color.fromARGB(255, 74, 20, 140).withOpacity(0.2), // Linha fina da borda roxa
                    width: 1,
                  ),
                ),
                child: const Text(
                  'Tomada pelo rancor de não ter sido convidada para a celebração do nascimento da princesa, a fada das trevas Malévola surgiu no palácio sob chamas verdes. Com sua imponente imponência e sede de vingança, ela lançou uma terrível maldição sobre o reino: antes do pôr do sol do seu décimo sexto aniversário, Aurora espetaria o dedo no fuso de uma roca de fiar e morreria.',
                  style: TextStyle(
                    fontSize: 16, 
                    height: 1.5,
                    color: Color.fromARGB(255, 74, 20, 140), // Texto em roxo escuro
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