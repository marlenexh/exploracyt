import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Diseño del paisaje de Vocación: «El camino al futuro» al atardecer.
///
/// Todo se dibuja en coordenadas de diseño: [anchoAncho] × [altoAncho] para
/// computadora y [anchoAlto] × [altoAlto] para celular. La pantalla escala el
/// diseño completo (sin recortarlo) y el cielo, las montañas y las colinas se
/// extienden fuera de él para llenar cualquier proporción.
class DisenoCamino {
  const DisenoCamino({
    required this.tamano,
    required this.paradas,
    required this.etiquetas,
    required this.zati,
    required this.tamZati,
    required this.globo,
    required this.anchoGlobo,
    required this.letra,
  });

  final Size tamano;

  /// Rectángulo de cada edificio (observatorio, taller, museo y podio).
  final List<Rect> paradas;

  /// Centro superior de cada letrero.
  final List<Offset> etiquetas;

  /// Posición (esquina superior izquierda) de Zati según la parada que sigue
  /// (0 a 3) y una más cuando el camino está completo.
  final List<Offset> zati;
  final double tamZati;

  /// Posición del globo de diálogo según la parada que sigue.
  final List<Offset> globo;
  final double anchoGlobo;
  final double letra;

  static const ancho = DisenoCamino(
    tamano: Size(1280, 720),
    paradas: [Rect.fromLTWH(158, 500, 124, 134), Rect.fromLTWH(490, 410, 148, 127), Rect.fromLTWH(728, 342, 156, 125), Rect.fromLTWH(992, 300, 106, 106)],
    etiquetas: [Offset(200, 470), Offset(564, 378), Offset(806, 312), Offset(1045, 410)],
    zati: [Offset(292, 540), Offset(380, 525), Offset(640, 452), Offset(890, 372), Offset(890, 372)],
    tamZati: 96,
    globo: [Offset(110, 372), Offset(290, 448), Offset(470, 470), Offset(700, 296), Offset(700, 296)],
    anchoGlobo: 176,
    letra: 16,
  );

  static const alto = DisenoCamino(
    tamano: Size(360, 760),
    paradas: [Rect.fromLTWH(236, 618, 90, 98), Rect.fromLTWH(8, 518, 112, 96), Rect.fromLTWH(224, 418, 112, 90), Rect.fromLTWH(178, 328, 80, 80)],
    etiquetas: [Offset(282, 718), Offset(66, 616), Offset(282, 508), Offset(118, 362)],
    zati: [Offset(150, 620), Offset(132, 508), Offset(136, 410), Offset(262, 330), Offset(262, 330)],
    tamZati: 84,
    globo: [Offset(110, 150), Offset(110, 150), Offset(110, 150), Offset(110, 150), Offset(110, 150)],
    anchoGlobo: 220,
    letra: 13,
  );
}

class PaisajeCamino extends CustomPainter {
  PaisajeCamino({required this.t, required this.ancho, required this.siguiente, required this.hechas});

  /// Tiempo en segundos para las animaciones suaves (0 si se reducen).
  final double t;
  final bool ancho;

  /// Parada que sigue (0 a 3) o 4 si ya se completaron todas.
  final int siguiente;
  final List<bool> hechas;

  DisenoCamino get d => ancho ? DisenoCamino.ancho : DisenoCamino.alto;

  @override
  void paint(Canvas c, Size s) {
    final w = d.tamano.width, h = d.tamano.height;
    final k = math.min(s.width / w, s.height / h);
    final ox = (s.width - w * k) / 2, oy = (s.height - h * k) / 2;
    c.save();
    c.translate(ox, oy);
    c.scale(k);
    // Cuánto del lienzo queda fuera del diseño (en unidades de diseño).
    final mx = ox / k + 4, my = oy / k + 4;
    final fuera = Rect.fromLTRB(-mx, -my, w + mx, h + my);
    if (ancho) {
      _pintarAncho(c, fuera);
    } else {
      _pintarAlto(c, fuera);
    }
    c.restore();
  }

  // ───────────────────────── Escena de computadora ─────────────────────────

