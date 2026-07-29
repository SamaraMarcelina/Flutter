import 'package:flutter/material.dart';

class Tela2 extends StatefulWidget {
  // StatefulWidget -> muda de estado
  const Tela2({super.key});

  @override
  State<Tela2> createState() => _Tela2State();
  // onde ficam os dados que podem mudar
}

class _Tela2State extends State<Tela2> {
  final TextEditingController emailController =
      TextEditingController(); //ve se no campo de emal foi escrito o email
  final TextEditingController senhaController = TextEditingController();

  String mensagemErro = '';
  // guardar a mensagem de erro

  bool emailValido(String email) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior do aplicativo
      appBar: AppBar(
        title: const Text("login"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.lock,
                size: 60,
                color: Colors.blueGrey,
              ),
              const Text(
                'Bem vindo',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 140),
              const Text(
                'Tela de login',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Digite o seu email e senha para acessar o app',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText:
                        'Digite o seu emal', //escrita imaginaria dentro da label
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email)),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: 'Senha',
                    hintText:
                        'Digite sua senha', //escrita imaginaria dentro da label
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock)),
              ),
              const SizedBox(height: 10),
              Text(
                mensagemErro,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      String email = emailController.text;
                      String senha = senhaController.text;

                      if (!emailValido(email)) {
                        setState(() {
                          mensagemErro = 'Digite um email válido';
                        });
                      } else if (senha.isEmpty) {
                        setState(() {
                          mensagemErro = 'Digite sua senha';
                        });
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Tela2(),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.login),
                    label: const Text('Entrar'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      String email = emailController.text;
                      String senha = senhaController.text;

                      if (!emailValido(email)) {
                        setState(() {
                          mensagemErro = 'Digite um email válido';
                        });
                      } else if (senha.isEmpty) {
                        setState(() {
                          mensagemErro = 'Digite sua senha';
                        });
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Tela2(),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.login),
                    label: const Text('Criar conta'),
                  ),
                ], 
              ),
            ],
          ),
        ),
      ),
    );
  }
}
