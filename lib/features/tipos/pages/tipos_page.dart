import 'package:flutter/material.dart';
import 'package:pokedex/shared/widgets/campo_busca.dart';
import 'package:pokedex/shared/widgets/card_placeholder.dart';
import 'package:pokedex/shared/widgets/secao_titulo.dart';

/* =========================
   TELA TIPOS
========================= */

class TiposPage extends StatelessWidget {
  const TiposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SizedBox(height: 20),
        SecaoTitulo(titulo: 'Tipos de Pokémon'),
        CampoBusca(hintText: 'Buscar tipo'),
        CardPlaceholder(
          titulo: 'Fogo',
          descricao: 'Pokémon com ataques de calor e chamas',
          icon: Icons.local_fire_department,
        ),
        CardPlaceholder(
          titulo: 'Água',
          descricao: 'Pokémon ligados a rios, mares e chuva',
          icon: Icons.water_drop,
        ),
        CardPlaceholder(
          titulo: 'Elétrico',
          descricao: 'Pokémon rápidos com energia elétrica',
          icon: Icons.bolt,
        ),
      ],
    );
  }
}
