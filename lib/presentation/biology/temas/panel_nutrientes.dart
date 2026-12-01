import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/comunes.dart';
import 'motor.dart' show dibujarEmoji;

/// Tema 3 · Misión 1, paso 1: panel animado por pestaña para explicar, por
/// partes, los nutrientes. Un botón hace avanzar cada animación.
class PanelNutrientes extends StatefulWidget {
  const PanelNutrientes({super.key, required this.pestana});
  final int pestana;
  @override
  State<PanelNutrientes> createState() => _PanelNutrientesState();
}

/// (nombre, alimento, color, qué hace en el cuerpo)
const nutrientesPanel = [
  ('Carbohidratos', '🫓', Color(0xFFFFA726), 'Dan energía a tus músculos y a tu cerebro.'),
  ('Proteínas', '🥚', Color(0xFFE57373), 'Construyen y reparan músculos y piel.'),
  ('Grasas', '🥑', Color(0xFF9CCC65), 'Guardan energía de reserva y te dan calor.'),
  ('Vitaminas', '🍊', Color(0xFFBA68C8), 'Fortalecen tus defensas.'),
  ('Minerales', '🥛', Color(0xFF90A4AE), 'El calcio hace fuertes tus huesos; el hierro, tu sangre.'),
  ('Fibra', '🌾', Color(0xFF8D6E63), 'Ayuda a tu intestino a trabajar bien.'),
  ('Agua', '💧', Color(0xFF4FC3F7), 'Hidrata todas tus células.'),
];

class _PanelNutrientesState extends State<PanelNutrientes> {
  int _etapa = 0;

  static final _textos = [
    [
      'Los alimentos están hechos de nutrientes. Toca “Abrir” para ver qué hay dentro de un taco.',
      '¡El taco se separa en nutrientes! Cada color es uno distinto.',
      'Ningún alimento tiene todos: por eso hay que comer variado.',
    ],
    [for (final n in nutrientesPanel) '${n.$1}: ${n.$4}'],
    [
      'Al comer, la comida baja por el tubo digestivo. Toca “Comer”.',
      'En el estómago y el intestino la comida se deshace en nutrientes.',
      'La sangre lleva los nutrientes a todas tus células. ¡Listo para jugar!',
    ],
    [
      'Mira dos loncheras. Toca “Comparar”.',
      'Lonchera con dulces y refresco: mucha azúcar y pocas vitaminas. La energía dura poco.',
      'Lonchera variada: tiene de todos los nutrientes. ¡Energía para todo el día!',
    ],
  ];

  static const _botones = [
    ('Abrir', Icons.open_in_full_rounded),
    ('Siguiente nutriente', Icons.navigate_next_rounded),
    ('Comer', Icons.restaurant_rounded),
    ('Comparar', Icons.compare_arrows_rounded),
  ];

  @override
  void didUpdateWidget(PanelNutrientes old) {
    super.didUpdateWidget(old);
    if (old.pestana != widget.pestana) _etapa = 0;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pestana.clamp(0, 3);
    final textos = _textos[p];
    final ultima = _etapa >= textos.length - 1;
    final (boton, icono) = _botones[p];
    const color = Color(0xFFFF8A00);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorNutrientes(p, _etapa, t), size: Size.infinite)),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(height: 50, child: Text(textos[_etapa], style: const TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w600))),
        Parpadeo(
          activo: !ultima,
          child: Rebote(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _etapa = ultima ? 0 : _etapa + 1);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(ultima ? Icons.replay_rounded : icono, color: Colors.white, size: 20),
                const SizedBox(width: 6),
                Text(ultima ? 'Otra vez' : boton, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
              ]),
            ),
          ),
        ),
        if (_etapa == 0)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(esTactil() ? '👆 Toca el botón' : '🖱️ Haz clic en el botón',
                textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black54)),
          ),
      ]),
    );
  }
}

