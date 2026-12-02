import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart' show Colors;

import 'base.dart';

/// Biología · Tema 4 · Misión 1: “La abeja polinizadora”.
/// La abeja toma polen de una flor y lo lleva a otra flor de la MISMA
/// especie: así la flor se poliniza y empieza a formar su fruto. Hay que
/// esquivar las nubes de insecticida.

class FlorJuego {
  FlorJuego(this.pos, this.especie);
  final Offset pos;
  final int especie;
  bool polinizada = false;
  double fruto = 0;
}

class NubeInsecticida {
  NubeInsecticida(this.pos, this.vel);
  Offset pos;
  Offset vel;
}

const especiesFlor = [
  ('rosa', Color(0xFFF06292)),
  ('amarilla', Color(0xFFFFD54F)),
  ('morada', Color(0xFF9575CD)),
];

class ModeloAbeja extends ModeloJuego {
  static const meta = 8, vidasMax = 3, duracion = 80.0;
  Offset abeja = const Offset(300, 170);
  Offset destino = const Offset(300, 170);
  final flores = <FlorJuego>[];
  final nubes = <NubeInsecticida>[];
  int? polenDe; // especie del polen que lleva
  FlorJuego? _origen;
  int vidas = vidasMax;
  double tiempo = 0, _golpe = 0;
  String? aviso;

  @override
  void reiniciar() {
    abeja = destino = const Offset(300, 170);
    polenDe = null;
    _origen = null;
    vidas = vidasMax;
    tiempo = _golpe = 0;
    aviso = null;
    flores
      ..clear()
      ..addAll([
        for (final (p, e) in const [
          (Offset(70, 280), 0),
          (Offset(180, 90), 1),
          (Offset(290, 285), 2),
          (Offset(400, 100), 0),
          (Offset(520, 270), 1),
          (Offset(560, 90), 2),
          (Offset(110, 170), 2),
          (Offset(460, 190), 0),
          (Offset(250, 190), 1),
        ])
          FlorJuego(p, e),
      ]);
    nubes
      ..clear()
      ..addAll([NubeInsecticida(const Offset(-40, 140), const Offset(38, 6))]);
  }

  void moverA(Offset p) => destino = Offset(p.dx.clamp(15, anchoJuego - 15), p.dy.clamp(25, altoJuego - 15));

  @override
  void paso(double dt) {
    tiempo += dt;
    if (_golpe > 0) _golpe -= dt;
    final d = destino - abeja;
    final v = 240 * dt;
    abeja = d.distance <= v ? destino : abeja + d / d.distance * v;
    // Más nubes con el tiempo
    if (nubes.length < 1 + (tiempo / 25).floor() && nubes.length < 4) {
      final y = 60 + azar.nextDouble() * 220;
      nubes.add(NubeInsecticida(Offset(azar.nextBool() ? -40 : anchoJuego + 40, y), Offset((azar.nextBool() ? 1 : -1) * (30 + azar.nextDouble() * 25), 0)));
    }
    for (final n in nubes) {
      n.pos += n.vel * dt;
      if (n.pos.dx < -60 && n.vel.dx < 0 || n.pos.dx > anchoJuego + 60 && n.vel.dx > 0) n.vel = Offset(-n.vel.dx, n.vel.dy);
      if (n.pos.dy < 40 || n.pos.dy > altoJuego - 30) n.vel = Offset(n.vel.dx, -n.vel.dy);
      if (_golpe <= 0 && (n.pos - abeja).distance < 40) {
        _golpe = 1.5;
        vidas--;
        errores++;
        aviso = '¡El insecticida daña a las abejas! Sin abejas, las flores no se polinizan.';
        efecto(abeja, const Color(0xFF8D6E63), '💨');
        if (vidas <= 0) return terminar(false);
        notifyListeners();
      }
    }
    for (final f in flores) {
      if (f.polinizada && f.fruto < 1) f.fruto = math.min(1, f.fruto + dt / 3);
      if ((f.pos - abeja).distance > 26) continue;
      if (polenDe == null) {
        if (!f.polinizada) {
          polenDe = f.especie;
          _origen = f;
          aviso = 'Tomaste polen de una flor ${especiesFlor[f.especie].$1}. Llévalo a OTRA flor ${especiesFlor[f.especie].$1}.';
          efecto(f.pos, especiesFlor[f.especie].$2, 'polen');
          notifyListeners();
        }
      } else if (f != _origen && !f.polinizada) {
        if (f.especie == polenDe) {
          f.polinizada = true;
          puntos++;
          polenDe = null;
          _origen = null;
          aviso = '¡Flor polinizada! Ahora su ovario se convertirá en fruto con semillas.';
          efecto(f.pos, const Color(0xFF66BB6A), '+1');
          if (puntos >= meta) return terminar(true);
          notifyListeners();
        } else if (aviso == null || !aviso!.startsWith('Ese polen')) {
          aviso = 'Ese polen es de una flor ${especiesFlor[polenDe!].$1}: solo sirve para flores de la misma especie.';
          notifyListeners();
        }
      }
    }
    // Si ya se polinizaron casi todas, las flores vuelven a abrir
    if (flores.where((f) => !f.polinizada).length < 3) {
      for (final f in flores) {
        if (f.fruto >= 1) {
          f.polinizada = false;
          f.fruto = 0;
        }
      }
    }
    if (tiempo >= duracion) terminar(puntos >= meta);
  }

