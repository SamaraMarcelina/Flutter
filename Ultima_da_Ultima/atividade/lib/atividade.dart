abstract class Pet{
  int id
  String nome
  double _peso = 0;


  set validarPeso(String valor) {
    if (valor == "" || valor.length <= 0) {
      throw Exception("Inválido")
    }
    
  }

}