import 'package:flutter/material.dart';
import '../widgets/card_icone.dart'; 
import 'saidaDeTelaPrincesa.dart';
import 'saidaDeTelaMalevola.dart';
import 'saidaDeTelaFloresta.dart';
import 'saidaDeTelaDespertarDoSono.dart';

class TeladDesign extends StatelessWidget {
  const TeladDesign({super.key});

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
                    alignment: Alignment.center, // CORRIGIDO: Letra maiúscula
                  ),
                ),
              ),
              const SizedBox(height: 30),

              CardIcone(
                icone: Icons.auto_awesome,
                titulo: 'Origem da Princesa',
                descricao: 'Conheça o nascimento de Aurora e os dons concedidos pelas três fadas madrinhas.',
                textoBotao: 'Conheça a história da princesa',
                cor: cores.secondary,
                onPressed: () {
                  print('Navegar para a tela de Origem');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeladDesign2(),
                    ),
                  );
                },
              ),

               CardIcone(
                icone: Icons.gavel,
                titulo: 'A Maldição de Malévola',
                descricao: 'Descubra os detalhes do feitiço lançado sobre o fuso da roca de fiar.',
                textoBotao: 'Ver detalhes do feitiço',
                cor: Colors.purple,
                onPressed: () {
                  print('Navegar para a tela da Maldição');
                   Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeladDesign3(),
                    ),
                  );
                },
              ),

              CardIcone(
                icone: Icons.forest,
                titulo: 'Vida na Floresta',
                descricao: 'Saiba como ela cresceu escondida na cabana adotando o nome de Rosa.',
                textoBotao: 'Explorar a cabana oculta',
                cor: Colors.green,
                onPressed: () {
                  print('Navegar para a tela da Floresta');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeladDesign4(),
                    ),
                  );
                },
              ),

              CardIcone(
                icone: Icons.favorite,
                titulo: 'O Despertar do Sono',
                descricao: 'A história por trás do beijo de amor verdadeiro dado pelo Príncipe Filipe.',
                textoBotao: 'Ver o desfecho do conto',
                cor: Colors.redAccent,
                onPressed: () {
                  print('Navegar para a tela do Despertar');
                   print('Navegar para a tela de Origem');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeladDesign5(),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}