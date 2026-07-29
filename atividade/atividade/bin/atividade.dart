import 'dart:io';
/*Atividade 01*/

void main(){
    
    stdout.write('Digite em qual velocidade você está: ');
    double? velocidadeMedida = double.parse(stdin.readLineSync()!);

  double velocidadeMaximaVia = 100;
  double limite10 = velocidadeMaximaVia * 1.10;
  double limite20 = velocidadeMaximaVia * 1.20;

    if(velocidadeMaximaVia <= velocidadeMaximaVia)
    {
        print('Parabéns, sem multa!');
    }

    else if(velocidadeMedida <= limite10)
    {
         print('velocidade for até 10% acima do limite: Isento de multa.');
    }

    else if(velocidadeMedida <= limite20)
    {
        print('Multa Leve (R\$ 130,00).');
    }

    else{
        print('Multa Grave (R\$ 880,00 + Apreensão da CNH).');
    }

}


