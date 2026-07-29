import 'package:flutter/material.dart';
import 'package:meu_app/pages/tela_home.dart';
import '../widgets/card_icone.dart'; 

class TeladDesign4 extends StatelessWidget {
  const TeladDesign4 ({super.key});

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
                'Vida na Floresta',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.green, // Cor verde solicitada
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Foto da Floresta/Rosa
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15), 
                  child: Image.network(
                    'https://miro.medium.com/v2/resize:fit:1400/0*8pnPtJS5FvgWpPwc.', // Imagem da cabana/Rosa na floresta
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
                  color: const Color.fromARGB(255, 232, 245, 233), // Fundo suave verde (Colors.green[50])
                  borderRadius: BorderRadius.circular(16.0), // Bordas arredondadas
                  border: Border.all(
                    color: Colors.green.withOpacity(0.2), // Linha fina da borda verde
                    width: 1,
                  ),
                ),
                child: const Text(
                  'Para protegê-la da terrível maldição, Aurora foi levada secretamente pelas fadas para viver isolada no coração da floresta. Ela cresceu escondida em uma cabana de lenhador, adotando o nome de Rosa e sem saber que era uma princesa, cercada pela natureza e pelos animais.',
                  style: TextStyle(
                    fontSize: 16, 
                    height: 1.5,
                    color: Colors.green, // Texto em verde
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