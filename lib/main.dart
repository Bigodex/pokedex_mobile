import 'package:flutter/material.dart';
import 'package:pokedex/core/theme/app_theme.dart';
import 'package:pokedex/features/shell/pages/app_shell_page.dart';

/* =========================
   EXECUÇÃO PRINCIPAL
========================= */

void main() {
  runApp(const PokedexApp());
}

/* =========================
   APP PRINCIPAL
========================= */

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AppShellPage(),
    );
  }
}
