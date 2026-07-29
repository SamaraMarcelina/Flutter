import 'package:atividade_01/atividade_01.dart' as atividade_01;
import 'dart:io';

void main() {
 var calculadoraDesconto = (double preco){
  return preco * 0.10;
 };

 double precoProduto = 1000.0;
 double valorDesconto = calculadoraDesconto(precoProduto);

  void exibirRecibo(  String produto,  double preco)
 {
   {
     print("---REIBO---");
     print("Produto: $produto");
     print("Preço Oiginal: R\ $preco");
     print("Desconto aplicado: R\ $valorDesconto");

     print("Total a pagar: R\$ ${subtrair(preco, valorDesconto)}");
    }

  }
  exibirRecibo("produto", 2000);
  print(subtrair(3000, 5000));
  
}
double subtrair(double a, double b) => a - b;