  void _pintarAncho(Canvas c, Rect fuera) {
    _cielo(c, fuera, 720);
    _estrellas(c, const [
      Offset(60, 60),
      Offset(210, 110),
      Offset(420, 50),
      Offset(560, 130),
      Offset(700, 70),
      Offset(880, 40),
      Offset(1010, 120),
      Offset(1180, 60),
      Offset(330, 170),
    ]);
    _destello(c, const Offset(158, 98), 8);
    _destello(c, const Offset(766, 156), 6);
    _brillo(c, const Offset(1010, 300), 200);
    final dx = math.sin(t * 0.15) * 18;
    _nube(c, Offset(300 + dx, 150), 80, 18);
    _nube(c, Offset(340 + dx, 138), 50, 20);
    _nube(c, Offset(780 - dx, 120), 90, 16);
    _nube(c, Offset(820 - dx, 110), 44, 18);
    _globoAerostatico(c, Offset(560, 190 + math.sin(t * 0.9) * 6));
    _aves(c, const [Offset(480, 210), Offset(520, 240), Offset(880, 230)], [8.0, 6.0, 7.0]);
    // Sol que se oculta detrás de la ciudad.
    c.drawCircle(const Offset(1010, 340), 78, Paint()..color = const Color(0xFFFFF1C1));
    c.drawCircle(const Offset(1010, 340), 62, Paint()..color = const Color(0xFFFFD166));
    final montes = Path()..moveTo(fuera.left, 360);
    for (final p in const [
      Offset(0, 360),
      Offset(120, 250),
      Offset(210, 330),
      Offset(330, 220),
      Offset(460, 340),
      Offset(560, 280),
      Offset(700, 360),
      Offset(820, 260),
      Offset(960, 350),
      Offset(1080, 270),
      Offset(1280, 360),
    ]) {
      montes.lineTo(p.dx, p.dy);
    }
    montes
      ..lineTo(fuera.right, 360)
      ..lineTo(fuera.right, fuera.bottom)
      ..lineTo(fuera.left, fuera.bottom)
      ..close();
    c.drawPath(montes, _grad(const [Color(0xCCB8607A), Color(0xCC6E3A6A)], 220, 720));
    final nieve = Paint()..color = const Color(0xCCF3E5F5);
    c.drawPath(_poligono(const [Offset(330, 220), Offset(306, 246), Offset(320, 242), Offset(330, 252), Offset(340, 240), Offset(354, 246)]), nieve);
    c.drawPath(_poligono(const [Offset(820, 260), Offset(798, 282), Offset(810, 280), Offset(820, 288), Offset(830, 278), Offset(842, 282)]), nieve);
    _ciudad(c, const Offset(920, 140), 1);
    _colina(c, fuera, 430, const Offset(200, 370), const Offset(420, 410), const Offset(860, 400), const Offset(1280, 420),
        const [Color(0xFFA8B84A), Color(0xFF5A8A2C)]);
    _colina(c, fuera, 520, const Offset(260, 470), const Offset(520, 510), const Offset(1000, 500), const Offset(1280, 520),
        const [Color(0xFF6F9A38), Color(0xFF2E5A22)]);
    final g3 = Path()
      ..moveTo(fuera.left, 620)
      ..lineTo(0, 620)
      ..quadraticBezierTo(300, 580, 640, 610)
      ..quadraticBezierTo(980, 640, 1280, 600)
      ..lineTo(fuera.right, 600)
      ..lineTo(fuera.right, fuera.bottom)
      ..lineTo(fuera.left, fuera.bottom)
      ..close();
    c.drawPath(g3, _grad(const [Color(0xFF2E7D32), Color(0xFF0F3D14)], 580, 720));
    final camino = Path()
      ..moveTo(100, 735)
      ..cubicTo(200, 680, 260, 652, 360, 642)
      ..cubicTo(460, 632, 540, 622, 620, 592)
      ..cubicTo(700, 562, 800, 522, 870, 492)
      ..cubicTo(940, 462, 990, 440, 1040, 416);
    _camino(c, camino, 44);
    _arbol(c, const Rect.fromLTWH(20, 430, 84, 104));
    _pino(c, const Rect.fromLTWH(420, 390, 52, 96));
    _arbol(c, const Rect.fromLTWH(352, 384, 54, 68));
    _arbol(c, const Rect.fromLTWH(1150, 520, 96, 120));
    _pino(c, const Rect.fromLTWH(828, 560, 62, 114));
    _arbol(c, const Rect.fromLTWH(560, 640, 70, 86));
    for (final (p, r, col) in const [
      (Offset(300, 690), 5.0, Color(0xFFFF80AB)),
      (Offset(315, 700), 4.0, Color(0xFFFFF176)),
      (Offset(460, 680), 5.0, Color(0xFFCE93D8)),
      (Offset(740, 660), 5.0, Color(0xFFFF80AB)),
      (Offset(1050, 640), 5.0, Color(0xFFFFF176)),
      (Offset(1100, 680), 4.0, Color(0xFFFF80AB)),
      (Offset(240, 600), 4.0, Color(0xFFFFF176)),
    ]) {
      c.drawCircle(p, r, Paint()..color = col);
    }
    final piedra = Paint()..color = const Color(0xFF9E9E9E);
    c.drawOval(Rect.fromCenter(center: const Offset(460, 705), width: 44, height: 20), piedra);
    c.drawOval(Rect.fromCenter(center: const Offset(1010, 600), width: 32, height: 16), piedra);
    _farol(c, const Rect.fromLTWH(318, 560, 26, 60));
    _farol(c, const Rect.fromLTWH(716, 488, 24, 56));
    c.drawRect(Rect.fromLTRB(fuera.left, fuera.top, fuera.right, fuera.bottom), Paint()..color = const Color(0x1AFF9A4D));
    _paradas(c, const [80.0, 80.0, 80.0, 70.0]);
  }

  // ───────────────────────── Escena de celular ─────────────────────────

