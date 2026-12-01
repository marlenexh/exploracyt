import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart' show Colors;

import 'base.dart';

/// Biología · Tema 2 · “Zati en el mundo de las células”: juego de plataformas.
/// Zati corre y salta por el escenario. En el nivel 1 junta solo seres
/// UNICELULARES; en el nivel 2, solo PLURICELULARES. Si toma uno equivocado
/// pierde una vida. Los virus se vencen saltando sobre ellos.

class SerVivo {
  SerVivo(this.pos, this.emoji, this.nombre, this.unicelular);
  final Offset pos;
  final String emoji, nombre;
  final bool unicelular;
  bool tomado = false;
}

class VirusMalo {
  VirusMalo(this.x, this.y, this.desde, this.hasta);
  double x;
  final double y, desde, hasta;
  double dir = 1;
  bool vencido = false;
}

const _unicelulares = [
  ('🦠', 'Bacteria'),
  ('🫧', 'Ameba'),
  ('🔵', 'Paramecio'),
  ('🍞', 'Levadura'),
  ('🟢', 'Euglena'),
];
const _pluricelulares = [
  ('🐶', 'Perro'),
  ('🌳', 'Árbol'),
  ('🍄', 'Hongo'),
  ('🐟', 'Pez'),
  ('🦋', 'Mariposa'),
];

class ModeloPlataformaCelulas extends ModeloJuego {
  static const anchoMundo = 2400.0, suelo = 310.0, vidasMax = 3;
  static const ancho = 26.0, alto = 32.0;

  int nivel = 0, vidas = vidasMax;

  /// Seres correctos que se juntaron en el nivel (se necesitan [necesarios]).
  int correctosNivel = 0;
  static const necesarios = 4;
  Offset zati = const Offset(60, suelo - alto / 2);
  double vx = 0, vy = 0, camara = 0, tiempo = 0, _golpe = 0;
  bool enSuelo = true, izq = false, der = false;
  bool _saltoTeclado = false;
  final seres = <SerVivo>[];
  final virus = <VirusMalo>[];
  String? aviso;

  /// Plataformas (rectángulos del mundo). Se pisan desde arriba.
  static const plataformas = [
    Rect.fromLTWH(260, 230, 140, 16),
    Rect.fromLTWH(480, 180, 120, 16),
    Rect.fromLTWH(700, 240, 150, 16),
    Rect.fromLTWH(930, 170, 130, 16),
    Rect.fromLTWH(1150, 225, 160, 16),
    Rect.fromLTWH(1400, 160, 120, 16),
    Rect.fromLTWH(1620, 230, 150, 16),
    Rect.fromLTWH(1850, 180, 130, 16),
    Rect.fromLTWH(2070, 235, 120, 16),
  ];
  static const meta = 2300.0;

  bool get buscaUnicelulares => nivel == 0;

  @override
  void reiniciar() {
    nivel = 0;
    vidas = vidasMax;
    _armarNivel();
  }

  void _armarNivel() {
    zati = const Offset(60, suelo - alto / 2);
    vx = vy = camara = tiempo = _golpe = 0;
    enSuelo = true;
    aviso = null;
    correctosNivel = 0;
    seres.clear();
    virus.clear();
    // Seres sobre plataformas y en el suelo, mezclando los dos tipos.
    final rnd = math.Random(11 + nivel);
    for (var i = 0; i < plataformas.length; i++) {
      final p = plataformas[i];
      final uni = (i + nivel).isEven;
      final lista = uni ? _unicelulares : _pluricelulares;
      final (e, n) = lista[rnd.nextInt(lista.length)];
      seres.add(SerVivo(Offset(p.center.dx, p.top - 26), e, n, uni));
      final (e2, n2) = (uni ? _pluricelulares : _unicelulares)[rnd.nextInt(5)];
      seres.add(SerVivo(Offset(p.left - 50, suelo - 22), e2, n2, !uni));
    }
    for (final x in [560.0, 1260.0, 1960.0]) {
      virus.add(VirusMalo(x, suelo - 14, x - 90, x + 90));
    }
  }

  /// Teclado: dirección de las flechas (arriba = saltar).
  void flechas(Offset d) {
    izq = d.dx < 0;
    der = d.dx > 0;
    if (d.dy < 0 && !_saltoTeclado) saltar();
    _saltoTeclado = d.dy < 0;
  }

  void saltar() {
    if (jugando && enSuelo) {
      vy = -460;
      enSuelo = false;
    }
  }

