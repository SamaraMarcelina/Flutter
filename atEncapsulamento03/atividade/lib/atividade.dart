import 'dart:io';

abstract class Conteudo {
  String titulo;
  int _classificacao = 0;
  Map<String, dynamic> toJson();
  int id;


  Conteudo(this.titulo, this.id);

  int get classificacaoIndicativa => _classificacao;

 set validarClassificacao(int valor) {
  if (valor < 0 || valor > 18) {
    throw Exception('Classificação inválida!');
  }
  _classificacao = valor;
 }
  void darPlay();


}

class Filme extends Conteudo {
  Filme(String titulo, int id) : super(titulo, id);

  @override
  Map<String, dynamic> toJson(){
    return{'titulo': titulo, 'classificacao': classificacaoIndicativa, 'ID': id};
  }

  @override
  void darPlay() {
    print("Reproduzindo o filme: $titulo");
  }
}
class Serie extends Conteudo {
  int temporadas;

  Serie(String titulo, int id, this.temporadas) : super(titulo, id);

  @override
  Map<String, dynamic> toJson(){
    return{'titulo': titulo, 'classificacao': classificacaoIndicativa, 'temporadas': temporadas, 'ID': id};
  }

  @override
  void darPlay() {
    print("Reproduzindo a série: $titulo, temporadas: $temporadas, ID: $id");
  }
}


