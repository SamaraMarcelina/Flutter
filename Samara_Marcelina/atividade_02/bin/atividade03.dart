import 'dart:io';

class Mensagem {
  void enviar() {
    print("Enviando mensagem...");
  }
}

class Sms extends Mensagem {
  @override
  void enviar() {
    print("Enviando via SMS pelo celular...");
  }
}

class Email extends Mensagem {
  @override
  void enviar() {
    print("Enviando via servidor de e-mail...");
  }
}

void main() {
  Sms sms = Sms();
  Email email = Email();

  sms.enviar();
  email.enviar();
}