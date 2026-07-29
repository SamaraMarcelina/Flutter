import 'dart:io';

void fazerConvite({required String nome, String? hora}) {
  print("Olá $nome, a festa será às $hora!");
}

void main() {
  fazerConvite(nome: "Samara", hora: "09h");
  fazerConvite(hora: "17h", nome: "Josebe");
}