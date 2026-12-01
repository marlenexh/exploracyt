import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'comunes.dart';

/// Animaciones de “La excursión al cerro”: cada escena de la situación se ve
/// como una pequeña película (subir el cerro, el humo, la raspadura, la gripa
/// y el equipo de sistemas). Al resolverla, la animación muestra la solución.
class EscenaExcursionAnimada extends StatelessWidget {
  const EscenaExcursionAnimada({super.key, required this.indice, required this.resuelta});
  final int indice;
  final bool resuelta;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Reloj(
          builder: (_, t) => LayoutBuilder(
            builder: (_, c) => Stack(children: [
              Positioned.fill(child: CustomPaint(painter: _FondoExcursion(indice, t))),
              ..._actores(t, c.biggest),
            ]),
          ),
        ),
      );

  Widget _icono(Size s, double x, double y, IconData icono, Color color, double tam, {double giro = 0, double escala = 1, double opacidad = 1}) => Positioned(
        left: s.width * x - tam / 2,
        top: s.height * y - tam / 2,
        child: Opacity(
          opacity: opacidad.clamp(0.0, 1.0),
          child: Transform.rotate(angle: giro, child: Transform.scale(scale: escala, child: Icon(icono, size: tam, color: color))),
        ),
      );

  Widget _texto(Size s, double x, double y, String texto, Color color, {double tam = 14, double opacidad = 1}) => Positioned(
        left: s.width * x - 60,
        top: s.height * y - 12,
        width: 120,
        child: Opacity(
          opacity: opacidad.clamp(0.0, 1.0),
          child: Text(texto,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: tam, fontWeight: FontWeight.w900, color: color, shadows: const [Shadow(color: Colors.white, blurRadius: 4)])),
        ),
      );

  List<Widget> _actores(double t, Size s) {
    final latido = math.pow(math.max(0, math.sin(t * 9)), 6).toDouble();
    switch (indice) {
      case 0: // La subida: Luz corre cerro arriba, el corazón late rápido
        final k = (t * 0.12) % 1;
        final x = 0.12 + k * 0.5;
        final y = 0.78 - k * 0.42 - (math.sin(t * 12)).abs() * 0.04;
        return [
          _icono(s, x, y, Icons.directions_run_rounded, const Color(0xFF6A3FC8), 44),
          _icono(s, 0.8, 0.3, Icons.favorite_rounded, ColoresJuego.circulatorio, 40, escala: 1 + 0.3 * latido),
          _texto(s, 0.8, 0.55, resuelta ? '¡Más oxígeno!' : 'pum-pum', ColoresJuego.circulatorio, tam: 13),
          for (var i = 0; i < 3; i++)
            _icono(s, x + 0.05 + ((t * 0.8 + i / 3) % 1) * 0.08, y - 0.08, Icons.air_rounded, ColoresJuego.respiratorio, 20,
                opacidad: 1 - ((t * 0.8 + i / 3) % 1)),
        ];
      case 1: // El humo: la fogata echa humo y Luz tose; al resolver se aleja
        final aleja = resuelta ? math.min(1.0, (t % 6) / 2) : 0.0;
        return [
          _icono(s, 0.3, 0.72, Icons.local_fire_department_rounded, const Color(0xFFFF7043), 48, escala: 1 + 0.08 * math.sin(t * 8)),
          for (var i = 0; i < 5; i++)
            _icono(s, 0.3 + ((t * 0.15 + i / 5) % 1) * 0.35, 0.6 - ((t * 0.15 + i / 5) % 1) * 0.45, Icons.cloud_rounded, Colors.blueGrey, 34,
                opacidad: 0.9 - ((t * 0.15 + i / 5) % 1) * 0.7),
          _icono(s, 0.62 + aleja * 0.3, 0.72, resuelta ? Icons.directions_walk_rounded : Icons.sick_rounded, const Color(0xFF6A3FC8), 44),
          _texto(s, 0.62 + aleja * 0.3, 0.42, resuelta ? 'Aire limpio' : 'cof, cof', resuelta ? ColoresJuego.correcto : Colors.blueGrey,
              opacidad: resuelta ? 1 : 0.5 + 0.5 * math.sin(t * 5).abs()),
        ];
      case 2: // La raspadura: microbios se acercan; plaquetas y defensas la cuidan
        final micro = [for (var i = 0; i < 4; i++) ((t * 0.25 + i / 4) % 1)];
        return [
          _icono(s, 0.5, 0.62, Icons.accessibility_new_rounded, const Color(0xFF6A3FC8), 70),
          _icono(s, 0.53, 0.82, resuelta ? Icons.healing_rounded : Icons.water_drop_rounded, resuelta ? const Color(0xFFFFB74D) : ColoresJuego.circulatorio, 22,
              escala: 1 + 0.15 * latido),
          for (var i = 0; i < 4; i++)
            _icono(s, (i.isEven ? 0.1 : 0.9) + (i.isEven ? 1 : -1) * micro[i] * (resuelta ? 0.2 : 0.38), 0.3 + i * 0.15, Icons.coronavirus_rounded,
                const Color(0xFF43A047), 24,
                opacidad: resuelta ? 1 - micro[i] : 1, giro: t * 2),
          if (resuelta) ...[
            _icono(s, 0.33, 0.45, Icons.shield_rounded, const Color(0xFF2DB84C), 30, escala: 1 + 0.1 * latido),
            _icono(s, 0.67, 0.45, Icons.shield_rounded, const Color(0xFF2DB84C), 30, escala: 1 + 0.1 * latido),
            _texto(s, 0.5, 0.12, '¡Defensas en acción!', const Color(0xFF2DB84C)),
          ] else
            _texto(s, 0.5, 0.12, '¡Auch!', ColoresJuego.circulatorio),
        ];
      case 3: // La gripa: Mateo estornuda; Luz se lava las manos
        final gotas = (t * 0.7) % 1;
        return [
          _icono(s, 0.22, 0.6, Icons.sick_rounded, const Color(0xFF8D6E63), 52),
          _texto(s, 0.22, 0.25, '¡Achú!', const Color(0xFF8D6E63), opacidad: 1 - gotas),
          for (var i = 0; i < 6; i++)
            _icono(s, 0.3 + gotas * (resuelta ? 0.2 : 0.4), 0.45 + (i - 2.5) * 0.06 * (0.5 + gotas), Icons.circle, const Color(0xFF81D4FA), 8,
                opacidad: 1 - gotas),
          _icono(s, 0.78, 0.6, resuelta ? Icons.wash_rounded : Icons.person_rounded, const Color(0xFF6A3FC8), 52),
          if (resuelta)
            for (var i = 0; i < 4; i++)
              _icono(s, 0.74 + i * 0.03, 0.4 - ((t * 0.6 + i / 4) % 1) * 0.25, Icons.bubble_chart_rounded, const Color(0xFF4FC3F7), 16,
                  opacidad: 1 - ((t * 0.6 + i / 4) % 1)),
          if (resuelta) _icono(s, 0.5, 0.6, Icons.masks_rounded, const Color(0xFF26A69A), 30),
        ];
      default: // Todo un equipo: los 3 sistemas conectados
        final sistemas = [
          (Icons.air_rounded, ColoresJuego.respiratorio, 'Respira'),
          (Icons.favorite_rounded, ColoresJuego.circulatorio, 'Reparte'),
          (Icons.shield_rounded, const Color(0xFF2DB84C), 'Protege'),
        ];
        return [
          _icono(s, 0.5, 0.55, Icons.home_rounded, const Color(0xFF8B5CF6), 56),
          for (var i = 0; i < 3; i++) ...[
            _icono(s, 0.5 + math.cos(t * 0.8 + i * 2.094) * 0.3, 0.5 + math.sin(t * 0.8 + i * 2.094) * 0.32, sistemas[i].$1, sistemas[i].$2, 34,
                escala: 1 + 0.15 * latido),
            _texto(s, 0.5 + math.cos(t * 0.8 + i * 2.094) * 0.3, 0.5 + math.sin(t * 0.8 + i * 2.094) * 0.32 + 0.2, sistemas[i].$3, sistemas[i].$2, tam: 12),
          ],
        ];
    }
  }
}

