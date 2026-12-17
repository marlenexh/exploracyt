import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../ciencia/pinceles.dart';
import 'tema1/comunes.dart' show Reloj, linea, relleno;
import 'tema1/estilo_mundo.dart';
import 'temas/motor.dart' show dibujarEmoji;

/// Fondos animados del mundo de Biología: uno por tema, como en los demás mundos.
enum FondoBio { cuerpo, celulas, alimentacion, vida, biodiversidad }

EstiloMundo estiloBio(FondoBio f) {
  final (a, b, borde) = switch (f) {
    FondoBio.cuerpo => (const Color(0xFFFF8A80), const Color(0xFFE53935), const Color(0xFF8E1B1B)),
    FondoBio.celulas => (const Color(0xFF80CBC4), const Color(0xFF00897B), const Color(0xFF004D40)),
    FondoBio.alimentacion => (const Color(0xFFFFCC80), const Color(0xFFFB8C00), const Color(0xFFA84300)),
    FondoBio.vida => (const Color(0xFFAED581), const Color(0xFF7CB342), const Color(0xFF33691E)),
    FondoBio.biodiversidad => (const Color(0xFF81C784), const Color(0xFF2E7D32), const Color(0xFF123D16)),
  };
  return EstiloMundo(
    fondo: (_) => FondoBiologia(f),
    letrero: [a, b],
    bordeLetrero: borde,
    sombraLetrero: Color.lerp(borde, Colors.black, 0.4)!,
    textoLetrero: Colors.white,
  );
}

class FondoBiologia extends StatelessWidget {
  const FondoBiologia(this.tipo, {super.key});
  final FondoBio tipo;
  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: Reloj(builder: (_, t) => CustomPaint(painter: _Pintor(tipo, t), child: const SizedBox.expand())));
}