  void _pintarAlto(Canvas c, Rect fuera) {
    _cielo(c, fuera, 760);
    _estrellas(c, const [Offset(40, 100), Offset(300, 80), Offset(200, 150)]);
    final dx = math.sin(t * 0.15) * 10;
    _nube(c, Offset(90 + dx, 168), 50, 11);
    _nube(c, Offset(116 + dx, 160), 28, 12);
    _nube(c, Offset(270 - dx, 210), 44, 10);
    _brillo(c, const Offset(300, 270), 120);
    c.drawCircle(const Offset(296, 262), 40, Paint()..color = const Color(0xFFFFF1C1));
    c.drawCircle(const Offset(296, 262), 30, Paint()..color = const Color(0xFFFFD166));
    final montes = Path()..moveTo(fuera.left, 330);
    for (final p in const [Offset(0, 330), Offset(70, 212), Offset(130, 290), Offset(215, 175), Offset(300, 290), Offset(360, 225)]) {
      montes.lineTo(p.dx, p.dy);
    }
    montes
      ..lineTo(fuera.right, 225)
      ..lineTo(fuera.right, fuera.bottom)
      ..lineTo(fuera.left, fuera.bottom)
      ..close();
    c.drawPath(montes, _grad(const [Color(0xFFB8607A), Color(0xFF6E3A6A)], 175, 760));
    final nieve = Paint()..color = const Color(0xD9F3E5F5);
    c.drawPath(_poligono(const [Offset(215, 175), Offset(195, 199), Offset(207, 196), Offset(215, 204), Offset(224, 194), Offset(236, 198)]), nieve);
    c.drawPath(_poligono(const [Offset(70, 212), Offset(54, 230), Offset(64, 228), Offset(71, 234), Offset(78, 226), Offset(87, 229)]), nieve);
    _ciudad(c, const Offset(48, 240), 0.5);
    _colina(c, fuera, 380, const Offset(120, 350), const Offset(220, 372), const Offset(320, 394), const Offset(360, 366),
        const [Color(0xFFA8B84A), Color(0xFF5A8A2C)],
        simple: true);
    _colina(c, fuera, 520, const Offset(140, 480), const Offset(260, 515), const Offset(380, 550), const Offset(360, 505),
        const [Color(0xFF6F9A38), Color(0xFF2E5A22)],
        simple: true);
    final g3 = Path()
      ..moveTo(fuera.left, 650)
      ..lineTo(0, 650)
      ..quadraticBezierTo(180, 620, 360, 650)
      ..lineTo(fuera.right, 650)
      ..lineTo(fuera.right, fuera.bottom)
      ..lineTo(fuera.left, fuera.bottom)
      ..close();
    c.drawPath(g3, _grad(const [Color(0xFF2E7D32), Color(0xFF0F3D14)], 620, 760));
    final camino = Path()
      ..moveTo(110, 775)
      ..cubicTo(90, 715, 280, 690, 245, 625)
      ..cubicTo(210, 560, 80, 560, 120, 500)
      ..cubicTo(160, 440, 260, 450, 218, 404);
    _camino(c, camino, 35);
    _arbol(c, const Rect.fromLTWH(8, 400, 50, 62));
    _pino(c, const Rect.fromLTWH(322, 440, 36, 66));
    _arbol(c, const Rect.fromLTWH(8, 660, 62, 78));
    _pino(c, const Rect.fromLTWH(300, 560, 40, 74));
    for (final (p, col) in const [(Offset(110, 740), Color(0xFFFF80AB)), (Offset(330, 740), Color(0xFFFFF176)), (Offset(70, 630), Color(0xFFCE93D8))]) {
      c.drawCircle(p, 4, Paint()..color = col);
    }
    _paradas(c, const [56.0, 58.0, 58.0, 52.0]);
  }

  // ───────────────────────── Piezas del paisaje ─────────────────────────

  void _paradas(Canvas c, List<double> brillo) {
    final p = d.paradas;
    for (var i = 0; i < 4; i++) {
      if (i == siguiente) {
        final r = brillo[i] * (1 + 0.06 * math.sin(t * 3));
        c.drawCircle(p[i].center, r, Paint()..color = const Color(0x55FFF59D));
      }
    }
    // El taller y lo que sigue se ven un poco más tenues mientras no se visitan.
    void capa(int i, void Function() pintar) {
      final tenue = !hechas[i] && i != siguiente;
      if (tenue) c.saveLayer(null, Paint()..color = const Color(0xE6FFFFFF));
      pintar();
      if (tenue) c.restore();
    }

    capa(0, () => observatorio(c, p[0]));
    capa(1, () => taller(c, p[1], t));
    capa(2, () => museo(c, p[2]));
    capa(3, () => podio(c, p[3]));
    for (var i = 0; i < 4; i++) {
      if (hechas[i]) _estrella(c, Offset(p[i].right - p[i].width * 0.12, p[i].top + p[i].height * 0.12), p[i].width * 0.13);
    }
  }

  void _cielo(Canvas c, Rect fuera, double h) {
    c.drawRect(
      fuera,
      Paint()
        ..shader = ui.Gradient.linear(Offset(0, 0), Offset(0, h), const [
          Color(0xFF3A1C6E),
          Color(0xFF9C3F8F),
          Color(0xFFEF6F5C),
          Color(0xFFFFA64D),
          Color(0xFFFFD27A),
        ], const [
          0,
          .22,
          .4,
          .55,
          .66,
        ]),
    );
  }

  void _estrellas(Canvas c, List<Offset> ps) {
    final p = Paint()..color = const Color(0x59FFFFFF);
    for (var i = 0; i < ps.length; i++) {
      c.drawCircle(ps[i], 1.2 + (i % 3) * 0.3, p);
    }
  }

  void _destello(Canvas c, Offset o, double r) {
    final p = Path()
      ..moveTo(o.dx, o.dy - r)
      ..lineTo(o.dx + r * 0.3, o.dy - r * 0.3)
      ..lineTo(o.dx + r, o.dy)
      ..lineTo(o.dx + r * 0.3, o.dy + r * 0.3)
      ..lineTo(o.dx, o.dy + r)
      ..lineTo(o.dx - r * 0.3, o.dy + r * 0.3)
      ..lineTo(o.dx - r, o.dy)
      ..lineTo(o.dx - r * 0.3, o.dy - r * 0.3)
      ..close();
    c.drawPath(p, Paint()..color = Color.fromRGBO(255, 255, 255, 0.4 + 0.25 * math.sin(t * 2 + o.dx)));
  }

