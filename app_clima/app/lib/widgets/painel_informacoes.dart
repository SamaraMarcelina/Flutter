import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  const PainelInformacoes({super.key});

  Widget item(IconData icone, String titulo, String valor, Color cor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: cor.withOpacity(0.15),
            child: Icon(
              icone,
              color: cor,
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
              Text(
                valor,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Informações Extras",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 30),
            item(Icons.water_drop, "Umidade", "65%", Colors.blue),
            item(Icons.air, "Vento", "12 km/h", Colors.green),
            item(Icons.thermostat, "Sensação", "30°C", Colors.red),
            item(Icons.wb_sunny, "Nascer do Sol", "06:10", Colors.orange),
          ],
        ),
      ),
    );
  }
}