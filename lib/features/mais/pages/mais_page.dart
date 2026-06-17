import 'package:flutter/material.dart';
import 'package:pokedex/shared/widgets/card_placeholder.dart';
import 'package:pokedex/shared/widgets/secao_titulo.dart';

/* =========================
   TELA MAIS
========================= */

class MaisPage extends StatelessWidget {
  const MaisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SizedBox(height: 20),
        SecaoTitulo(titulo: 'Mais opções'),
        CardPlaceholder(
          titulo: 'Configurações',
          descricao: 'Tema, preferências e ajustes do app',
          icon: Icons.settings_outlined,
        ),
        CardPlaceholder(
          titulo: 'Narração com IA',
          descricao: 'Espaço reservado para narrar descrições futuramente',
          icon: Icons.record_voice_over_outlined,
        ),
        CardPlaceholder(
          titulo: 'Sobre o app',
          descricao: 'Informações gerais da Pokédex',
          icon: Icons.info_outline,
        ),
      ],
    );
  }
}
