import 'package:flutter/material.dart';
import 'package:meu_app/pages/tela_home.dart';
import '../widgets/card_icone.dart'; 


class TeladDesign5 extends StatelessWidget {
  const TeladDesign5({super.key});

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
                'O Despertar do Sono',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent, // Cor vermelha acetinada solicitada
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Foto do Beijo / Despertar
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15), 
                  child: Image.network(
                    'https://static1.purepeople.com.br/articles/2/18/73/2/@/170435-beijo-580x0-3.jpg', // Imagem clássica do Príncipe Filipe e Aurora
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
                  color: const Color.fromARGB(255, 255, 240, 241), // Fundo suave avermelhado
                  borderRadius: BorderRadius.circular(16.0), // Bordas arredondadas
                  border: Border.all(
                    color: Colors.redAccent.withOpacity(0.2), // Linha fina da borda vermelha
                    width: 1,
                  ),
                ),
                child: const Text(
                  'A história por trás do beijo de amor verdadeiro dado pelo Príncipe Filipe mostra que o bem sempre vence. Após enfrentar perigos e derrotar Malévola em forma de dragão, o príncipe chegou ao quarto onde Aurora repousava em um sono profundo. Ao beijá-la amorosamente, o feitiço foi finalmente quebrado, despertando a princesa e todo o reino para um final feliz.',
                  style: TextStyle(
                    fontSize: 16, 
                    height: 1.5,
                    color: Colors.redAccent, // Texto em vermelho acetinado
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
} }