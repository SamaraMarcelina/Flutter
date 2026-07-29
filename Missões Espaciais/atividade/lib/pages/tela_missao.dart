import 'package:flutter/material.dart';
import '../widgets/card_missao.dart';
import 'tela_astronauta.dart';

class TelaMissao extends StatefulWidget {
  const TelaMissao({super.key});

  @override
  State<TelaMissao> createState() => _TelaMissaoState();
}

class _TelaMissaoState extends State<TelaMissao> {
  final TextEditingController _nomeAstronautaController = TextEditingController();
  final TextEditingController _planetaDestinoController = TextEditingController();
  
  int _energia = 50;

  @override
  void dispose() {
    _nomeAstronautaController.dispose();
    _planetaDestinoController.dispose();
    super.dispose();
  }

  void _aumentarEnergia() {
    setState(() {
      if (_energia <= 90) {
        _energia += 10;
      }
    });
  }

  void _diminuirEnergia() {
    setState(() {
      if (_energia >= 10) {
        _energia -= 10;
      }
    });
  }

  void _visualizarMissao() {
    String nome = _nomeAstronautaController.text.trim();
    String planeta = _planetaDestinoController.text.trim();

    if (nome.isEmpty || planeta.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor, preencha os campos. 💕'),
          backgroundColor: const Color(0xFFFA8072),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaAstronauta(
          nomeAstronauta: nome,
          planetaDestino: planeta,
          energiaAtual: _energia,
        ),
      ),
    );
  }

  Color _getCorEnergia() {
    if (_energia >= 70) return const Color(0xFF80CBC4); 
    if (_energia >= 40) return const Color.fromARGB(255, 240, 135, 135); 
    return const Color(0xFFFFB3B3); // Rosa Suave
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Missão'),
        
        
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nomeAstronautaController,
                decoration: const InputDecoration(
                  labelText: 'Nome da astronauta',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _planetaDestinoController,
                decoration: const InputDecoration(
                  labelText: 'Planeta de destino',
                ),
              ),
              const SizedBox(height: 24),
              
              // Seção de Energia Limpa (Sem fundo escuro)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Nível de energia', style: TextStyle(fontSize: 14, color: Colors.black54)),
                  Text(
                    '$_energia%',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _getCorEnergia()),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _energia / 100,
                  backgroundColor: const Color(0xFFF5F5F5),
                  color: _getCorEnergia(),
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _diminuirEnergia,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black54,
                        side: const BorderSide(color: Color(0xFFEEEEEE)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Diminuir'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _aumentarEnergia,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFFA8072),
                        side: const BorderSide(color: Color(0xFFFFC0CB)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Aumentar'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Cronograma
              const Text(
                'Etapas do percurso',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black38),
              ),
              const SizedBox(height: 6),
              const CardMissao(
                icone: Icons.circle_outlined,
                titulo: 'Preparação da nave',
                descricao: 'Organização dos suprimentos básicos.',
              ),
              const CardMissao(
                icone: Icons.circle_outlined,
                titulo: 'Viagem espacial',
                descricao: 'Navegação tranquila entre as estrelas.',
              ),
              const CardMissao(
                icone: Icons.circle_outlined,
                titulo: 'Exploração do planeta',
                descricao: 'Pouso e observação da nova superfície.',
              ),
              const SizedBox(height: 32),

              // Botão Principal Limpo
              ElevatedButton(
                onPressed: _visualizarMissao,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFA8072),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  'Visualizar Missão',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
