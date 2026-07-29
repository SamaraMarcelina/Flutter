import 'dart:io';
import 'dart:convert';
import 'package:atividade/atividade.dart'; 

void main() {
  final arquivo = File('biblioteca.json');
  List<ItemColecao> biblioteca = [];

  // 1.LEITURA INICIAL
  if (arquivo.existsSync()) {
    List dados = jsonDecode(arquivo.readAsStringSync());
    biblioteca = dados.map((json) => 
      Livro(json['titulo'], json['id'], json['paginas'])..validarAutor = json['autor']
    ).toList();
  }

  while (true) {
    print('\n1-Cadastrar | 2-Pesquisar | 3-Sair');
    var opcao = stdin.readLineSync();

    if (opcao == '1') {
      // 2.CADASTRO
      print('ID:');
      int id = int.parse(stdin.readLineSync()!);
      
      if (biblioteca.any((i) => i.id == id)) {
        print('ID já existe!');
        continue;
      }

      print('Título:');
      String tit = stdin.readLineSync()!;
      print('Autor:');
      String aut = stdin.readLineSync()!;
      print('Páginas:');
      int pag = int.parse(stdin.readLineSync()!);

      var livro = Livro(tit, id, pag)..validarAutor = aut;
      if (pag > 500) print("Este é um livro denso!");

      biblioteca.add(livro);

      // 3.SALVAMENTO
      arquivo.writeAsStringSync(jsonEncode(biblioteca.map((l) => (l as Livro).toJson()).toList()));
      print('Salvo!');

    } else if (opcao == '2') {
      // 4.PESQUISA
      print('Nome do autor:');
      var busca = stdin.readLineSync()!.toLowerCase();
      var encontrados = biblioteca.where((l) => l.autorget.toLowerCase().contains(busca));
      
      for (var l in encontrados) {
        print('${l.id}: ${l.titulo}');
      }
    } else {
      break;
    }
  }
}

