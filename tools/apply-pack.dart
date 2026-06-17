import 'dart:io';

import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;

/* =========================
   EXECUÇÃO PRINCIPAL
========================= */

void main(List<String> args) {
  final pastaEntrada = Directory('incoming_packs');
  final pastaAplicados = Directory('applied_packs');

  pastaEntrada.createSync(recursive: true);
  pastaAplicados.createSync(recursive: true);

  final arquivosZip = pastaEntrada
      .listSync()
      .whereType<File>()
      .where((arquivo) => arquivo.path.toLowerCase().endsWith('.zip'))
      .toList()
    ..sort((a, b) => p.basename(a.path).compareTo(p.basename(b.path)));

  if (arquivosZip.isEmpty) {
    print('Nenhum pack ZIP encontrado em incoming_packs.');
    return;
  }

  for (final arquivoZip in arquivosZip) {
    _aplicarPackZip(
      arquivoZip: arquivoZip,
      pastaAplicados: pastaAplicados,
    );
  }
}

/* =========================
   APLICAÇÃO DO PACK
========================= */

void _aplicarPackZip({
  required File arquivoZip,
  required Directory pastaAplicados,
}) {
  final nomeZip = p.basename(arquivoZip.path);

  print('');
  print('Aplicando pack: $nomeZip');

  try {
    final bytes = arquivoZip.readAsBytesSync();
    final zip = ZipDecoder().decodeBytes(bytes);

    final arquivosValidos = zip.files
        .where((arquivo) => arquivo.isFile)
        .where((arquivo) => !_deveIgnorarArquivoZip(arquivo.name))
        .toList();

    if (arquivosValidos.isEmpty) {
      print('O pack não possui arquivos válidos.');
      return;
    }

    final deveRemoverPastaRaiz = _deveRemoverPastaRaiz(arquivosValidos);

    var totalAplicado = 0;

    for (final arquivo in arquivosValidos) {
      final caminhoDestino = _montarCaminhoDestino(
        caminhoZip: arquivo.name,
        deveRemoverPastaRaiz: deveRemoverPastaRaiz,
      );

      if (caminhoDestino == null) {
        print('Ignorado: ${arquivo.name}');
        continue;
      }

      final arquivoDestino = File(caminhoDestino);

      arquivoDestino.parent.createSync(recursive: true);
      arquivoDestino.writeAsBytesSync(arquivo.content as List<int>);

      totalAplicado++;
      print('Aplicado: $caminhoDestino');
    }

    final destinoZip = _montarDestinoPackAplicado(
      arquivoZip: arquivoZip,
      pastaAplicados: pastaAplicados,
    );

    arquivoZip.renameSync(destinoZip);

    print('');
    print('Pack aplicado com sucesso.');
    print('Arquivos implementados: $totalAplicado');
    print('ZIP movido para: $destinoZip');
  } catch (erro) {
    print('');
    print('Erro ao aplicar o pack $nomeZip:');
    print(erro);
  }
}

/* =========================
   FILTRO DE ARQUIVOS
========================= */

bool _deveIgnorarArquivoZip(String caminho) {
  final caminhoNormalizado = caminho.replaceAll('\\', '/');

  return caminhoNormalizado.endsWith('/') ||
      caminhoNormalizado.contains('__MACOSX') ||
      caminhoNormalizado.endsWith('.DS_Store') ||
      caminhoNormalizado.endsWith('Thumbs.db');
}

/* =========================
   TRATAMENTO DA PASTA RAIZ
========================= */

bool _deveRemoverPastaRaiz(List<ArchiveFile> arquivos) {
  final primeirasPastas = <String>{};

  for (final arquivo in arquivos) {
    final partes = _quebrarCaminhoZip(arquivo.name);

    if (partes.length <= 1) {
      return false;
    }

    primeirasPastas.add(partes.first);
  }

  if (primeirasPastas.length != 1) {
    return false;
  }

  final primeiraPasta = primeirasPastas.first;

  const pastasRaizDoProjeto = {
    'lib',
    'test',
    'assets',
    'android',
    'ios',
    'web',
    'windows',
    'linux',
    'macos',
    'tools',
  };

  return !pastasRaizDoProjeto.contains(primeiraPasta);
}

/* =========================
   CAMINHO DE DESTINO
========================= */

String? _montarCaminhoDestino({
  required String caminhoZip,
  required bool deveRemoverPastaRaiz,
}) {
  var partes = _quebrarCaminhoZip(caminhoZip);

  if (deveRemoverPastaRaiz && partes.isNotEmpty) {
    partes = partes.skip(1).toList();
  }

  if (partes.isNotEmpty && partes.first == 'files') {
    partes = partes.skip(1).toList();
  }

  if (partes.isEmpty) {
    return null;
  }

  if (partes.any((parte) => parte == '..' || parte.contains(':'))) {
    throw Exception('Caminho inseguro detectado no ZIP: $caminhoZip');
  }

  final raizProjeto = Directory.current.absolute.path;

  final destino = p.normalize(
    p.joinAll([
      raizProjeto,
      ...partes,
    ]),
  );

  if (!p.isWithin(raizProjeto, destino)) {
    throw Exception('Arquivo tentou sair da raiz do projeto: $caminhoZip');
  }

  return destino;
}

/* =========================
   QUEBRA DO CAMINHO ZIP
========================= */

List<String> _quebrarCaminhoZip(String caminho) {
  return caminho
      .replaceAll('\\', '/')
      .split('/')
      .where((parte) => parte.isNotEmpty && parte != '.')
      .toList();
}

/* =========================
   MOVIMENTAÇÃO DO PACK
========================= */

String _montarDestinoPackAplicado({
  required File arquivoZip,
  required Directory pastaAplicados,
}) {
  final nomeArquivo = p.basename(arquivoZip.path);
  final destinoPadrao = p.join(pastaAplicados.path, nomeArquivo);

  if (!File(destinoPadrao).existsSync()) {
    return destinoPadrao;
  }

  final nomeSemExtensao = p.basenameWithoutExtension(nomeArquivo);
  final extensao = p.extension(nomeArquivo);
  final timestamp = DateTime.now().millisecondsSinceEpoch;

  return p.join(
    pastaAplicados.path,
    '${nomeSemExtensao}_$timestamp$extensao',
  );
}