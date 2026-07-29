import 'dart:io';
import 'dart:convert';
import '../lib/ati1.dart';

 void main() {
  File file = File('dados.json');
  String conteudoJson = file.readAsStringSync();

  Map<String, dynamic> dados = jsonDecode(conteudoJson);

  Filme filme = Filme(dados['titulo']);

  try {
    filme.validarClassificacao = dados['classificacao'];
  } catch (e) {
    print('Erro: $e');
  }

 filme.darPlay();
}