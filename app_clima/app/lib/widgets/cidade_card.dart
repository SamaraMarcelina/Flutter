import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  final CidadeClima cidade;

  const CidadeCard({
    super.key,
    required this.cidade,
  });

  Color corCondicao() {
    switch (cidade.condicao) {
      case "Ensolarado":
        return Colors.orange;
      case "Chuvoso":
        return Colors.blue;
      case "Nublado":
        return Colors.grey;
      case "Frio":
        return Colors.cyan;
      case "Quente":
        return Colors.red;
      case "Vento Forte":
        return Colors.green;
      case "Tempestade":
        return Colors.deepPurple;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          // FOTO DA CIDADE
          Expanded(
            flex: 4,
            child: Image.network(
              cidade.imagem,
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(
                      Icons.location_city,
                      size: 70,
                      color: Colors.blue,
                    ),
                  ),
                );
              },
            ),
          ),

          // INFORMAÇÕES
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(12),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    cidade.nome,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [

                      Icon(
                        cidade.icone,
                        color: corCondicao(),
                      ),

                      const SizedBox(width: 8),

                      Text(
                        cidade.condicao,
                        style: TextStyle(
                          color: corCondicao(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    cidade.temperatura,
                    style: const TextStyle(
                      fontSize: 28,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.visibility),

                      label: const Text("Ver detalhes"),

                      onPressed: () {

                        showDialog(
                          context: context,

                          builder: (context) {

                            return AlertDialog(

                              title: Text(cidade.nome),

                              content: Column(
                                mainAxisSize: MainAxisSize.min,

                                children: [

                                  Icon(
                                    cidade.icone,
                                    size: 70,
                                    color: corCondicao(),
                                  ),

                                  const SizedBox(height: 15),

                                  Text(
                                    cidade.temperatura,
                                    style: const TextStyle(
                                      fontSize: 30,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    cidade.condicao,
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),

                                ],
                              ),

                              actions: [

                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },

                                  child: const Text("Fechar"),
                                )

                              ],
                            );
                          },
                        );

                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}