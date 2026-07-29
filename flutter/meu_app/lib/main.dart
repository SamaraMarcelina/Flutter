import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import './pages/tela_home.dart';

void main() {
  // O DevicePreview ajuda a testar o layout em diferentes tamanhos de tela
  runApp(DevicePreview(
    enabled: true,
    builder: (context) => MeuApp(),
  ),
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
          seedColor: const Color.fromARGB(255, 231, 85, 146),
          secondary: const Color.fromARGB(255, 240, 81, 121), 
        ),
      ),
      home: TeladDesign(),
    );
  }
}

// class TeladDesign extends StatefulWidget {
//   @override
//   State<TeladDesign> createState() => _TeladDesignState();
// }

// class _TeladDesignState extends State<TeladDesign> {
//   String mensagemCard = 'Clique no botão acima para saber mais!';

//   void verificarResposta(String nomeBotao) {
//     setState(() {
//       if (nomeBotao == 'Aurora') {
//         mensagemCard = 'Resposta Correta! Esse filme marcou uma geração por sua história e seus personagens.';
//       } else {
//         mensagemCard = 'Esse não é o nome correto da princesa! Tente clicar em outra opção.';
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Buscando as cores do tema definido lá no MaterialApp (Boa prática!)
//     final cores = Theme.of(context).colorScheme;

//     return Scaffold(
//       // Scaffold fornece a estrutura básica (Barra superior, corpo, etc)
//       appBar: AppBar(
//         title: const Text(
//           'Samara Marcelina',
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Color.fromARGB(255, 219, 206, 208),
//             letterSpacing: 10,
//           ),
//         ),
//         backgroundColor: cores.secondary, // Usando a cor secundária do tema
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // Usando componentes customizados para manter o código limpo
//           const TextosPergunta('Quem é essa princesa?'),

//           // Image.network carrega imagens da internet
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Image.network(
//               'https://static.wikia.nocookie.net/disneyprincesas/images/c/c1/1060582_122224079_2.jpg/revision/latest/scale-to-width-down/250?cb=20141005164814&path-prefix=pt-br',
//               height: 190,
//               width: 150,
//               fit:
//                   BoxFit.cover, // Faz a imagem preencher o espaço sem distorcer
//             ),
//           ),

//           // Chamando o widget de botão várias vezes com textos diferentes
//           BotaoResposta('Aurora', onPressed: () => verificarResposta('Aurora')),
//           BotaoResposta('Matheus Miranda', onPressed: () => verificarResposta('Matheus Miranda')),
//           BotaoResposta('Marcos Monitor', onPressed: () => verificarResposta('Marcos Monitor')),

//           TextosPerguntaAbaixo(mensagemCard),
//           const SizedBox(height: 50), // Espaçamento vazio no final
//         ],
//       ),
//     );
//   }
// }

// // --- COMPONENTES SEPARADOS (CUSTOM WIDGETS) ---

// class BotaoResposta extends StatelessWidget {
//   final String texto;
//   final VoidCallback onPressed; 

//   // 'super.key' ajuda o Flutter a rastrear o widget na árvore de elementos
//   const BotaoResposta(this.texto,  {required this.onPressed, super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity, // Faz o botão ocupar a largura total disponível
//       margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           elevation: 2,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//         onPressed: () {
//           // Aqui vai a lógica de quando o usuário clica
//           print('Resposta escolhida: $texto');
//           onPressed(); 
//         },
//         child: Text(texto),
//       ),
//     );
//   }
// }

// class TextosPergunta extends StatelessWidget {
//   final String texto;

//   const TextosPergunta(this.texto, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.all(20),
//       child: Text(
//         texto,
//         style: const TextStyle(
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//           color: Color.fromARGB(221, 214, 121, 149),
//         ),
//         textAlign: TextAlign.center,
//       ),
//     );
//   }
// }

// class TextosPerguntaAbaixo extends StatelessWidget {
//   final String texto;

//   const TextosPerguntaAbaixo(this.texto, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 320, 
//       height: 150,
//       margin: const EdgeInsets.all(20),
//       alignment: Alignment.center, 
//       decoration: const BoxDecoration(
//         color: Color.fromARGB(255, 243, 240, 241), 
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Text(
//           texto,
//          style: const TextStyle(
//           fontSize: 13,
//           fontWeight: FontWeight.bold,
//           color: Color.fromARGB(255, 134, 30, 58),
//         ),
//         textAlign: TextAlign.center,
//       ),
//       ),
//     );
//   }
// }
