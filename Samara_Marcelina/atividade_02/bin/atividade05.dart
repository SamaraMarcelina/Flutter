import 'dart:io';

void main() {
  var calcularDesconto = (double valor) => valor * 0.9;

  print(calcularDesconto(100));

  var mensagemBoasVindas = (String nome) => "Olá, $nome!";

  print(mensagemBoasVindas("Samara, lindaaa!!"));
}