  void _brillo(Canvas c, Offset o, double r) {
    c.drawCircle(
      o,
      r,
      Paint()..shader = ui.Gradient.radial(o, r, const [Color(0xFFFFF3C4), Color(0xCCFFD27A), Color(0x00FFB36B)], const [0, .35, 1]),
    );
  }

  void _nube(Canvas c, Offset o, double rx, double ry) {
    c.drawOval(Rect.fromCenter(center: o, width: rx * 2, height: ry * 2), Paint()..color = const Color(0xBFFFD9B3));
  }

  void _globoAerostatico(Canvas c, Offset o) {
    c.save();
    c.translate(o.dx, o.dy);
    c.drawOval(Rect.fromCenter(center: Offset.zero, width: 52, height: 64), Paint()..color = const Color(0xFFFF7043));
    c.drawPath(
      Path()
        ..moveTo(-26, 0)
        ..quadraticBezierTo(0, 10, 26, 0),
      Paint()
        ..color = const Color(0xFFFFD54F)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    final cuerda = Paint()
      ..color = const Color(0xFF5D4037)
      ..strokeWidth = 2;
    c.drawLine(const Offset(-12, 30), const Offset(-7, 46), cuerda);
    c.drawLine(const Offset(12, 30), const Offset(7, 46), cuerda);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(-9, 46, 18, 12), const Radius.circular(3)), Paint()..color = const Color(0xFF8D6E63));
    c.restore();
  }

  void _aves(Canvas c, List<Offset> ps, List<double> tam) {
    final p = Paint()
      ..color = const Color(0xFF2A1660)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < ps.length; i++) {
      final a = tam[i] * (1 + 0.2 * math.sin(t * 5 + i));
      final o = ps[i] + Offset(math.sin(t * 0.4 + i) * 10, 0);
      c.drawPath(
        Path()
          ..moveTo(o.dx, o.dy)
          ..quadraticBezierTo(o.dx + tam[i], o.dy - a, o.dx + tam[i] * 2, o.dy)
          ..quadraticBezierTo(o.dx + tam[i] * 3, o.dy - a, o.dx + tam[i] * 4, o.dy),
        p,
      );
    }
  }

  /// Colina con dos curvas suaves; se extiende a los lados del diseño.
  void _colina(Canvas c, Rect fuera, double y0, Offset q1, Offset p1, Offset p2, Offset p3, List<Color> col, {bool simple = false}) {
    final path = Path()
      ..moveTo(fuera.left, y0)
      ..lineTo(0, y0)
      ..quadraticBezierTo(q1.dx, q1.dy, p1.dx, p1.dy);
    if (simple) {
      // p2 es el punto de control reflejado y p3 el final.
      path.quadraticBezierTo(p2.dx, p2.dy, p3.dx, p3.dy);
    } else {
      final q2 = p1 * 2 - q1;
      path.quadraticBezierTo(q2.dx, q2.dy, p2.dx, p2.dy);
      final q3 = p2 * 2 - q2;
      path.quadraticBezierTo(q3.dx, q3.dy, p3.dx, p3.dy);
    }
    path
      ..lineTo(fuera.right, p3.dy)
      ..lineTo(fuera.right, fuera.bottom)
      ..lineTo(fuera.left, fuera.bottom)
      ..close();
    c.drawPath(path, _grad(col, math.min(y0, q1.dy), d.tamano.height));
  }

  void _camino(Canvas c, Path p, double ancho) {
    c.drawPath(
      p,
      Paint()
        ..color = const Color(0xFF8D6E3F)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = ancho + 6,
    );
    c.drawPath(
      p,
      Paint()
        ..shader = ui.Gradient.linear(const Offset(0, 380), Offset(0, d.tamano.height), const [Color(0xFFF0D29A), Color(0xFFC0904E)])
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = ancho,
    );
    final raya = Paint()
      ..color = const Color(0xCCFFF8E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = ancho > 40 ? 3 : 2.5;
    final paso = ancho > 40 ? 12.0 : 9.0;
    for (final m in p.computeMetrics()) {
      for (var x = 0.0; x < m.length; x += paso * 2) {
        c.drawPath(m.extractPath(x, math.min(x + paso, m.length)), raya);
      }
    }
  }

  void _ciudad(Canvas c, Offset o, double k) {
    c.save();
    c.translate(o.dx, o.dy);
    c.scale(k);
    final azar = math.Random(4);
    void edificio(double x, double w, double h, List<Color> col, int cols, int filas) {
      final y = 280 - h;
      final r = Rect.fromLTWH(x, y, w, h);
      c.drawRect(r.shift(const Offset(4, 6)), Paint()..color = const Color(0x33000000));
      c.drawRect(r, Paint()..shader = ui.Gradient.linear(r.centerLeft, r.centerRight, col));
      c.drawRect(
        r,
        Paint()
          ..color = const Color(0xFF2A2460)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      c.drawRect(Rect.fromLTWH(x - 3, y - 6, w + 6, 7), Paint()..color = const Color(0xFF3A336E));
      final ww = math.max(5.0, (w / (cols * 2)).floorToDouble()), wh = 9.0;
      final gx = (w - cols * ww) / (cols + 1), gy = (h - 30 - filas * wh) / (filas + 1);
      for (var f = 0; f < filas; f++) {
        for (var cc = 0; cc < cols; cc++) {
          final on = azar.nextDouble() < .55;
          c.drawRect(
            Rect.fromLTWH(x + gx + (ww + gx) * cc, y + 4 + gy + (wh + gy) * f, ww, wh),
            Paint()..color = on ? const Color(0xFFFFE58A) : const Color(0xFF2C2A5A),
          );
        }
      }
      c.drawRect(Rect.fromLTWH(x + w / 2 - 8, 258, 16, 22), Paint()..color = const Color(0xFF241F4A));
    }

    edificio(0, 62, 170, const [Color(0xFFC58AA8), Color(0xFF7A4A6E)], 3, 10);
    edificio(72, 74, 250, const [Color(0xFF7F86D6), Color(0xFF454C9C)], 4, 15);
    final torre = const Rect.fromLTWH(92, 8, 34, 18);
    c.drawRect(torre, Paint()..shader = ui.Gradient.linear(torre.centerLeft, torre.centerRight, const [Color(0xFF7F86D6), Color(0xFF454C9C)]));
    c.drawLine(
      const Offset(109, 8),
      const Offset(109, -26),
      Paint()
        ..color = const Color(0xFFCFD8DC)
        ..strokeWidth = 3,
    );
    c.drawCircle(const Offset(109, -28), 4, Paint()..color = Color.fromRGBO(255, 82, 82, 0.55 + 0.45 * math.sin(t * 3).abs()));
    edificio(156, 66, 200, const [Color(0xFF9B7FD0), Color(0xFF57418F)], 3, 12);
    c.drawRect(const Rect.fromLTWH(166, 66, 16, 10), Paint()..color = const Color(0xFF90A4AE));
    c.drawRect(const Rect.fromLTWH(190, 68, 20, 8), Paint()..color = const Color(0xFF78909C));
    edificio(232, 64, 150, const [Color(0xFF8FA3C8), Color(0xFF4D5F86)], 3, 8);
    c.drawRect(const Rect.fromLTWH(244, 116, 40, 10), Paint()..color = const Color(0xFF607D8B));
    c.restore();
  }

  void _arbol(Canvas c, Rect r) {
    _en(c, r, const Size(80, 100), () {
      c.drawOval(Rect.fromCenter(center: const Offset(40, 96), width: 52, height: 8), Paint()..color = const Color(0x44000000));
      final tronco = Paint()
        ..color = const Color(0xFF5D4037)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6;
      c.drawPath(
        Path()
          ..moveTo(36, 96)
          ..lineTo(36, 60)
          ..lineTo(32, 50)
          ..moveTo(44, 96)
          ..lineTo(44, 58)
          ..lineTo(50, 48),
        tronco,
      );
      final hoja = Paint()..shader = ui.Gradient.linear(const Offset(10, 8), const Offset(74, 66), const [Color(0xFF8BC34A), Color(0xFF2E6B2A)]);
      c.drawCircle(const Offset(40, 38), 30, hoja);
      c.drawCircle(const Offset(22, 50), 16, hoja);
      c.drawCircle(const Offset(58, 50), 16, hoja);
      c.drawCircle(const Offset(30, 26), 12, Paint()..color = const Color(0x999CCC65));
    });
  }

  void _pino(Canvas c, Rect r) {
    _en(c, r, const Size(60, 110), () {
      c.drawOval(Rect.fromCenter(center: const Offset(30, 106), width: 36, height: 6), Paint()..color = const Color(0x44000000));
      c.drawRect(const Rect.fromLTWH(26, 86, 8, 20), Paint()..color = const Color(0xFF5D4037));
      c.drawPath(
        _poligono(const [
          Offset(30, 4),
          Offset(50, 40),
          Offset(40, 40),
          Offset(56, 66),
          Offset(44, 66),
          Offset(60, 92),
          Offset(0, 92),
          Offset(16, 66),
          Offset(4, 66),
          Offset(20, 40),
          Offset(10, 40),
        ]),
        Paint()..shader = ui.Gradient.linear(const Offset(0, 50), const Offset(60, 50), const [Color(0xFF3F8F46), Color(0xFF1B4D24)]),
      );
      c.drawPath(_poligono(const [Offset(30, 4), Offset(40, 40), Offset(44, 66), Offset(48, 92), Offset(30, 92)]), Paint()..color = const Color(0x22000000));
    });
  }

  void _farol(Canvas c, Rect r) {
    _en(c, r, const Size(30, 70), () {
      c.drawCircle(const Offset(15, 12), 14, Paint()..color = Color.fromRGBO(255, 224, 130, 0.25 + 0.1 * math.sin(t * 2)));
      c.drawRect(const Rect.fromLTWH(13, 16, 4, 52), Paint()..color = const Color(0xFF37474F));
      c.drawPath(_poligono(const [Offset(7, 6), Offset(23, 6), Offset(20, 18), Offset(10, 18)]), Paint()..color = const Color(0xFF455A64));
      c.drawRect(const Rect.fromLTWH(10, 8, 10, 8), Paint()..color = const Color(0xFFFFF59D));
      c.drawRect(const Rect.fromLTWH(9, 64, 12, 5), Paint()..color = const Color(0xFF263238));
    });
  }

  void _estrella(Canvas c, Offset o, double r) {
    final p = Path();
    for (var i = 0; i < 10; i++) {
      final a = -math.pi / 2 + i * math.pi / 5;
      final rr = i.isEven ? r : r * 0.45;
      final q = o + Offset(math.cos(a) * rr, math.sin(a) * rr);
      i == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
    }
    p.close();
    c.drawPath(p.shift(const Offset(1, 2)), Paint()..color = const Color(0x55000000));
    c.drawPath(p, Paint()..color = const Color(0xFFFFD54F));
    c.drawPath(
      p,
      Paint()
        ..color = const Color(0xFFF9A825)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(PaisajeCamino old) => old.t != t || old.ancho != ancho || old.siguiente != siguiente || old.hechas.toString() != hechas.toString();
}

// ───────────────────────── Edificios de las paradas ─────────────────────────

List<double>? _paradasDe(List<Color> col, List<double>? stops) =>
    stops ?? (col.length > 2 ? [for (var i = 0; i < col.length; i++) i / (col.length - 1)] : null);

Paint _grad(List<Color> col, double y0, double y1) => Paint()..shader = ui.Gradient.linear(Offset(0, y0), Offset(0, y1), col, _paradasDe(col, null));

Paint _gradH(List<Color> col, double x0, double x1, [List<double>? stops]) =>
    Paint()..shader = ui.Gradient.linear(Offset(x0, 0), Offset(x1, 0), col, _paradasDe(col, stops));

Paint _trazo(Color col, double w) => Paint()
  ..color = col
  ..style = PaintingStyle.stroke
  ..strokeWidth = w;

Path _poligono(List<Offset> ps) {
  final p = Path()..moveTo(ps.first.dx, ps.first.dy);
  for (final q in ps.skip(1)) {
    p.lineTo(q.dx, q.dy);
  }
  return p..close();
}

/// Dibuja [pintar] dentro de [r] usando una caja de diseño de tamaño [vb].
void _en(Canvas c, Rect r, Size vb, void Function() pintar) {
  c.save();
  c.translate(r.left, r.top);
  c.scale(r.width / vb.width, r.height / vb.height);
  pintar();
  c.restore();
}

const _sombra = Color(0x44000000);
const _ventana = [Color(0xFFFFF59D), Color(0xFFFFB74D)];

/// Observatorio de piedra con cúpula y telescopio (Mis intereses).
void observatorio(Canvas c, Rect r) => _en(c, r, const Size(120, 130), () {
      c.drawOval(Rect.fromCenter(center: const Offset(60, 126), width: 108, height: 10), Paint()..color = _sombra);
      const muro = Rect.fromLTWH(18, 62, 84, 62);
      c.drawRect(muro, _gradH(const [Color(0xFFD7CCC8), Color(0xFFBCAAA4), Color(0xFF8D6E63)], 18, 102));
      c.drawRect(muro, _trazo(const Color(0xFF5D4037), 1.5));
      final ladrillo = _trazo(const Color(0xB38D6E63), 1);
      for (final y in [76.0, 90.0, 104.0]) {
        c.drawLine(Offset(18, y), Offset(102, y), ladrillo);
      }
      for (final (x, y0, y1) in const [
        (40.0, 62.0, 76.0),
        (70.0, 62.0, 76.0),
        (30.0, 76.0, 90.0),
        (60.0, 76.0, 90.0),
        (88.0, 76.0, 90.0),
        (44.0, 90.0, 104.0),
        (76.0, 90.0, 104.0),
        (34.0, 104.0, 124.0),
        (86.0, 104.0, 124.0),
      ]) {
        c.drawLine(Offset(x, y0), Offset(x, y1), ladrillo);
      }
      final cupula = Path()
        ..moveTo(14, 64)
        ..arcTo(const Rect.fromLTWH(14, 20, 92, 88), math.pi, math.pi, false)
        ..close();
      c.drawPath(cupula, _gradH(const [Color(0xFFFFFFFF), Color(0xFFE3E8F2), Color(0xFF9AA6C0)], 14, 106, const [0, .55, 1]));
      c.drawPath(cupula, _trazo(const Color(0xFF7986A6), 1.5));
      c.drawPath(_poligono(const [Offset(54, 22), Offset(66, 22), Offset(68, 64), Offset(52, 64)]), Paint()..color = const Color(0xFF26324A));
      c.save();
      c.translate(60, 40);
      c.rotate(-32 * math.pi / 180);
      c.translate(-60, -40);
      final tubo = RRect.fromRectAndRadius(const Rect.fromLTWH(54, 2, 12, 44), const Radius.circular(3));
      c.drawRRect(tubo, _grad(const [Color(0xFF90A4AE), Color(0xFFECEFF1), Color(0xFF546E7A)], 2, 46));
      c.drawRRect(tubo, _trazo(const Color(0xFF37474F), 1));
      c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(52, 0, 16, 8), const Radius.circular(2)), Paint()..color = const Color(0xFF37474F));
      c.restore();
      c.drawLine(const Offset(16, 64), const Offset(104, 64), _trazo(const Color(0xFF5D4037), 3));
      final puerta = Path()
        ..moveTo(48, 124)
        ..lineTo(48, 100)
        ..arcToPoint(const Offset(72, 100), radius: const Radius.circular(12))
        ..lineTo(72, 124)
        ..close();
      c.drawPath(puerta, Paint()..color = const Color(0xFF4E342E));
      c.drawCircle(const Offset(68, 112), 1.6, Paint()..color = const Color(0xFFFFD54F));
      for (final x in [26.0, 80.0]) {
        final v = RRect.fromRectAndRadius(Rect.fromLTWH(x, 96, 14, 16), const Radius.circular(7));
        c.drawRRect(v, _grad(_ventana, 96, 112));
        c.drawRRect(v, _trazo(const Color(0xFF5D4037), 1));
      }
      c.drawPath(_poligono(const [Offset(42, 124), Offset(78, 124), Offset(82, 128), Offset(38, 128)]), Paint()..color = const Color(0xFF9E9E9E));
    });

/// Taller de madera con techo de tejas (Explora profesiones).
void taller(Canvas c, Rect r, [double t = 0]) => _en(c, r, const Size(140, 120), () {
      c.drawOval(Rect.fromCenter(center: const Offset(70, 116), width: 128, height: 10), Paint()..color = _sombra);
      c.drawRect(const Rect.fromLTWH(98, 8, 12, 26), Paint()..color = const Color(0xFF8D4A3A));
      final f = (t * 0.4) % 1;
      c.drawCircle(Offset(104 + f * 4, 2 - f * 12), 5 + f * 3, Paint()..color = Color.fromRGBO(238, 238, 238, 0.8 * (1 - f)));
      c.drawCircle(Offset(110 + f * 3, -6 - f * 10), 6, Paint()..color = Color.fromRGBO(238, 238, 238, 0.6 * (1 - f)));
      const pared = Rect.fromLTWH(16, 50, 108, 64);
      c.drawRect(pared, _gradH(const [Color(0xFFC58B4E), Color(0xFFA86A33), Color(0xFF7A4A22)], 16, 124));
      c.drawRect(pared, _trazo(const Color(0xFF5D3A1A), 1.5));
      final tabla = _trazo(const Color(0x996D4320), 1);
      for (final y in [62.0, 74.0, 86.0, 98.0]) {
        c.drawLine(Offset(16, y), Offset(124, y), tabla);
      }
      final techo = _poligono(const [Offset(6, 54), Offset(70, 12), Offset(134, 54)]);
      c.drawPath(techo, _grad(const [Color(0xFFE05A3A), Color(0xFFA8321D)], 12, 54));
      c.drawPath(techo, _trazo(const Color(0xFF7F1D10), 2));
      final teja = _trazo(const Color(0x997F1D10), 1);
      for (final (a, b, y) in const [(24.0, 116.0, 46.0), (36.0, 104.0, 38.0), (48.0, 92.0, 30.0), (60.0, 80.0, 22.0)]) {
        c.drawLine(Offset(a, y), Offset(b, y), teja);
      }
      c.drawRect(const Rect.fromLTWH(44, 60, 52, 54), Paint()..color = const Color(0xFF2B1D14));
      c.drawRect(const Rect.fromLTWH(44, 60, 52, 54), _trazo(const Color(0xFF5D3A1A), 2));
      c.drawRect(const Rect.fromLTWH(44, 60, 52, 20), Paint()..color = const Color(0xFF9E9E9E));
      for (final y in [65.0, 70.0, 75.0]) {
        c.drawLine(Offset(44, y), Offset(96, y), _trazo(const Color(0xFF757575), 1));
      }
      c.drawRect(const Rect.fromLTWH(50, 86, 40, 28), Paint()..color = const Color(0xFF5D4037));
      c.drawRect(const Rect.fromLTWH(54, 92, 4, 18), Paint()..color = const Color(0xFF90A4AE));
      c.drawCircle(const Offset(56, 90), 4, _trazo(const Color(0xFF90A4AE), 2));
      c.drawRect(const Rect.fromLTWH(66, 94, 10, 16), Paint()..color = const Color(0xFF4FC3F7));
      c.drawCircle(const Offset(82, 102), 6, _trazo(const Color(0xFFFFB300), 3));
      for (final x in [22.0, 102.0]) {
        final v = Rect.fromLTWH(x, 64, 16, 18);
        c.drawRect(v, _grad(_ventana, 64, 82));
        c.drawRect(v, _trazo(const Color(0xFF5D3A1A), 2));
        c.drawLine(Offset(x + 8, 64), Offset(x + 8, 82), _trazo(const Color(0xFF5D3A1A), 1.5));
        c.drawLine(Offset(x, 73), Offset(x + 16, 73), _trazo(const Color(0xFF5D3A1A), 1.5));
      }
      c.save();
      c.translate(70, 40);
      c.rotate(t * 0.8);
      c.drawCircle(Offset.zero, 9, Paint()..color = const Color(0xFFFFD54F));
      c.drawCircle(Offset.zero, 9, _trazo(const Color(0xFF8D6E00), 1.5));
      c.drawCircle(Offset.zero, 3.5, Paint()..color = const Color(0xFF8D6E00));
      final diente = _trazo(const Color(0xFF8D6E00), 3);
      for (var i = 0; i < 4; i++) {
        final a = i * math.pi / 2;
        c.drawLine(Offset(math.cos(a) * 8, math.sin(a) * 8), Offset(math.cos(a) * 12, math.sin(a) * 12), diente);
      }
      c.restore();
    });

/// Museo de mármol con columnas (Personas que transforman el mundo).
void museo(Canvas c, Rect r) => _en(c, r, const Size(150, 120), () {
      c.drawOval(Rect.fromCenter(center: const Offset(75, 116), width: 140, height: 10), Paint()..color = _sombra);
      const marmol = [Color(0xFFFFFAF0), Color(0xFFECE3D2), Color(0xFFBFB3A0)];
      final linea = _trazo(const Color(0xFF9E927D), 1);
      final base = _poligono(
          const [Offset(6, 112), Offset(144, 112), Offset(144, 104), Offset(138, 104), Offset(138, 98), Offset(12, 98), Offset(12, 104), Offset(6, 104)]);
      c.drawPath(base, Paint()..color = const Color(0xFFD6CCBA));
      c.drawPath(base, linea);
      c.drawRect(const Rect.fromLTWH(16, 40, 118, 58), _gradH(marmol, 16, 134, const [0, .6, 1]));
      final fronton = _poligono(const [Offset(8, 40), Offset(75, 6), Offset(142, 40)]);
      c.drawPath(fronton, _gradH(marmol, 8, 142, const [0, .6, 1]));
      c.drawPath(fronton, _trazo(const Color(0xFF9E927D), 1.5));
      final interior = _poligono(const [Offset(30, 34), Offset(75, 12), Offset(120, 34)]);
      c.drawPath(interior, Paint()..color = const Color(0xFFE9DFCC));
      c.drawPath(interior, _trazo(const Color(0xFFC2B59C), 1));
      c.drawCircle(const Offset(75, 26), 6, _gradH(const [Color(0xFFB8860B), Color(0xFFFFE066), Color(0xFFC99700)], 69, 81));
      c.drawRect(const Rect.fromLTWH(10, 38, 130, 8), Paint()..color = const Color(0xFFE5DBC7));
      c.drawRect(const Rect.fromLTWH(10, 38, 130, 8), linea);
      for (final x in [22.0, 42.0, 97.0, 117.0]) {
        final col = Rect.fromLTWH(x, 46, 11, 52);
        c.drawRect(col, _gradH(const [Color(0xFFD9CFBD), Color(0xFFFFFDF7), Color(0xFFB3A68F)], x, x + 11, const [0, .35, 1]));
        c.drawRect(col, _trazo(const Color(0xFF9E927D), .8));
        c.drawLine(Offset(x + 3, 46), Offset(x + 3, 98), _trazo(const Color(0xCCBFB3A0), .7));
        c.drawLine(Offset(x + 8, 46), Offset(x + 8, 98), _trazo(const Color(0xCCBFB3A0), .7));
      }
      final puerta = Path()
        ..moveTo(62, 98)
        ..lineTo(62, 66)
        ..arcToPoint(const Offset(88, 66), radius: const Radius.circular(13))
        ..lineTo(88, 98)
        ..close();
      c.drawPath(puerta, Paint()..color = const Color(0xFF6D4C41));
      c.drawPath(puerta, _trazo(const Color(0xFF3E2723), 1));
      c.drawLine(const Offset(75, 53), const Offset(75, 98), _trazo(const Color(0xFF3E2723), 1));
      c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(60, 48, 30, 6), const Radius.circular(1)), Paint()..color = const Color(0xFF2E7D32));
    });

