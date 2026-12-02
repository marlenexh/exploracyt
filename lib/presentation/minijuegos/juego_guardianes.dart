import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart' show Colors;

import 'base.dart';

/// Biología · Tema 4 · Misión 4: “Guardianes del ajolote”.
/// En los canales de Xochimilco llegan amenazas (basura, peces invasores,
/// redes y aceite). Toca cada amenaza antes de que alcance a los ajolotes:
/// cada toque es una acción para cuidar a los seres vivos.

class Amenaza {
  Amenaza(this.tipo, this.pos, this.vel);
  final int tipo;
  Offset pos;
  final Offset vel;
}

/// (emoji, nombre, acción que la resuelve)
const tiposAmenaza = [
  ('🥤', 'Basura', 'Recoger la basura y no tirarla en ríos y lagos.'),
  ('🐟', 'Pez invasor', 'No soltar peces de otros lugares: compiten con el ajolote.'),
  ('🕸️', 'Red de pesca', 'Denunciar la pesca ilegal.'),
  ('🛢️', 'Aceite', 'No tirar aceite al drenaje: contamina el agua.'),
];

class ModeloGuardianes extends ModeloJuego {
  static const meta = 15, duracion = 60.0;
  final amenazas = <Amenaza>[];
  final ajolotes = const [Offset(150, 200), Offset(300, 250), Offset(450, 190), Offset(380, 120)];
  double salud = 100, tiempo = 0, _proxima = 0;
  String? accion;

  @override
  void reiniciar() {
    amenazas.clear();
    salud = 100;
    tiempo = 0;
    _proxima = 0.5;
    accion = null;
  }

  void tocar(Offset p) {
    if (!jugando) return;
    Amenaza? cerca;
    var d = 40.0;
    for (final a in amenazas) {
      final dd = (a.pos - p).distance;
      if (dd < d) {
        d = dd;
        cerca = a;
      }
    }
    if (cerca == null) return;
    amenazas.remove(cerca);
    puntos++;
    accion = tiposAmenaza[cerca.tipo].$3;
    efecto(cerca.pos, const Color(0xFF66BB6A), '¡Bien!');
    if (puntos >= meta) terminar(true);
    notifyListeners();
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    _proxima -= dt;
    if (_proxima <= 0) {
      final lado = azar.nextInt(4);
      final inicio = switch (lado) {
        0 => Offset(-20, 60 + azar.nextDouble() * 230),
        1 => Offset(anchoJuego + 20, 60 + azar.nextDouble() * 230),
        2 => Offset(40 + azar.nextDouble() * 520, -20),
        _ => Offset(40 + azar.nextDouble() * 520, altoJuego + 20),
      };
      final objetivo = ajolotes[azar.nextInt(ajolotes.length)];
      final dir = objetivo - inicio;
      final rapidez = 28 + math.min(tiempo, 50) * 0.9;
      amenazas.add(Amenaza(azar.nextInt(tiposAmenaza.length), inicio, dir / dir.distance * rapidez));
      _proxima = math.max(0.9, 2.2 - tiempo * 0.025);
    }
    for (final a in [...amenazas]) {
      a.pos += a.vel * dt;
      for (final j in ajolotes) {
        if ((a.pos - j).distance < 26) {
          amenazas.remove(a);
          salud -= 12;
          errores++;
          accion = '¡${tiposAmenaza[a.tipo].$2} llegó al ajolote! ${tiposAmenaza[a.tipo].$3}';
          efecto(j, const Color(0xFFE53935), '💔');
          if (salud <= 0) return terminar(false);
          notifyListeners();
          break;
        }
      }
    }
    if (tiempo >= duracion) terminar(salud > 0 && puntos >= meta ~/ 2);
  }

  @override
  int get estrellas => errores == 0 ? 3 : (errores <= 2 ? 2 : 1);

  @override
  String get marcador => '🛡️ Amenazas detenidas: $puntos/$meta\n💚 Salud del lago: ${salud.round()}%\n⏱ ${math.max(0, duracion - tiempo).ceil()} s';

  @override
  String get mensaje {
    if (terminado) {
      return gano ? '¡Protegiste a los ajolotes! Cuidar su hogar evita que se extingan.' : 'El lago se dañó mucho. ¡Inténtalo otra vez!';
    }
    if (!jugando) return 'El ajolote vive solo en Xochimilco y está en peligro de extinción. Toca las amenazas antes de que lleguen a los ajolotes.';
    return accion ?? 'Toca la basura, las redes, el aceite y los peces invasores.';
  }
}

List<Component> capasGuardianes(ModeloGuardianes m) => [
      CapaJuego((c) {
        final sucio = (100 - m.salud) / 100;
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = Color.lerp(const Color(0xDD4FC3F7), const Color(0xDD6D8B74), sucio)!);
        // Chinampas en las orillas
        for (final r in const [Rect.fromLTWH(0, 0, anchoJuego, 30), Rect.fromLTWH(0, altoJuego - 30, anchoJuego, 30)]) {
          c.drawRect(r, Paint()..color = const Color(0xFF7CB342));
        }
        for (var i = 0; i < 10; i++) {
          emojiEn(c, i.isEven ? '🌿' : '🌸', Offset(30 + i * 60.0, i.isEven ? 16 : altoJuego - 14), 20);
        }
        for (final j in m.ajolotes) {
          final p = j + Offset(math.sin(m.tiempo * 2 + j.dx) * 6, 0);
          c.drawOval(Rect.fromCenter(center: p, width: 44, height: 20), Paint()..color = const Color(0xFFF8BBD0));
          c.drawCircle(p + const Offset(-20, 0), 11, Paint()..color = const Color(0xFFF8BBD0));
          for (final dy in [-8.0, 0.0, 8.0]) {
            c.drawLine(
                p + Offset(-28, dy),
                p + Offset(-36, dy * 1.4),
                Paint()
                  ..color = const Color(0xFFEC407A)
                  ..strokeWidth = 3);
          }
          c.drawCircle(p + const Offset(-24, -3), 2, Paint()..color = Colors.black87);
        }
        for (final a in m.amenazas) {
          if (a.tipo == 3) {
            c.drawOval(Rect.fromCenter(center: a.pos, width: 46, height: 24), Paint()..color = const Color(0xCC212121));
          }
          emojiEn(c, tiposAmenaza[a.tipo].$1, a.pos, 30);
        }
      }),
    ];
