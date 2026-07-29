import 'package:atividade01/atividade01.dart' as atividade01;

void main() {

 //Atividade 01
  List<String> menu = [ "Salgado", "Suco", "Doce"];

  menu.add('Fruta');
  print(menu.length);


  //Atividade 02
  Set<String> itens = {'Pastel', 'Refrigerante', 'Pastel'};
  print(itens);
  // SERÁ IMPRIMIDA SOMENTE UM ITEM DOS DUPLICADOS,  
  //POIS O SET NÃO PERMITEM ITENS DUPLICADOS


  //Atividade 03
  Map<String, double> precos = {
   "Coxinha" : 5.00,
   "Guaraná" : 4.00,
  };
  print(precos['Coxinha']);
  

  //Atividade 04
  double valorCompra = 20;
  String status = valorCompra >= 20 ? "Ganhou um adesivo!" : "Obrigado pela compra!";

  print(status);

  //Atividade 05
  try{

    String valorDigitado = "dez_reais";
    double valor =  double.parse(valorDigitado);

  }
  catch (e) {
    if (e is FormatException)
    {
      print("Erro: Digite apenas números para o valor!");
    }
  }




  
}