/// Podio con trofeo dorado (Mis descubrimientos / logros).
void podio(Canvas c, Rect r) => _en(c, r, const Size(120, 120), () {
      c.drawOval(Rect.fromCenter(center: const Offset(60, 116), width: 112, height: 10), Paint()..color = _sombra);
      for (final b in const [Rect.fromLTWH(8, 80, 34, 34), Rect.fromLTWH(42, 66, 36, 48), Rect.fromLTWH(78, 88, 34, 26)]) {
        c.drawRect(b, _grad(const [Color(0xFF7E57C2), Color(0xFF4527A0)], b.top, b.bottom));
        c.drawRect(b, _trazo(const Color(0xFF311B92), 1));
      }
      for (final (n, x, y) in const [('2', 25.0, 102.0), ('1', 60.0, 94.0), ('3', 95.0, 107.0)]) {
        final tp = TextPainter(
          text: TextSpan(text: n, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 16, color: Color(0xFFFFD54F))),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(c, Offset(x - tp.width / 2, y - tp.height * 0.8));
      }
      const oro = [Color(0xFFB8860B), Color(0xFFFFE066), Color(0xFFFFF3B0), Color(0xFFC99700)];
      const paradasOro = [0.0, .35, .55, 1.0];
      final copa = Path()
        ..moveTo(44, 22)
        ..lineTo(76, 22)
        ..lineTo(76, 30)
        ..quadraticBezierTo(76, 52, 60, 54)
        ..quadraticBezierTo(44, 52, 44, 30)
        ..close();
      c.drawPath(copa, _gradH(oro, 44, 76, paradasOro));
      c.drawPath(copa, _trazo(const Color(0xFF8D6E00), 1.5));
      final asa = Paint()
        ..shader = ui.Gradient.linear(const Offset(32, 0), const Offset(88, 0), oro, paradasOro)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4;
      c.drawPath(
        Path()
          ..moveTo(44, 26)
          ..quadraticBezierTo(32, 26, 34, 36)
          ..quadraticBezierTo(36, 44, 46, 44),
        asa,
      );
      c.drawPath(
        Path()
          ..moveTo(76, 26)
          ..quadraticBezierTo(88, 26, 86, 36)
          ..quadraticBezierTo(84, 44, 74, 44),
        asa,
      );
      c.drawRect(const Rect.fromLTWH(56, 54, 8, 6), _gradH(oro, 56, 64, paradasOro));
      c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(50, 60, 20, 6), const Radius.circular(1)), Paint()..color = const Color(0xFF5D4037));
      c.drawPath(
        Path()
          ..moveTo(52, 26)
          ..quadraticBezierTo(54, 40, 58, 46),
        Paint()
          ..color = const Color(0xB3FFFFFF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      for (final (x, y, col) in const [
        (20.0, 16.0, Color(0xFFFF5252)),
        (96.0, 14.0, Color(0xFF40C4FF)),
        (30.0, 4.0, Color(0xFF69F0AE)),
        (86.0, 30.0, Color(0xFFFFD740)),
      ]) {
        c.drawRect(Rect.fromLTWH(x, y, 5, 3), Paint()..color = col);
      }
    });
