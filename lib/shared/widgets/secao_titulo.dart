import 'package:flutter/material.dart';
import 'package:pokedex/core/theme/app_colors.dart';

/* =========================
   TÍTULO DE SEÇÃO
========================= */

class SecaoTitulo extends StatelessWidget {
  const SecaoTitulo({
    super.key,
    required this.titulo,
    this.acao,
  });

  final String titulo;
  final String? acao;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          if (acao != null)
            Text(
              acao!,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
        ],
      ),
    );
  }
}