class _PintorNutrientes extends CustomPainter {
  _PintorNutrientes(this.pestana, this.etapa, this.t);
  final int pestana, etapa;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF3E0));
    final w = s.width, h = s.height;
    final centro = Offset(w / 2, h * 0.48);
    switch (pestana) {
      case 0:
        if (etapa == 0) {
          dibujarEmoji(c, '🌮', centro, w * 0.4 * (1 + 0.04 * math.sin(t * 3)));
        } else {
          dibujarEmoji(c, '🌮', centro, w * 0.18);
          for (var i = 0; i < nutrientesPanel.length; i++) {
            final a = i / nutrientesPanel.length * 2 * math.pi + t * 0.4;
            final rad = w * 0.33 * (etapa == 1 ? math.min(1, (t % 100) / 100 + 0.9) : 1);
            final p = centro + Offset(math.cos(a), math.sin(a)) * rad;
            c.drawCircle(p, 13, Paint()..color = nutrientesPanel[i].$3);
            textoEn(c, nutrientesPanel[i].$1.substring(0, 3), p, tam: 8.5, color: Colors.white);
          }
        }
      case 1:
        final n = nutrientesPanel[etapa % nutrientesPanel.length];
        // Cuerpo simple
        final cuerpo = Paint()..color = const Color(0xFFFFCC80);
        c.drawCircle(Offset(w / 2, h * 0.18), h * 0.09, cuerpo);
        c.drawRRect(
            RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w / 2, h * 0.5), width: w * 0.34, height: h * 0.42), const Radius.circular(16)), cuerpo);
        final brillo = 0.5 + 0.5 * math.sin(t * 5);
        final zona = switch (etapa) {
          0 => Rect.fromCenter(center: Offset(w / 2, h * 0.5), width: w * 0.34, height: h * 0.42),
          1 => Rect.fromCenter(center: Offset(w * 0.36, h * 0.45), width: w * 0.12, height: h * 0.2),
          2 => Rect.fromCenter(center: Offset(w / 2, h * 0.6), width: w * 0.3, height: h * 0.12),
          3 => Rect.fromCenter(center: Offset(w / 2, h * 0.5), width: w * 0.5, height: h * 0.55),
          4 => Rect.fromCenter(center: Offset(w / 2, h * 0.84), width: w * 0.3, height: h * 0.16),
          5 => Rect.fromCenter(center: Offset(w / 2, h * 0.58), width: w * 0.2, height: h * 0.14),
          _ => Rect.fromCenter(center: Offset(w / 2, h * 0.5), width: w * 0.6, height: h * 0.8),
        };
        c.drawRRect(RRect.fromRectAndRadius(zona, const Radius.circular(14)), Paint()..color = n.$3.withValues(alpha: 0.35 + 0.35 * brillo));
        if (etapa == 4) {
          // Huesos de las piernas
          for (final dx in [-0.07, 0.07]) {
            c.drawLine(
                Offset(w * (0.5 + dx), h * 0.72),
                Offset(w * (0.5 + dx), h * 0.95),
                Paint()
                  ..color = Colors.white
                  ..strokeWidth = 8
                  ..strokeCap = StrokeCap.round);
          }
        }
        dibujarEmoji(c, n.$2, Offset(w * 0.15, h * 0.15), 30);
        textoEn(c, n.$1, Offset(w * 0.5, h * 0.95), tam: 13, color: Colors.white, fondo: n.$3);
      case 2:
        // Tubo digestivo
        final tubo = Path()
          ..moveTo(w * 0.5, h * 0.05)
          ..lineTo(w * 0.5, h * 0.35)
          ..quadraticBezierTo(w * 0.75, h * 0.42, w * 0.55, h * 0.55)
          ..cubicTo(w * 0.2, h * 0.6, w * 0.8, h * 0.72, w * 0.45, h * 0.85);
        c.drawPath(
            tubo,
            Paint()
              ..color = const Color(0xFFF48FB1)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 14
              ..strokeCap = StrokeCap.round);
        if (etapa >= 1) {
          final metrica = tubo.computeMetrics().first;
          final k = (t * 0.25) % 1;
          final pos = metrica.getTangentForOffset(metrica.length * k)!.position;
          dibujarEmoji(c, etapa == 1 ? '🍎' : '•', pos, 22);
        }
        if (etapa == 2) {
          for (var i = 0; i < 7; i++) {
            final k = (t * 0.4 + i / 7) % 1;
            final desde = Offset(w * 0.5, h * 0.62);
            final hasta = Offset(i.isEven ? w * 0.08 : w * 0.92, h * (0.1 + i * 0.12));
            c.drawCircle(Offset.lerp(desde, hasta, k)!, 5, Paint()..color = nutrientesPanel[i].$3);
          }
          for (final x in [0.08, 0.92]) {
            c.drawLine(
                Offset(w * x, h * 0.05),
                Offset(w * x, h * 0.95),
                Paint()
                  ..color = const Color(0xFFE53935)
                  ..strokeWidth = 4);
          }
        } else if (etapa == 0) {
          dibujarEmoji(c, '🍎', Offset(w * 0.5, h * 0.05 + 10), 26);
        }
      default:
        void lonchera(Offset p, List<String> cosas, bool buena, double energia) {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: w * 0.42, height: h * 0.42), const Radius.circular(12)),
              Paint()..color = buena ? const Color(0xFFC8E6C9) : const Color(0xFFFFCDD2));
          for (var i = 0; i < cosas.length; i++) {
            dibujarEmoji(c, cosas[i], p + Offset((i % 2 - 0.5) * w * 0.16, (i ~/ 2 - 0.5) * h * 0.16), 22);
          }
          final barra = Rect.fromLTWH(p.dx - w * 0.18, p.dy + h * 0.25, w * 0.36 * energia, 8);
          c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(4)), Paint()..color = buena ? const Color(0xFF43A047) : const Color(0xFFE53935));
        }
        final mostrar = etapa >= 1;
        final baja = etapa >= 1 ? (0.3 + 0.7 * (1 - (t * 0.2) % 1)) : 1.0;
        lonchera(Offset(w * 0.27, h * 0.4), ['🍭', '🥤', '🍩', '🍟'], false, mostrar ? baja : 1);
        lonchera(Offset(w * 0.73, h * 0.4), ['🥪', '🍎', '🥕', '💧'], true, 1);
        if (etapa >= 1) textoEn(c, 'Energía', Offset(w * 0.5, h * 0.82), tam: 11, color: const Color(0xFF5D4037));
    }
  }

  @override
  bool shouldRepaint(_PintorNutrientes old) => true;
}
