import 'package:at_encapsulamento/at_encapsulamento.dart';
import 'dart:io';

void main() {
  Termostato lerTermostrato = Termostato();

  try{
    lerTermostrato.lerValor = 25;
    print("Temperatura alta: ${lerTermostrato.lerTemperatura}" );
     
    lerValor = 5;
  }
    catch(e) {
      print("Erro capturado $e");
    }
  
 
}
