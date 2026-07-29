class Termostato {
  double _temperatura = 20.0;

  double get lerTemperatura => _temperatura;

  set lerValor(double valor) {
    if (valor >= 10 && valor <= 30) {
      _temperatura = valor;
      print("Temperatura permitida!");
    }
     else {
      throw Exception('Temperatura fora dos limites permitidos!');
    }
  }
}