class _FondoExcursion extends CustomPainter {
  _FondoExcursion(this.indice, this.t);
  final int indice;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    final cielo = indice == 4 ? const [Color(0xFFFFE0B2), Color(0xFFFFCC80)] : const [Color(0xFFB3E5FC), Color(0xFFE1F5FE)];
    c.drawRect(Offset.zero & s,
        Paint()..shader = LinearGradient(colors: cielo, begin: Alignment.topCenter, end: Alignment.bottomCenter).createShader(Offset.zero & s));
    // Sol
    c.drawCircle(Offset(s.width * 0.92, s.height * 0.16), s.height * 0.1, Paint()..color = const Color(0xFFFFD54F));
    if (indice == 4) {
      c.drawRect(Rect.fromLTWH(0, s.height * 0.85, s.width, s.height * 0.15), Paint()..color = const Color(0xFFBCAAA4));
      return;
    }
    // Cerro
    final cerro = Path()
      ..moveTo(0, s.height)
      ..lineTo(0, s.height * 0.85)
      ..quadraticBezierTo(s.width * 0.45, s.height * 0.05, s.width * 0.75, s.height * 0.45)
      ..quadraticBezierTo(s.width * 0.9, s.height * 0.7, s.width, s.height * 0.72)
      ..lineTo(s.width, s.height)
      ..close();
    c.drawPath(cerro, Paint()..color = const Color(0xFF81C784));
    // Pinos
    for (var i = 0; i < 6; i++) {
      final x = s.width * (0.05 + i * 0.17);
      final y = s.height * (0.88 + (i % 2) * 0.05);
      final pino = Path()
        ..moveTo(x, y - s.height * 0.18)
        ..lineTo(x - s.height * 0.06, y)
        ..lineTo(x + s.height * 0.06, y)
        ..close();
      c.drawPath(pino, Paint()..color = const Color(0xFF2E7D32));
    }
  }

  @override
  bool shouldRepaint(_FondoExcursion old) => true;
}
