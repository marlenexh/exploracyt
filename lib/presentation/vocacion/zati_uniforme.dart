import 'package:flutter/material.dart';

import 'arte_profesion.dart';
import 'profesiones_datos.dart' show EscenaProfesion, ProfesionInfo;

/// Uniformes que Zati se pone en el taller de profesiones.
enum Uniforme { bata, espacial, casco, campo, tecnologia }

Uniforme uniformeDe(EscenaProfesion e) => switch (e) {
      EscenaProfesion.espacio => Uniforme.espacial,
      EscenaProfesion.taller || EscenaProfesion.fabrica || EscenaProfesion.construccion || EscenaProfesion.energia => Uniforme.casco,
      EscenaProfesion.naturaleza => Uniforme.campo,
      EscenaProfesion.computadora || EscenaProfesion.datos || EscenaProfesion.ia || EscenaProfesion.red => Uniforme.tecnologia,
      _ => Uniforme.bata,
    };

/// Nombre del uniforme para mostrarlo al niño o la niña.
String nombreUniforme(Uniforme u) => switch (u) {
      Uniforme.bata => 'bata y lentes de laboratorio',
      Uniforme.espacial => 'traje espacial',
      Uniforme.casco => 'casco y chaleco de seguridad',
      Uniforme.campo => 'sombrero y chaleco de campo',
      Uniforme.tecnologia => 'audífonos y gafete de tecnología',
    };

/// Zati con el uniforme de una profesión, dibujado encima de su imagen.
class ZatiUniforme extends StatelessWidget {
  const ZatiUniforme({super.key, required this.uniforme, this.color = const Color(0xFF1E88E5)});
  final Uniforme uniforme;
  final Color color;

  @override
  Widget build(BuildContext context) => AspectRatio(
        aspectRatio: 1021 / 1516,
        child: Stack(fit: StackFit.expand, children: [
          if (uniforme == Uniforme.espacial) CustomPaint(painter: _PintorUniforme(uniforme, color, atras: true)),
          Image.asset('assets/zati.png', fit: BoxFit.contain),
          CustomPaint(painter: _PintorUniforme(uniforme, color)),
        ]),
      );
}

class _PintorUniforme extends CustomPainter {
  _PintorUniforme(this.u, this.color, {this.atras = false});
  final Uniforme u;
  final Color color;
  final bool atras;

  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height;
    Offset p(double x, double y) => Offset(x * w, y * h);
    Paint f(Color col) => Paint()..color = col;
    Paint l(Color col, double g) => Paint()
      ..color = col
      ..style = PaintingStyle.stroke
      ..strokeWidth = g * w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Path poli(List<Offset> pts) => Path()..addPolygon(pts, true);
    final torso = [p(0.44, 0.57), p(0.8, 0.56), p(0.85, 0.84), p(0.42, 0.85)];

