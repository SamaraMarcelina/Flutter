import 'dart:io';

 class Filme {
  String titulo;
  String genero;

  Filme(this.titulo, this.genero);

  @override
  String toString() {
    return "Filme: $titulo | Gênero: $genero";
  }
}

void main() {
  Filme filme1 = Filme("Como Eu Era Antes De Você", "Romance");
  Filme filme2 = Filme("Velozes e Furiosos", "Ação");

  print(filme1);
  print(filme2);
}

