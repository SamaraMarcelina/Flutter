import 'dart:io';

class Mensagem {
  String texto;

  Mensagem(this.texto);
}

class Sms extends Mensagem {
  Sms(String texto) : super(texto);
}

void main() {
  Sms mensagem = Sms("Olá Samara, como você está?");
  print(mensagem.texto);
}