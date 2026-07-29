import 'package:atividade/atividade.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


Future<List<dynamic>> buscarCartasApi() async {
  final url = Uri.parse('https://tarotapi.dev/api/v1/cards/courts');
  final resposta = await http.get(url);

  if (resposta.statusCode == 200) {
    var dados = jsonDecode(resposta.body);
    return dados['cards']; // Atenção: Se a sua lista estiver dentro de uma chave, use dados['nome_da_chave']
  } else {
    throw Exception('Erro: ${resposta.statusCode}');
  }
}

Future<void> main() async {

 List<Taro> listaLocal = [];

  try {
    List<dynamic> listaTaro = await buscarCartasApi();

    for (var item in listaTaro) {
      // O operador ?? protege contra dados nulos
      String nome = item['name'] ?? 'Sem informação';
      String value = item['value'] ?? 'Sem informação';
      String tipo = item['type'] ?? 'Sem informação';

      Taro novoItem = Taro(nome, value, tipo);
      listaLocal.add(novoItem);
      novoItem.exibirDetalhes();
    }

    print('Tamanho da lista: ${listaLocal.length}');

  } catch (e) {
    print('Falha ao carregar: $e');
  }
  
}

