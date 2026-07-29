import 'dart:convert';

import 'package:api/livro.dart';
import 'package:http/http.dart' as http;

Future<List<dynamic>> BuscarLivros() async {
  final url = Uri.parse('https://stephen-king-api.onrender.com/api/books');

  final resposta = await http.get(url);
  if(resposta.statusCode == 200){
    Map<String, dynamic> corpoDaResposta = jsonDecode(resposta.body);
   
   return corpoDaResposta['data'];
  }

  else{
    throw Exception('Erro no servidor: Codigo ${resposta.statusCode}');
  }
}

 Future<void> main() async{

  List<dynamic> catalogo = [];
  try{
    List<dynamic> listaDaInternet= await BuscarLivros();

    for(var livroAPI in listaDaInternet){
      String titulo = livroAPI['Title'];
      int paginas = livroAPI['Pages'];

      List<dynamic> listaViloesAPI = livroAPI['villains'];
      List<String> nomesViloes = [];

      for (var vilao in listaViloesAPI){
        String nomeVilao = vilao['name'];
        nomesViloes.add(nomeVilao);
      }

      Livro novoLivro = Livro(titulo, paginas, nomesViloes);
      catalogo.add(novoLivro);

    }
 print('\n=== CATÁLOGO DE LIVROS ===\n');

    for (var livro in catalogo) {
      livro.exibirDetalhes();
    }

  } catch (e) {
    print('Erro: $e');
  }
 }
