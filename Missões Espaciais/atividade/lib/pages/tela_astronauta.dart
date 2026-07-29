import 'package:flutter/material.dart';

class TelaAstronauta extends StatelessWidget {
  final String nomeAstronauta;
  final String planetaDestino;
  final int energiaAtual;

  const TelaAstronauta({
    super.key,
    required this.nomeAstronauta,
    required this.planetaDestino,
    required this.energiaAtual,
  });

  Map<String, dynamic> _calcularSituacao() {
    if (energiaAtual >= 70) {
      return {
        'mensagem': 'Missão pronta para iniciar.',
        'cor': const Color(0xFF80CBC4),
      };
    } else if (energiaAtual >= 40) {
      return {
        'mensagem': 'Missão precisa de preparação.',
        'cor': Color(0xFFFA8072),
      };
    } else {
      return {
        'mensagem': 'Energia insuficiente para a missão.',
        'cor': const Color(0xFFFFB3B3),
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final situacao = _calcularSituacao();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ficha'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              // Avatar Minimalista Fino
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFFFC0CB), width: 1),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 40,
                    color: Color(0xFFFA8072),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Nome centralizado limpo
              Text(
                nomeAstronauta,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.w600, 
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 32),
              
              // Informações alinhadas de forma limpa
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Planeta destino', style: TextStyle(color: Colors.black54, fontSize: 14)),
                  Text(planetaDestino, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: Divider(color: Color(0xFFF5F5F5)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Energia atual', style: TextStyle(color: Colors.black54, fontSize: 14)),
                  Text('$energiaAtual%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: situacao['cor'])),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: Divider(color: Color(0xFFF5F5F5)),
              ),
              
              // Mensagem de Status
              const SizedBox(height: 12),
              Text(
                situacao['mensagem'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: situacao['cor'],
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const Spacer(),

              // Botão de voltar sutil
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  foregroundColor: const Color.fromARGB(242, 199, 19, 19),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Voltar', style: TextStyle(fontSize: 14)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
