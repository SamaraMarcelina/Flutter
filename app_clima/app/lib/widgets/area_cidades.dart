import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import 'cidade_card.dart';

class AreaCidades extends StatelessWidget {
  const AreaCidades({super.key});

  @override
  Widget build(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;

    int colunas;

    if (largura < 600) {
      colunas = 1;
    } else if (largura < 900) {
      colunas = 2;
    } else {
      colunas = 4; // Desktop
    }

    List<CidadeClima> cidades = [
      CidadeClima(
        nome: "Belo Horizonte",
        temperatura: "28°C",
        condicao: "Ensolarado",
        icone: Icons.wb_sunny,
        imagem: "https://cdn.izap.com.br/fenatibref.org.br/plus/images?src=/belo-horizonte.png&width=400&mode=max&v=1",
      ),
      CidadeClima(
        nome: "São Paulo",
        temperatura: "22°C",
        condicao: "Nublado",
        icone: Icons.cloud,
        imagem: "https://media-cdn.tripadvisor.com/media/photo-s/11/55/47/0c/sao-paulo-com-seu-tempo.jpg",
      ),
      CidadeClima(
        nome: "Rio de Janeiro",
        temperatura: "31°C",
        condicao: "Ensolarado",
        icone: Icons.sunny,
        imagem: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeKrqxbEo5dWemNh6sN5UQa-sUPXoVQPJfE3GoBHP-Pa15JUIZc3e0QLMJ&s=10",
      ),
      CidadeClima(
        nome: "Curitiba",
        temperatura: "17°C",
        condicao: "Chuvoso",
        icone: Icons.water_drop,
        imagem: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPWppbIP9h3DMPY79EvzptauiUq6OLeoahUNVt7fcr9A&s=10",
      ),
      CidadeClima(
        nome: "Brasília",
        temperatura: "25°C",
        condicao: "Vento Forte",
        icone: Icons.air,
        imagem: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIMsCVpmcvGhiyoQcZ2EYIBbCKR2btL0Zl4ECO-ePguJtpujtOEMznQ2cV&s=10",
      ),
      CidadeClima(
        nome: "Salvador",
        temperatura: "30°C",
        condicao: "Quente",
        icone: Icons.thermostat,
        imagem: "https://static.wixstatic.com/media/68e6e1_59b32c02437d437aa8ebad79ddb42271~mv2.jpg/v1/fill/w_425,h_425,q_80/.webp",
      ),
      CidadeClima(
        nome: "Fortaleza",
        temperatura: "29°C",
        condicao: "Ensolarado",
        icone: Icons.sunny,
        imagem: "https://t4.ftcdn.net/jpg/05/87/80/53/360_F_587805382_3hwST7qeAvdAH25NIBpnGqIRfMNwmCpY.jpg",
      ),
      CidadeClima(
        nome: "Manaus",
        temperatura: "33°C",
        condicao: "Tempestade",
        icone: Icons.thunderstorm,
        imagem: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRn9eA7To05PF5poW2Iua4Jk_PqkUbVzVfHHySJBLNHCypqg4yZMAnh438&s=10",
      ),
      CidadeClima(
        nome: "Recife",
        temperatura: "27°C",
        condicao: "Chuvoso",
        icone: Icons.cloudy_snowing,
        imagem: "https://www.leiaja.com/wp-content/uploads/2025/02/WhatsApp-Image-2025-02-05-at-11.54.01.jpeg",
      ),
      CidadeClima(
        nome: "Porto Alegre",
        temperatura: "18°C",
        condicao: "Frio",
        icone: Icons.ac_unit,
        imagem: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-UPATe95hVb-2Aro9aEt3jzqNiVlec-BOqSm4Cpmtw6ikOsp1G7CobKQ&s=10",
      ),
    ];

    // Regra: celular mostra apenas 4 cidades
    if (largura < 600) {
      cidades = cidades.take(4).toList();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cidades.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: colunas,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: largura >= 900 ? 0.75 : 0.72,
      ),
      itemBuilder: (context, index) {
        return CidadeCard(cidade: cidades[index]);
      },
    );
  }
}