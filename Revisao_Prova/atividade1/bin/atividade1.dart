import 'package:atividade1/atividade1.dart' as atividade1;

abstract class Pagameno{

  double valorOriginal;
  void processar();

}

class FilhaCartao extends Pagamento{

    double soma;

    soma = soma*0.02;
    valorOriginal = soma + valorOriginal;

    FilhaCartao(double valorOriginal, this.FilhaCartao): super:valor;

    @override 
      void processar(){
      print("O valor da compra no cartão é: $valorOriginal em cartao $soma");
    }
}

class FilhaPix extends Pagamento{

  double subtrai;

  subtrai = subtrai*0.10;
  valorOriginal = subtrai - valorOriginal;

  @override 
  void processar(){
   print("O valor da compra no pix é: $valorOriginal em pix$soma");
}
}


void main(){
  
}