  void _perderVida(String porque) {
    if (_golpe > 0) return;
    vidas--;
    errores++;
    _golpe = 1.2;
    aviso = porque;
    efecto(zati - Offset(camara, 0), const Color(0xFFE53935), '💔');
    if (vidas <= 0) {
      terminar(false);
    } else {
      notifyListeners();
    }
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (_golpe > 0) _golpe -= dt;
    // Movimiento horizontal
    final dir = (der ? 1 : 0) - (izq ? 1 : 0);
    vx = dir * 190.0;
    // Gravedad
    vy += 1100 * dt;
    final antes = zati;
    var nx = (zati.dx + vx * dt).clamp(ancho / 2, anchoMundo - ancho / 2);
    var ny = zati.dy + vy * dt;
    enSuelo = false;
    // Suelo
    if (ny + alto / 2 >= suelo) {
      ny = suelo - alto / 2;
      vy = 0;
      enSuelo = true;
    }
    // Plataformas (solo desde arriba)
    for (final p in plataformas) {
      final pies0 = antes.dy + alto / 2, pies1 = ny + alto / 2;
      if (vy >= 0 && pies0 <= p.top + 1 && pies1 >= p.top && nx + ancho / 2 > p.left && nx - ancho / 2 < p.right) {
        ny = p.top - alto / 2;
        vy = 0;
        enSuelo = true;
      }
    }
    zati = Offset(nx.toDouble(), ny);
    camara = (zati.dx - 200).clamp(0.0, anchoMundo - anchoJuego);
    final caja = Rect.fromCenter(center: zati, width: ancho, height: alto);
    // Seres vivos
    for (final s in seres) {
      if (s.tomado || (s.pos - zati).distance > 30) continue;
      s.tomado = true;
      if (s.unicelular == buscaUnicelulares) {
        puntos++;
        correctosNivel++;
        aviso = null;
        efecto(s.pos - Offset(camara, 0), const Color(0xFF66BB6A), '+1 ${s.nombre}');
      } else {
        _perderVida(
            '${s.emoji} ${s.nombre} es ${s.unicelular ? 'unicelular' : 'pluricelular'}. ¡Busca ${buscaUnicelulares ? 'unicelulares' : 'pluricelulares'}!');
        if (terminado) return;
      }
      notifyListeners();
    }
    // Virus
    for (final v in virus) {
      if (v.vencido) continue;
      v.x += v.dir * 60 * dt;
      if (v.x < v.desde || v.x > v.hasta) v.dir = -v.dir;
      final r = Rect.fromCenter(center: Offset(v.x, v.y), width: 26, height: 26);
      if (!r.overlaps(caja)) continue;
      if (vy > 0 && antes.dy + alto / 2 <= r.top + 8) {
        v.vencido = true;
        vy = -320;
        puntos++;
        efecto(Offset(v.x - camara, v.y), const Color(0xFFFFC107), '¡Pum!');
        notifyListeners();
      } else {
        _perderVida('¡Un virus! Salta encima de él para vencerlo.');
        if (terminado) return;
      }
    }
    // Meta
    if (zati.dx >= meta && correctosNivel < necesarios) {
      zati = Offset(meta - 4, zati.dy);
      if (aviso == null || !aviso!.startsWith('Te faltan')) {
        aviso = 'Te faltan ${necesarios - correctosNivel} ${buscaUnicelulares ? 'unicelulares' : 'pluricelulares'} para pasar. ¡Regresa a buscarlos!';
        notifyListeners();
      }
      return;
    }
    if (zati.dx >= meta) {
      if (nivel == 0) {
        nivel = 1;
        _armarNivel();
        aviso = '¡Nivel 2! Ahora junta seres PLURICELULARES.';
        notifyListeners();
      } else {
        terminar(true);
      }
    }
  }

  @override
  int get estrellas => errores == 0 ? 3 : (errores <= 2 ? 2 : 1);

  @override
  String get marcador =>
      'Nivel ${nivel + 1} de 2\n${'❤️' * vidas}${'🤍' * (vidasMax - vidas)}\n⭐ $puntos\nBusca: ${buscaUnicelulares ? '🦠 unicelulares' : '🌳 pluricelulares'} ($correctosNivel/$necesarios)';

  @override
  String get mensaje {
    if (terminado) {
      return gano
          ? '¡Llegaste a la meta! Los unicelulares tienen una sola célula; los pluricelulares, muchísimas.'
          : 'Te quedaste sin vidas. ¡Inténtalo otra vez!';
    }
    if (!jugando) {
      return 'Ayuda a Zati a cruzar el mundo de las células. Nivel 1: junta seres UNICELULARES. Nivel 2: PLURICELULARES. ¡Salta sobre los virus!';
    }
    return aviso ??
        (buscaUnicelulares ? 'Junta seres de UNA sola célula (unicelulares) y llega a la bandera.' : 'Ahora junta seres de MUCHAS células (pluricelulares).');
  }
}

