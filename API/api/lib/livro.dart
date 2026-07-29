

class Livro {

  String titulo;
  int paginas;
  List<String> viloes;

  Livro(this.titulo, this.paginas, this.viloes);


  void exibirDetalhes() {
    print('Título: $titulo');
    print('Páginas: $paginas');
    print('Vilões: ${viloes.join(", ")}');
    print('----------------------');
  }

}