class _Pintor extends CustomPainter {
  _Pintor(this.tipo, this.t);
  final FondoBio tipo;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    final u = s.shortestSide / 100;
    switch (tipo) {
      case FondoBio.cuerpo:
        _cuerpo(c, s, u);
      case FondoBio.celulas:
        _celulas(c, s, u);
      case FondoBio.alimentacion:
        _alimentacion(c, s, u);
      case FondoBio.vida:
        _vida(c, s, u);
      case FondoBio.biodiversidad:
        _biodiversidad(c, s, u);
    }
  }

  /// Tema 1: el cuerpo por dentro. Vasos sanguíneos con glóbulos que viajan,
  /// un corazón que late y burbujas de aire.
  void _cuerpo(Canvas c, Size s, double u) {
    gradiente(c, s, const [Color(0xFFFFEBEE), Color(0xFFFFCDD2), Color(0xFFF8BBD0)]);
    for (var v = 0; v < 4; v++) {
      final y0 = s.height * (0.18 + v * 0.22);
      final camino = Path()..moveTo(-10 * u, y0);
      for (var x = 0.0; x <= s.width + 10 * u; x += 4 * u) {
        camino.lineTo(x, y0 + math.sin(x / s.width * math.pi * 2 + v) * 6 * u);
      }
      c.drawPath(camino, linea(const Color(0x33E57373), 9 * u));
      c.drawPath(camino, linea(const Color(0x22FFFFFF), 3 * u));
      for (var k = 0; k < 7; k++) {
        final f = ((t * 0.05 * (v.isEven ? 1 : 0.8)) + k / 7) % 1;
        final x = -10 * u + f * (s.width + 20 * u);
        final p = Offset(x, y0 + math.sin(x / s.width * math.pi * 2 + v) * 6 * u);
        final blanco = (k + v) % 6 == 0;
        if (blanco) {
          c.drawCircle(p, 2.4 * u, relleno(const Color(0xCCFFFFFF)));
          c.drawCircle(p, 2.4 * u, linea(const Color(0x88B39DDB), 0.4 * u));
          c.drawCircle(p + Offset(0.4 * u, 0), 1 * u, relleno(const Color(0x889575CD)));
        } else {
          c.save();
          c.translate(p.dx, p.dy);
          c.rotate(t * 0.6 + k);
          c.drawOval(Rect.fromCenter(center: Offset.zero, width: 4.4 * u, height: 3.2 * u), relleno(const Color(0xCCE53935)));
          c.drawOval(Rect.fromCenter(center: Offset.zero, width: 2 * u, height: 1.3 * u), relleno(const Color(0x66B71C1C)));
          c.restore();
        }
      }
    }
    // Corazón que late en una esquina.
    final late = 1 + 0.08 * math.pow(math.max(0, math.sin(t * 6)), 6);
    final cen = Offset(s.width * 0.9, s.height * 0.84);
    c.drawCircle(cen, 16 * u * late,
        Paint()..shader = RadialGradient(colors: const [Color(0x55FF5252), Color(0x00FF5252)]).createShader(Rect.fromCircle(center: cen, radius: 16 * u)));
    dibujarEmoji(c, '❤️', cen, 11 * u * late);
    // Burbujas de oxígeno.
    for (var k = 0; k < 9; k++) {
      final f = (t * 0.04 + k / 9) % 1;
      final p = Offset(s.width * ((k * 0.13 + 0.05) % 1) + math.sin(t + k) * 2 * u, s.height * (1.05 - f * 1.1));
      c.drawCircle(p, (1.2 + k % 3) * u, linea(Color.fromRGBO(144, 202, 249, 0.6 * (1 - f)), 0.4 * u));
      c.drawCircle(p, (1.2 + k % 3) * u, relleno(Color.fromRGBO(227, 242, 253, 0.3 * (1 - f))));
    }
  }

  /// Tema 2: vista por el microscopio, con células que flotan y se dividen.
  void _celulas(Canvas c, Size s, double u) {
    gradiente(c, s, const [Color(0xFF004D40), Color(0xFF00695C), Color(0xFF26A69A)]);
    final cen = Offset(s.width / 2, s.height / 2);
    final r = s.longestSide * 0.62;
    c.drawCircle(
        cen,
        r,
        Paint()
          ..shader = RadialGradient(colors: const [Color(0xFFB2EBF2), Color(0xFF4DD0E1), Color(0x0026A69A)], stops: const [0, 0.55, 1])
              .createShader(Rect.fromCircle(center: cen, radius: r)));
    for (var k = 0; k < 9; k++) {
      final base = Offset(s.width * ((k * 0.29 + 0.07) % 1), s.height * ((k * 0.43 + 0.12) % 1));
      final p = base + Offset(math.sin(t * 0.3 + k) * 4 * u, math.cos(t * 0.25 + k * 2) * 3 * u);
      final rad = (6 + (k % 3) * 3) * u;
      final vegetal = k % 3 == 0;
      if (vegetal) {
        final rr = RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: rad * 2.2, height: rad * 1.6), Radius.circular(1.2 * u));
        c.drawRRect(rr, relleno(const Color(0x66C5E1A5)));
        c.drawRRect(rr, linea(const Color(0x99558B2F), 0.8 * u));
        for (var j = 0; j < 4; j++) {
          c.drawOval(Rect.fromCenter(center: p + Offset((j - 1.5) * rad * 0.45, (j.isEven ? -1 : 1) * rad * 0.35), width: 1.8 * u, height: 1.1 * u),
              relleno(const Color(0xAA43A047)));
        }
      } else {
        final forma = Path();
        for (var a = 0.0; a <= math.pi * 2 + 0.01; a += math.pi / 16) {
          final rv = rad * (1 + 0.06 * math.sin(a * 3 + t + k));
          final q = p + Offset(math.cos(a) * rv, math.sin(a) * rv * 0.85);
          a == 0 ? forma.moveTo(q.dx, q.dy) : forma.lineTo(q.dx, q.dy);
        }
        c.drawPath(forma, relleno(const Color(0x55F8BBD0)));
        c.drawPath(forma, linea(const Color(0x88EC407A), 0.6 * u));
      }
      c.drawCircle(p + Offset(rad * 0.15, -rad * 0.1), rad * 0.3, relleno(vegetal ? const Color(0x887E57C2) : const Color(0x99AB47BC)));
      c.drawCircle(p + Offset(rad * 0.18, -rad * 0.12), rad * 0.1, relleno(const Color(0x664A148C)));
    }
    // Borde del ocular del microscopio.
    final aro = Paint()
      ..shader = RadialGradient(colors: const [Color(0x00000000), Color(0x00000000), Color(0x88002420)], stops: const [0, 0.7, 1])
          .createShader(Rect.fromCircle(center: cen, radius: s.longestSide * 0.7));
    c.drawRect(Offset.zero & s, aro);
  }

  /// Tema 3: cocina con mantel de cuadros, frutas y verduras que flotan y vapor.
  void _alimentacion(Canvas c, Size s, double u) {
    gradiente(c, s, const [Color(0xFFFFF8E1), Color(0xFFFFECB3)]);
    // Pared con azulejos suaves.
    final az = linea(const Color(0x22FB8C00), 0.4 * u);
    for (var x = 0.0; x < s.width; x += 10 * u) {
      c.drawLine(Offset(x, 0), Offset(x, s.height * 0.7), az);
    }
    for (var y = 0.0; y < s.height * 0.7; y += 10 * u) {
      c.drawLine(Offset(0, y), Offset(s.width, y), az);
    }
    // Repisa con frascos.
    repisa(c, s, u, 0.3, ['🫙', '🍯', '🫙', '🧂', '🫙'], color: const Color(0x55A1887F));
    // Mantel de cuadros.
    final top = s.height * 0.72;
    c.drawRect(Rect.fromLTWH(0, top, s.width, s.height - top), relleno(const Color(0xFFFFFFFF)));
    final cua = 6 * u;
    for (var y = top, f = 0; y < s.height; y += cua, f++) {
      for (var x = (f.isEven ? 0.0 : cua), k = 0; x < s.width; x += cua * 2, k++) {
        c.drawRect(Rect.fromLTWH(x, y, cua, cua), relleno(const Color(0x99EF5350)));
      }
    }
    c.drawRect(Rect.fromLTWH(0, top, s.width, 1.2 * u), relleno(const Color(0x33000000)));
    // Plato, olla y vapor.
    final plato = Offset(s.width * 0.14, top + 2 * u);
    c.drawOval(Rect.fromCenter(center: plato, width: 22 * u, height: 6 * u), relleno(const Color(0xFFECEFF1)));
    dibujarEmoji(c, '🥗', plato - Offset(0, 3 * u), 9 * u);
    final olla = Offset(s.width * 0.88, top - 2 * u);
    dibujarEmoji(c, '🍲', olla, 12 * u);
    vapor(c, u, t, olla.dx, olla.dy - 7 * u);
    // Frutas y verduras que flotan suavemente.
    const cosas = ['🍎', '🥕', '🌽', '🥑', '🍌', '🥦', '🍊', '🫘'];
    for (var k = 0; k < cosas.length; k++) {
      final p = Offset(s.width * (0.08 + k * 0.12), s.height * (0.48 + (k % 3) * 0.06) + math.sin(t * 1.2 + k) * 1.6 * u);
      c.save();
      c.translate(p.dx, p.dy);
      c.rotate(math.sin(t * 0.8 + k) * 0.15);
      dibujarEmoji(c, cosas[k], Offset.zero, 7 * u);
      c.restore();
    }
  }

  /// Tema 4: un prado con sol, colinas, flores que se mecen, abejas y mariposas.
  void _vida(Canvas c, Size s, double u) {
    gradiente(c, s, const [Color(0xFF81D4FA), Color(0xFFB3E5FC), Color(0xFFE1F5FE)]);
    final sol = Offset(s.width * 0.85, s.height * 0.17);
    c.drawCircle(sol, 22 * u,
        Paint()..shader = RadialGradient(colors: const [Color(0x66FFF59D), Color(0x00FFF59D)]).createShader(Rect.fromCircle(center: sol, radius: 22 * u)));
    for (var k = 0; k < 12; k++) {
      final a = k * math.pi / 6 + t * 0.2;
      c.drawLine(sol + Offset(math.cos(a), math.sin(a)) * 10 * u, sol + Offset(math.cos(a), math.sin(a)) * 14 * u, linea(const Color(0xAAFFD54F), 1 * u));
    }
    c.drawCircle(sol, 8 * u, relleno(const Color(0xFFFFD54F)));
    for (var k = 0; k < 3; k++) {
      final x = ((t * 0.015 + k * 0.37) % 1.3 - 0.15) * s.width;
      _nube(c, Offset(x, s.height * (0.12 + k * 0.07)), u * (1 + k * 0.2));
    }
    montes(c, s, u, const Color(0xFFA5D6A7), 0.62, 0.12);
    montes(c, s, u, const Color(0xFF81C784), 0.74, 0.08);
    c.drawRect(Rect.fromLTWH(0, s.height * 0.8, s.width, s.height * 0.2), relleno(const Color(0xFF66BB6A)));
    // Flores que se mecen con el viento.
    const colores = [Color(0xFFEF5350), Color(0xFFFFCA28), Color(0xFFAB47BC), Color(0xFF42A5F5), Color(0xFFFF7043)];
    for (var k = 0; k < 14; k++) {
      final base = Offset(s.width * (0.03 + k * 0.071), s.height * (0.9 + (k % 3) * 0.03));
      final alto = (8 + (k % 4) * 2) * u;
      final cab = base + Offset(math.sin(t * 1.5 + k) * 1.5 * u, -alto);
      c.drawPath(
          Path()
            ..moveTo(base.dx, base.dy)
            ..quadraticBezierTo(base.dx, base.dy - alto * 0.5, cab.dx, cab.dy),
          linea(const Color(0xFF2E7D32), 0.7 * u));
      for (var j = 0; j < 5; j++) {
        final a = j * math.pi * 2 / 5 + t * 0.3;
        c.drawCircle(cab + Offset(math.cos(a), math.sin(a)) * 1.6 * u, 1.3 * u, relleno(colores[k % colores.length]));
      }
      c.drawCircle(cab, 1 * u, relleno(const Color(0xFFFFF176)));
    }
    // Abejas y mariposas que vuelan.
    for (var k = 0; k < 4; k++) {
      final f = t * (0.18 + k * 0.03) + k * 1.7;
      final p = Offset(s.width * (0.5 + 0.4 * math.sin(f)), s.height * (0.45 + 0.12 * math.sin(f * 2.3 + k)));
      dibujarEmoji(c, k.isEven ? '🦋' : '🐝', p, 6 * u);
    }
  }

  /// Tema 5: paisaje megadiverso de montaña, selva, río y desierto.
  void _biodiversidad(Canvas c, Size s, double u) {
    gradiente(c, s, const [Color(0xFF4FC3F7), Color(0xFFB2EBF2), Color(0xFFE0F7FA)]);
    // Volcán con nieve.
    final v = Path()
      ..moveTo(s.width * 0.2, s.height * 0.6)
      ..lineTo(s.width * 0.38, s.height * 0.2)
      ..lineTo(s.width * 0.44, s.height * 0.2)
      ..lineTo(s.width * 0.64, s.height * 0.6)
      ..close();
    c.drawPath(v, relleno(const Color(0xFF8D9DB0)));
    c.drawPath(
        Path()
          ..moveTo(s.width * 0.33, s.height * 0.3)
          ..lineTo(s.width * 0.38, s.height * 0.2)
          ..lineTo(s.width * 0.44, s.height * 0.2)
          ..lineTo(s.width * 0.49, s.height * 0.3)
          ..lineTo(s.width * 0.44, s.height * 0.27)
          ..lineTo(s.width * 0.41, s.height * 0.31)
          ..lineTo(s.width * 0.37, s.height * 0.27)
          ..close(),
        relleno(Colors.white));
    for (var k = 0; k < 3; k++) {
      final x = ((t * 0.012 + k * 0.4) % 1.3 - 0.15) * s.width;
      _nube(c, Offset(x, s.height * (0.1 + k * 0.06)), u);
    }
    montes(c, s, u, const Color(0xFF66BB6A), 0.66, 0.1);
    // Selva a la izquierda.
    for (var k = 0; k < 9; k++) {
      final x = s.width * (k * 0.055), y = s.height * (0.7 + (k % 2) * 0.03);
      c.drawCircle(Offset(x, y), (7 + k % 3 * 2) * u, relleno(Color.lerp(const Color(0xFF1B5E20), const Color(0xFF388E3C), (k % 3) / 2)!));
    }
    // Desierto a la derecha, con cactus.
    final des = Path()..moveTo(s.width * 0.62, s.height);
    des.lineTo(s.width * 0.62, s.height * 0.76);
    des.quadraticBezierTo(s.width * 0.8, s.height * 0.68, s.width, s.height * 0.72);
    des.lineTo(s.width, s.height);
    des.close();
    c.drawPath(des, relleno(const Color(0xFFFFE082)));
    dibujarEmoji(c, '🌵', Offset(s.width * 0.78, s.height * 0.72), 9 * u);
    dibujarEmoji(c, '🌵', Offset(s.width * 0.93, s.height * 0.75), 7 * u);
    // Pradera y río con agua que corre.
    c.drawRect(Rect.fromLTWH(0, s.height * 0.8, s.width * 0.62, s.height * 0.2), relleno(const Color(0xFF7CB342)));
    final rio = Path()
      ..moveTo(s.width * 0.3, s.height * 0.8)
      ..quadraticBezierTo(s.width * 0.38, s.height * 0.9, s.width * 0.28, s.height)
      ..lineTo(s.width * 0.44, s.height)
      ..quadraticBezierTo(s.width * 0.5, s.height * 0.9, s.width * 0.38, s.height * 0.8)
      ..close();
    c.drawPath(rio, relleno(const Color(0xFF29B6F6)));
    for (var k = 0; k < 6; k++) {
      final f = (t * 0.25 + k / 6) % 1;
      final p = Offset(s.width * (0.34 + 0.02 * math.sin(f * 4 + k)), s.height * (0.8 + f * 0.2));
      c.drawLine(p, p + Offset(2.5 * u, 0), linea(const Color(0xAAE1F5FE), 0.5 * u));
    }
    // Animales de México.
    dibujarEmoji(c, '🐆', Offset(s.width * 0.12, s.height * 0.86), 8 * u);
    dibujarEmoji(c, '🦎', Offset(s.width * 0.53, s.height * 0.9), 6 * u);
    dibujarEmoji(c, '🦜', Offset(s.width * 0.08, s.height * 0.6 + math.sin(t * 2) * u), 6 * u);
    // Mariposas monarca y aves.
    for (var k = 0; k < 5; k++) {
      final f = t * (0.12 + k * 0.02) + k * 1.3;
      final p = Offset(((f * 0.15) % 1.2 - 0.1) * s.width, s.height * (0.35 + 0.08 * math.sin(f * 2 + k)));
      dibujarEmoji(c, k == 4 ? '🦅' : '🦋', p, (k == 4 ? 7 : 5) * u);
    }
  }

  void _nube(Canvas c, Offset p, double u) {
    final b = relleno(const Color(0xDDFFFFFF));
    c.drawCircle(p, 5 * u, b);
    c.drawCircle(p + Offset(5 * u, 1 * u), 4 * u, b);
    c.drawCircle(p + Offset(-5 * u, 1.5 * u), 3.5 * u, b);
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(p.dx - 8 * u, p.dy, 17 * u, 4 * u), Radius.circular(2 * u)), b);
  }

  @override
  bool shouldRepaint(_Pintor old) => old.t != t || old.tipo != tipo;
}
