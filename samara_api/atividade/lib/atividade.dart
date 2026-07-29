
class Taro{
  String nome;
  String categoria;
  String tipo;

  Taro(this.nome, this.categoria, this.tipo);

   void exibirDetalhes() {
    print('Nome: $nome');
    print('Tipo: $tipo');
    print('Categoria: $categoria');
    print('--------------------------------------------------');
  }

   Map<String, dynamic> toJson(){
   return{
    'name': nome,
    'type': tipo,
    'value': categoria
  };
 }
}

