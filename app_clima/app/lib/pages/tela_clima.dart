import 'package:flutter/material.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  const TelaClima({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;

    final celular = largura < 600;
    final tablet = largura >= 600 && largura < 900;
    final desktop = largura >= 900;

    String dispositivo;
    if (celular) {
      dispositivo = "Celular";
    } else if (tablet) {
      dispositivo = "Tablet";
    } else {
      dispositivo = "Desktop";
    }

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text("Clima Agora"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 16 / 6,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xff2196F3), Color(0xff42A5F5)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [

                      const Icon(
                        Icons.cloud,
                        color: Colors.white,
                        size: 70,
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                "Clima Agora",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Confira as condições do tempo",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                "em diversas cidades.",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          const Icon(Icons.straighten, color: Colors.blue),
                          const SizedBox(height: 5),
                          Text(
                            "${largura.toStringAsFixed(0)} px",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Largura"),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Icon(
                            celular
                                ? Icons.phone_android
                                : tablet
                                    ? Icons.tablet
                                    : Icons.desktop_windows,
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            dispositivo,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Dispositivo"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Categorias",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                Chip(
                  avatar: Icon(Icons.wb_sunny, color: Colors.orange),
                  label: Text("Ensolarado"),
                ),
                Chip(
                  avatar: Icon(Icons.cloud, color: Colors.blue),
                  label: Text("Nublado"),
                ),
                Chip(
                  avatar: Icon(Icons.water_drop, color: Colors.blue),
                  label: Text("Chuvoso"),
                ),
                Chip(
                  avatar: Icon(Icons.ac_unit, color: Colors.lightBlue),
                  label: Text("Frio"),
                ),
                Chip(
                  avatar: Icon(Icons.thermostat, color: Colors.red),
                  label: Text("Quente"),
                ),
                Chip(
                  avatar: Icon(Icons.air, color: Colors.green),
                  label: Text("Vento"),
                ),
                Chip(
                  avatar: Icon(Icons.thunderstorm, color: Colors.deepPurple),
                  label: Text("Tempestade"),
                ),
              ],
            ),

            const SizedBox(height: 25),

            if (celular)
              Card(
                color: Colors.amber.shade100,
                child: const Padding(
                  padding: EdgeInsets.all(18),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        child: Icon(Icons.star),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Cidade em destaque",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Belo Horizonte • 28°C",
                            style: TextStyle(fontSize: 17),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 20),

            if (desktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(flex: 3, child: AreaCidades()),
                  SizedBox(width: 20),
                  Expanded(child: PainelInformacoes()),
                ],
              )
            else ...[
              const AreaCidades(),
              const SizedBox(height: 20),
              const PainelInformacoes(),
            ],

            const SizedBox(height: 20),

            if (tablet)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month),
                  label: const Text("Ver previsão para 7 dias"),
                ),
              ),

            if (desktop)
              const Padding(
                padding: EdgeInsets.only(top: 25),
                child: Text(
                  "🌎 Dados climáticos atualizados em tempo real.",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}