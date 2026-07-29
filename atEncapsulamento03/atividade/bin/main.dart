import 'dart:io';
import 'dart:convert';
import '../lib/atividade.dart';

void salvarCatalago(List<Conteudo> catalago) {
  final arquivo = File('./dados.json');

  List<Map<String, dynamic>> listaParaSalvar =
      catalago.map((dados) => dados.toJson()).toList();

  arquivo.writeAsStringSync(jsonEncode(listaParaSalvar));
}

void main() {
  final arquivo = File('./dados.json');

  List<Conteudo> catalogo = [];
  List<dynamic> dados = [];

  // leitura do arquivo
  if (arquivo.existsSync()) {
    String conteudoJson = arquivo.readAsStringSync();
    dados = jsonDecode(conteudoJson);

    if (dados is List) {
      for (var item in dados) {
        var dadosLidos = Filme(
          item['titulo'],
          item['ID'], 
        );

        dadosLidos.validarClassificacao = item['classificacao'];
        catalogo.add(dadosLidos);
      }
    } 
  }

  // CADASTRO
  while (true) {
    stdout.write('Digite o ID: ');
    int id = int.parse(stdin.readLineSync()!);

    stdout.write('Digite o título: ');
    String titulo = stdin.readLineSync()!;

    stdout.write('Digite a classificação: ');
    String classificacao = stdin.readLineSync()!;

    print('\nFilme cadastrado:');
    print('ID: $id');
    print('Título: $titulo');
    print('Classificação: $classificacao');

    bool existe = false;

    for (var item in catalogo) {
      if (item.id == id) {
        existe = true;
        break;
      }
    }

    if (existe) {
      print("Erro: ID já cadastrado no sistema!");
      continue;
    }

    Filme novoFilme = Filme(titulo, id);
    novoFilme.validarClassificacao = int.parse(classificacao!);

    catalogo.add(novoFilme);

    salvarCatalago(catalogo);

    print("\nFilme cadastrado com sucesso!");
  }

  // EXCLUIR
  while (true) {
    stdout.write('Digite o ID para excluir: ');
    String idExcluir = stdin.readLineSync()!;

    catalogo.removeWhere(
        (item) => item.id == int.parse(idExcluir!));

    salvarCatalago(catalogo);

    print('ID $idExcluir excluído com sucesso!');
  }

  // BUSCAR
  while (true) {
    stdout.write('Nome do Filme: ');
    String nome = stdin.readLineSync()!;

    bool encontrouTitulo = false;

    for (var nomeAtual in catalogo) {
      if (nomeAtual.titulo == nome) {
        encontrouTitulo = true;
        print("Filme encontrado: ${nomeAtual.titulo}");
        break;
      }
    }

    if (!encontrouTitulo) {
      print('Titulo "$nome" não encontrado!');
    }
  }
}