    switch (u) {
      case Uniforme.espacial:
        final centro = p(0.62, 0.33), r = 0.44 * w;
        if (atras) {
          c.drawCircle(
              centro,
              r,
              Paint()
                ..shader = RadialGradient(colors: [Colors.white.withValues(alpha: 0.08), const Color(0x5590CAF9)])
                    .createShader(Rect.fromCircle(center: centro, radius: r)));
          return;
        }
        c.drawCircle(centro, r, l(Colors.white.withValues(alpha: 0.85), 0.025));
        c.drawArc(Rect.fromCircle(center: centro, radius: r * 0.82), 3.6, 0.9, false, l(Colors.white.withValues(alpha: 0.7), 0.03));
        // traje
        final traje = poli(torso);
        c.drawPath(traje, f(const Color(0xFFF5F5F5)));
        c.drawPath(traje, l(const Color(0xFF90A4AE), 0.012));
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromPoints(p(0.36, 0.53), p(0.88, 0.59)), Radius.circular(0.03 * w)), f(const Color(0xFFB0BEC5)));
        final panel = RRect.fromRectAndRadius(Rect.fromPoints(p(0.53, 0.64), p(0.75, 0.74)), Radius.circular(0.02 * w));
        c.drawRRect(panel, f(const Color(0xFF37474F)));
        for (final (i, col) in [const Color(0xFFE53935), const Color(0xFF43A047), const Color(0xFFFFCA28)].indexed) {
          c.drawCircle(p(0.58 + i * 0.06, 0.69), 0.022 * w, f(col));
        }
        c.drawCircle(p(0.48, 0.66), 0.035 * w, f(color));
      case Uniforme.bata:
        final bata = poli(torso);
        c.drawPath(bata, f(Colors.white));
        c.drawPath(bata, l(const Color(0xFFB0BEC5), 0.01));
        c.drawPath(Path()..addPolygon([p(0.52, 0.57), p(0.62, 0.68), p(0.72, 0.565)], false), l(const Color(0xFFB0BEC5), 0.012));
        c.drawLine(p(0.62, 0.68), p(0.62, 0.85), l(const Color(0xFFCFD8DC), 0.008));
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromPoints(p(0.67, 0.72), p(0.78, 0.78)), Radius.circular(0.01 * w)), l(const Color(0xFFB0BEC5), 0.008));
        c.drawLine(p(0.7, 0.705), p(0.7, 0.745), l(color, 0.018));
        // lentes de laboratorio en la frente
        _lentes(c, w, p, f, l);
      case Uniforme.casco:
        final chaleco = poli(torso);
        c.drawPath(chaleco, f(const Color(0xFFFF7043)));
        for (final y in [0.68, 0.76]) {
          c.drawLine(p(0.43, y), p(0.84, y - 0.005), l(const Color(0xFFFFF59D), 0.03));
        }
        c.drawLine(p(0.62, 0.57), p(0.62, 0.85), l(const Color(0xFFBF360C), 0.008));
        // casco
        final dome = Rect.fromCenter(center: p(0.62, 0.16), width: 0.5 * w, height: 0.17 * h);
        c.drawArc(dome, 3.1416, 3.1416, true, f(const Color(0xFFFFCA28)));
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p(0.62, 0.165), width: 0.62 * w, height: 0.035 * h), Radius.circular(0.02 * w)),
            f(const Color(0xFFFFB300)));
        c.drawLine(p(0.62, 0.085), p(0.62, 0.15), l(const Color(0xFFFFE082), 0.03));
      case Uniforme.campo:
        final chaleco = poli(torso);
        c.drawPath(chaleco, f(const Color(0xFF8D6E63)));
        for (final x in [0.5, 0.7]) {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p(x, 0.71), width: 0.13 * w, height: 0.06 * h), Radius.circular(0.01 * w)),
              f(const Color(0xFF6D4C41)));
        }
        c.drawLine(p(0.62, 0.57), p(0.62, 0.85), l(const Color(0xFF5D4037), 0.008));
        // sombrero de explorador
        c.drawOval(Rect.fromCenter(center: p(0.62, 0.17), width: 0.78 * w, height: 0.05 * h), f(const Color(0xFFD7B98E)));
        c.drawArc(Rect.fromCenter(center: p(0.62, 0.165), width: 0.4 * w, height: 0.14 * h), 3.1416, 3.1416, true, f(const Color(0xFFE6CDA3)));
        c.drawLine(p(0.43, 0.155), p(0.81, 0.155), l(const Color(0xFF2E7D32), 0.025));
      case Uniforme.tecnologia:
        // audífonos
        c.drawArc(Rect.fromCenter(center: p(0.62, 0.3), width: 0.7 * w, height: 0.36 * h), 3.4, 2.6, false, l(const Color(0xFF37474F), 0.04));
        for (final x in [0.28, 0.96]) {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p(x, 0.32), width: 0.1 * w, height: 0.11 * h), Radius.circular(0.04 * w)), f(color));
        }
        c.drawPath(
            Path()
              ..moveTo(0.96 * w, 0.36 * h)
              ..quadraticBezierTo(0.95 * w, 0.46 * h, 0.82 * w, 0.46 * h),
            l(const Color(0xFF37474F), 0.015));
        // gafete
        c.drawLine(p(0.55, 0.56), p(0.6, 0.67), l(color, 0.012));
        c.drawLine(p(0.72, 0.56), p(0.66, 0.67), l(color, 0.012));
        final g = RRect.fromRectAndRadius(Rect.fromPoints(p(0.56, 0.66), p(0.7, 0.76)), Radius.circular(0.015 * w));
        c.drawRRect(g, f(Colors.white));
        c.drawRRect(g, l(const Color(0xFF90A4AE), 0.008));
        c.drawRect(Rect.fromPoints(p(0.58, 0.68), p(0.62, 0.72)), f(color));
        c.drawLine(p(0.635, 0.69), p(0.685, 0.69), l(const Color(0xFF90A4AE), 0.01));
        c.drawLine(p(0.635, 0.715), p(0.675, 0.715), l(const Color(0xFF90A4AE), 0.01));
    }
  }

  void _lentes(Canvas c, double w, Offset Function(double, double) p, Paint Function(Color) f, Paint Function(Color, double) l) {
    c.drawLine(p(0.42, 0.165), p(0.84, 0.165), l(const Color(0xFF455A64), 0.018));
    for (final x in [0.53, 0.71]) {
      final r = Rect.fromCenter(center: p(x, 0.165), width: 0.14 * w, height: 0.085 * w);
      c.drawRRect(RRect.fromRectAndRadius(r, Radius.circular(0.04 * w)), f(const Color(0xAA81D4FA)));
      c.drawRRect(RRect.fromRectAndRadius(r, Radius.circular(0.04 * w)), l(const Color(0xFF455A64), 0.018));
    }
  }

  @override
  bool shouldRepaint(_PintorUniforme old) => old.u != u || old.color != color;
}

/// Zati con el atuendo propio de una profesión (dibujo único por profesión).
class ZatiProfesion extends StatelessWidget {
  const ZatiProfesion({super.key, required this.profesion});
  final ProfesionInfo profesion;

  @override
  Widget build(BuildContext context) {
    final arte = arteDe(profesion.nombre);
    if (arte == null) return ZatiUniforme(uniforme: uniformeDe(profesion.escena), color: profesion.color);
    return Image.asset(arte.zati, fit: BoxFit.contain, filterQuality: FilterQuality.medium);
  }
}

/// Texto de lo que Zati se puso para esa profesión.
String atuendoDe(ProfesionInfo p) => arteDe(p.nombre)?.uniforme ?? nombreUniforme(uniformeDe(p.escena));
