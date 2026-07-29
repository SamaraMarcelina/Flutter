abstract class ItemColecao {
  String titulo;
  int id;
  String _autor = " ";

  ItemColecao(this.titulo, this.id);

  String get autorget => _autor;

  
  set validarAutor(String valor) {
    if (valor == "" || valor.length < 3) {
      throw Exception("Autor inválido");
    }
    _autor = valor; 
  }
}

class Livro extends ItemColecao {
  int paginas;

  Livro(String titulo, int id, this.paginas) : super(titulo, id);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'autor': _autor,
      'paginas': paginas,
    };
  }
}