import 'package:flutter/material.dart';
import 'package:pokedex/shared/widgets/app_header.dart';
import 'package:pokedex/shared/widgets/campo_busca.dart';
import 'package:pokedex/shared/widgets/card_placeholder.dart';
import 'package:pokedex/shared/widgets/secao_titulo.dart';

/* =========================
   TELA POKÉDEX
========================= */

class PokedexPage extends StatelessWidget {
  const PokedexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        AppHeader(),
        CampoBusca(hintText: 'Buscar Pokémon por nome ou número'),
        SecaoTitulo(titulo: 'Pokémon em destaque', acao: 'Filtros'),
        CardPlaceholder(
          titulo: '#001 Bulbasaur',
          descricao: 'Planta • Venenoso • Pokémon inicial de Kanto',
          icon: Icons.grass,
        ),
        CardPlaceholder(
          titulo: '#004 Charmander',
          descricao: 'Fogo • Pequeno lagarto com chama na cauda',
          icon: Icons.local_fire_department,
        ),
        CardPlaceholder(
          titulo: '#007 Squirtle',
          descricao: 'Água • Casco resistente e ataques aquáticos',
          icon: Icons.water_drop,
        ),
      ],
    );
  }
}