  @override
  int get estrellas => errores == 0 ? 3 : (errores <= 1 ? 2 : 1);

  @override
  String get marcador =>
      '🌸 Polinizadas: $puntos/$meta\n${'❤️' * vidas}${'🤍' * (vidasMax - vidas)}\n⏱ ${math.max(0, duracion - tiempo).ceil()} s${polenDe != null ? '\nLlevas polen ${especiesFlor[polenDe!].$1}' : ''}';

  @override
  String get mensaje {
    if (terminado) {
      return gano
          ? '¡Polinizaste $meta flores! Las abejas ayudan a las plantas a reproducirse y a formar frutos.'
          : 'Inténtalo otra vez: lleva el polen a flores del mismo color y esquiva el insecticida.';
    }
    if (!jugando) return 'Eres una abeja 🐝. Toma polen de una flor y llévalo a otra flor del MISMO color. ¡Esquiva las nubes de insecticida!';
    return aviso ?? 'Vuela a una flor para tomar su polen.';
  }
}

List<Component> capasAbeja(ModeloAbeja m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xBBC8E6C9));
        c.drawRect(const Rect.fromLTWH(0, altoJuego - 24, anchoJuego, 24), Paint()..color = const Color(0xFF81C784));
        for (final f in m.flores) {
          // Tallo
          c.drawLine(
              f.pos + const Offset(0, 14),
              Offset(f.pos.dx, altoJuego - 10),
              Paint()
                ..color = const Color(0xFF558B2F)
                ..strokeWidth = 4);
          final color = especiesFlor[f.especie].$2;
          if (f.polinizada) {
            // El fruto crece
            c.drawCircle(f.pos, 8 + 12 * f.fruto, Paint()..color = Color.lerp(const Color(0xFF9CCC65), const Color(0xFFE53935), f.fruto)!);
            if (f.fruto < 0.4) {
              for (var k = 0; k < 5; k++) {
                final a = k / 5 * 2 * math.pi;
                c.drawCircle(f.pos + Offset(math.cos(a), math.sin(a)) * 14, 8 * (1 - f.fruto * 2.5), Paint()..color = color);
              }
            }
          } else {
            for (var k = 0; k < 6; k++) {
              final a = k / 6 * 2 * math.pi + math.sin(m.tiempo + f.pos.dx) * 0.1;
              c.drawCircle(f.pos + Offset(math.cos(a), math.sin(a)) * 13, 10, Paint()..color = color);
            }
            c.drawCircle(f.pos, 8, Paint()..color = const Color(0xFFFF8F00));
          }
        }
        for (final n in m.nubes) {
          for (var k = 0; k < 4; k++) {
            c.drawCircle(n.pos + Offset(k * 14.0 - 21, math.sin(m.tiempo * 2 + k) * 4), 18, Paint()..color = const Color(0xAA9E9E9E));
          }
          textoJuego(c, '☠ insecticida', n.pos + const Offset(0, 26), tam: 10, fondo: const Color(0x99000000));
        }
        // Abeja
        final a = m.abeja;
        final ala = math.sin(m.tiempo * 30) * 4;
        c.drawOval(Rect.fromCenter(center: a + Offset(-4, -12 - ala), width: 16, height: 12), Paint()..color = const Color(0xCCFFFFFF));
        c.drawOval(Rect.fromCenter(center: a + Offset(6, -12 + ala), width: 16, height: 12), Paint()..color = const Color(0xCCFFFFFF));
        c.drawOval(Rect.fromCenter(center: a, width: 32, height: 22), Paint()..color = const Color(0xFFFFC107));
        for (final dx in [-5.0, 4.0]) {
          c.drawRect(Rect.fromCenter(center: a + Offset(dx, 0), width: 4, height: 20), Paint()..color = Colors.black87);
        }
        c.drawCircle(a + const Offset(13, -2), 3, Paint()..color = Colors.black87);
        if (m.polenDe != null) {
          for (var k = 0; k < 4; k++) {
            c.drawCircle(a + Offset(-8 + k * 5.0, 12), 3, Paint()..color = especiesFlor[m.polenDe!].$2);
          }
        }
      }),
    ];
