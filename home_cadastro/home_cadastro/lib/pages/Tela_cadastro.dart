import 'package:flutter/material.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final confirmarSenhaController = TextEditingController();

  String mensagem = '';
  Color corMensagem = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.person_add_alt_1,
              size: 90,
              color: Colors.indigo,
            ),

            const SizedBox(height: 15),

            const Text(
              'Criar Conta',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nomeController,
              decoration: InputDecoration(
                labelText: 'Nome',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: senhaController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Senha',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: confirmarSenhaController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Confirmar Senha',
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              mensagem,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: corMensagem,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.check),
                label: const Text('Cadastrar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  String nome = nomeController.text.trim();
                  String email = emailController.text.trim();
                  String senha = senhaController.text;
                  String confirmarSenha =
                      confirmarSenhaController.text;

                  if (nome.isEmpty) {
                    setState(() {
                      mensagem = 'Digite seu nome';
                      corMensagem = Colors.red;
                    });
                  } else if (email.isEmpty) {
                    setState(() {
                      mensagem = 'Digite seu email';
                      corMensagem = Colors.red;
                    });
                  } else if (!email.contains('@')) {
                    setState(() {
                      mensagem = 'Digite um email válido';
                      corMensagem = Colors.red;
                    });
                  } else if (senha.isEmpty) {
                    setState(() {
                      mensagem = 'Digite sua senha';
                      corMensagem = Colors.red;
                    });
                  } else if (senha.length < 6) {
                    setState(() {
                      mensagem =
                          'A senha precisa ter pelo menos 6 caracteres';
                      corMensagem = Colors.red;
                    });
                  } else if (senha != confirmarSenha) {
                    setState(() {
                      mensagem = 'As senhas não são iguais';
                      corMensagem = Colors.red;
                    });
                  } else {
                    setState(() {
                      mensagem = 'Cadastro realizado com sucesso!';
                      corMensagem = Colors.green;
                    });
                  }
                },
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Voltar para Login'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}