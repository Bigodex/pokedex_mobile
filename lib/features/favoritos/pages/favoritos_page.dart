import 'package:flutter/material.dart';
import 'package:pokedex/shared/widgets/card_placeholder.dart';
import 'package:pokedex/shared/widgets/secao_titulo.dart';

/* =========================
   TELA FAVORITOS
========================= */

class FavoritosPage extends StatelessWidget {
  const FavoritosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SizedBox(height: 20),
        SecaoTitulo(titulo: 'Favoritos'),
        CardPlaceholder(
          titulo: 'Nenhum favorito ainda',
          descricao: 'Depois você poderá salvar Pokémon aqui',
          icon: Icons.favorite_border,
        ),
      ],
    );
  }
}