List<Component> capasPlataformaCelulas(ModeloPlataformaCelulas m) => [
      CapaJuego((c) {
        // Cielo y colinas que se mueven más lento (profundidad)
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xCCB3E5FC));
        for (var i = 0; i < 6; i++) {
          final x = (i * 260.0 - m.camara * 0.3) % (anchoJuego + 260) - 130;
          c.drawCircle(Offset(x, ModeloPlataformaCelulas.suelo + 40), 120, Paint()..color = const Color(0xFFA5D6A7));
        }
        c.save();
        c.translate(-m.camara, 0);
        // Suelo
        c.drawRect(const Rect.fromLTWH(0, ModeloPlataformaCelulas.suelo, ModeloPlataformaCelulas.anchoMundo, 60), Paint()..color = const Color(0xFF8D6E63));
        c.drawRect(const Rect.fromLTWH(0, ModeloPlataformaCelulas.suelo, ModeloPlataformaCelulas.anchoMundo, 8), Paint()..color = const Color(0xFF66BB6A));
        // Plataformas (bloques de células)
        for (final p in ModeloPlataformaCelulas.plataformas) {
          c.drawRRect(RRect.fromRectAndRadius(p, const Radius.circular(6)), Paint()..color = const Color(0xFFCE93D8));
          for (var x = p.left + 10; x < p.right; x += 20) {
            c.drawCircle(Offset(x, p.center.dy), 3, Paint()..color = const Color(0xFF7B1FA2));
          }
        }
        // Meta
        const mx = ModeloPlataformaCelulas.meta;
        c.drawRect(const Rect.fromLTWH(mx, ModeloPlataformaCelulas.suelo - 120, 5, 120), Paint()..color = const Color(0xFF5D4037));
        final ondea = math.sin(m.tiempo * 5) * 4;
        c.drawPath(
            Path()
              ..moveTo(mx + 5, ModeloPlataformaCelulas.suelo - 120)
              ..lineTo(mx + 48, ModeloPlataformaCelulas.suelo - 106 + ondea)
              ..lineTo(mx + 5, ModeloPlataformaCelulas.suelo - 92)
              ..close(),
            Paint()..color = const Color(0xFFFF7043));
        textoJuego(c, 'META', const Offset(mx + 2, ModeloPlataformaCelulas.suelo - 135), fondo: const Color(0xAA000000));
        // Seres vivos
        for (final s in m.seres) {
          if (s.tomado) continue;
          final y = s.pos.dy + math.sin(m.tiempo * 3 + s.pos.dx) * 3;
          emojiEn(c, s.emoji, Offset(s.pos.dx, y), 28);
          textoJuego(c, s.nombre, Offset(s.pos.dx, y + 22), tam: 10, fondo: const Color(0x99000000));
        }
        // Virus
        for (final v in m.virus) {
          if (v.vencido) continue;
          final pico = Paint()
            ..color = const Color(0xFF2E7D32)
            ..strokeWidth = 3;
          for (var k = 0; k < 8; k++) {
            final a = k * math.pi / 4 + m.tiempo * 3;
            c.drawLine(Offset(v.x, v.y) + Offset(math.cos(a), math.sin(a)) * 10, Offset(v.x, v.y) + Offset(math.cos(a), math.sin(a)) * 16, pico);
          }
          c.drawCircle(Offset(v.x, v.y), 11, Paint()..color = const Color(0xFF7CB342));
          c.drawCircle(Offset(v.x - 3, v.y - 2), 2.5, Paint()..color = Colors.black87);
          c.drawCircle(Offset(v.x + 3, v.y - 2), 2.5, Paint()..color = Colors.black87);
        }
        // Zati (una célula con patas)
        final z = m.zati;
        if (m.terminado || (m._golpe <= 0 || (m.tiempo * 10).floor().isEven)) {
          final paso = m.enSuelo && m.vx != 0 ? math.sin(m.tiempo * 18) * 4 : 0.0;
          final patas = Paint()
            ..color = const Color(0xFF6D4C41)
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round;
          c.drawLine(z + const Offset(-6, 10), z + Offset(-6 + paso, 17), patas);
          c.drawLine(z + const Offset(6, 10), z + Offset(6 - paso, 17), patas);
          c.drawOval(Rect.fromCenter(center: z - const Offset(0, 2), width: 30, height: 28), Paint()..color = const Color(0xFFFFB74D));
          c.drawOval(
              Rect.fromCenter(center: z - const Offset(0, 2), width: 30, height: 28),
              Paint()
                ..color = const Color(0xFFE65100)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2);
          final mira = m.izq ? -3.0 : 3.0;
          c.drawCircle(z + Offset(-5 + mira, -5), 3, Paint()..color = Colors.black87);
          c.drawCircle(z + Offset(5 + mira, -5), 3, Paint()..color = Colors.black87);
          c.drawArc(
              Rect.fromCenter(center: z + const Offset(0, 2), width: 12, height: 8),
              0.2,
              2.7,
              false,
              Paint()
                ..color = Colors.black87
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2);
        }
        c.restore();
        textoJuego(c, m.buscaUnicelulares ? 'Busca: UNICELULARES' : 'Busca: PLURICELULARES', const Offset(anchoJuego / 2, 62),
            tam: 14, fondo: m.buscaUnicelulares ? const Color(0xCC8E24AA) : const Color(0xCC2E7D32));
      }),
    ];
