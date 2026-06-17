import 'package:flutter/material.dart';
import 'package:pokedex/shared/widgets/campo_busca.dart';
import 'package:pokedex/shared/widgets/card_placeholder.dart';
import 'package:pokedex/shared/widgets/secao_titulo.dart';

/* =========================
   TELA REGIÕES
========================= */

class RegioesPage extends StatelessWidget {
  const RegioesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SizedBox(height: 20),
        SecaoTitulo(titulo: 'Regiões'),
        CampoBusca(hintText: 'Buscar região'),
        CardPlaceholder(
          titulo: 'Kanto',
          descricao: 'Primeira região da Pokédex clássica',
          icon: Icons.map_outlined,
        ),
        CardPlaceholder(
          titulo: 'Johto',
          descricao: 'Região conectada com Kanto',
          icon: Icons.forest_outlined,
        ),
        CardPlaceholder(
          titulo: 'Hoenn',
          descricao: 'Região com muitas rotas marítimas',
          icon: Icons.sailing_outlined,
        ),
      ],
    );
  }
}
