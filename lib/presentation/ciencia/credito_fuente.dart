import 'package:flutter/material.dart';

import '../../data/fuentes_libros.dart';

/// Línea pequeña al pie de la presentación de un tema: «Información basada
/// en: …». Al tocarla se ven las referencias completas.
class CreditoFuente extends StatelessWidget {
  const CreditoFuente({super.key, required this.fuente, this.color = Colors.white});
  final FuenteTema fuente;
  final Color color;

  void abrir(BuildContext context) => showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Row(children: [
            Icon(Icons.menu_book_rounded, color: Color(0xFF5E35B1)),
            SizedBox(width: 8),
            Expanded(child: Text('¿De dónde viene esta información?', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 20))),
          ]),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('La información de este tema está basada en estos libros:', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              for (final (r, p) in fuente.referencias)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text('$r $p.', style: const TextStyle(fontSize: 14, height: 1.3)),
                ),
            ]),
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cerrar'))],
        ),
      );

  @override
  Widget build(BuildContext context) => Tooltip(
        message: 'Ver las fuentes',
        child: GestureDetector(
          onTap: () => abrir(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.28), borderRadius: BorderRadius.circular(10)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.menu_book_rounded, size: 13, color: color),
              const SizedBox(width: 5),
              Text('Información basada en: ${fuente.corta}', style: TextStyle(fontSize: 11.5, color: color, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      );
}
