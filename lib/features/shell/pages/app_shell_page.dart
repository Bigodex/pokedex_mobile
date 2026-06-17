import 'package:flutter/material.dart';
import 'package:pokedex/features/favoritos/pages/favoritos_page.dart';
import 'package:pokedex/features/mais/pages/mais_page.dart';
import 'package:pokedex/features/pokedex/pages/pokedex_page.dart';
import 'package:pokedex/features/regioes/pages/regioes_page.dart';
import 'package:pokedex/features/tipos/pages/tipos_page.dart';

/* =========================
   SHELL COM MENU FIXO
========================= */

class AppShellPage extends StatefulWidget {
  const AppShellPage({super.key});

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> {
  int _indiceAtual = 0;

  final _paginas = const [
    PokedexPage(),
    TiposPage(),
    RegioesPage(),
    FavoritosPage(),
    MaisPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _indiceAtual,
          children: _paginas,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (indice) {
          setState(() => _indiceAtual = indice);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.catching_pokemon),
            label: 'Pokédex',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Tipos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Regiões',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: 'Mais',
          ),
        ],
      ),
    );
  }
}
