import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart' show Colors;

import 'base.dart';

/// Biología · Tema 3 · Misión 1: laboratorio “El escáner nutricional”.
/// En una mesa de análisis hay un escáner, instrumentos y una pantalla con el
/// cuerpo humano. El alumno arrastra alimentos al escáner: al analizarlos
/// salen partículas de colores (sus nutrientes) que viajan a la pantalla y
/// muestran qué hace cada nutriente en el cuerpo.

class Nutriente {
  const Nutriente(this.nombre, this.simbolo, this.color, this.funcion, this.zona);
  final String nombre, simbolo, funcion;
  final Color color;

  /// Zona del cuerpo que se ilumina en la pantalla (0–1 dentro del cuerpo).
  final Rect zona;
}

const nutrientesEscaner = [
  Nutriente('Carbohidratos', '⚡', Color(0xFFFFA726), 'Proporcionan energía.', Rect.fromLTWH(0.1, 0.25, 0.8, 0.6)),
  Nutriente('Proteínas', '💪', Color(0xFFE57373), 'Construyen y reparan músculos.', Rect.fromLTWH(0.0, 0.3, 0.3, 0.3)),
  Nutriente('Grasas', '🔥', Color(0xFF9CCC65), 'Guardan energía de reserva.', Rect.fromLTWH(0.25, 0.5, 0.5, 0.15)),
  Nutriente('Vitaminas', '🛡️', Color(0xFFBA68C8), 'Protegen de enfermedades.', Rect.fromLTWH(0.0, 0.0, 1.0, 1.0)),
  Nutriente('Minerales', '🦴', Color(0xFF90A4AE), 'Fortalecen huesos, dientes y sangre.', Rect.fromLTWH(0.3, 0.7, 0.4, 0.3)),
  Nutriente('Fibra', '🌾', Color(0xFF8D6E63), 'Ayudan a la digestión.', Rect.fromLTWH(0.3, 0.45, 0.4, 0.2)),
  Nutriente('Agua', '💧', Color(0xFF4FC3F7), 'Hidrata a todas las células.', Rect.fromLTWH(0.05, 0.2, 0.9, 0.7)),
];

class AlimentoLab {
  const AlimentoLab(this.emoji, this.nombre, this.nutrientes);
  final String emoji, nombre;

  /// Índices de [nutrientesEscaner] que abundan en el alimento.
  final List<int> nutrientes;
}

const alimentosLab = [
  AlimentoLab('🍠', 'Camote', [0, 5, 3]),
  AlimentoLab('🌽', 'Elote', [0, 5]),
  AlimentoLab('🍞', 'Pan integral', [0, 5]),
  AlimentoLab('🍌', 'Plátano', [0, 4, 6]),
  AlimentoLab('🍚', 'Arroz', [0]),
  AlimentoLab('🍝', 'Pasta', [0]),
  AlimentoLab('🫘', 'Lentejas', [1, 5, 4]),
  AlimentoLab('🧀', 'Queso', [1, 4, 2]),
  AlimentoLab('🍗', 'Pollo', [1]),
  AlimentoLab('🐟', 'Atún', [1, 2]),
  AlimentoLab('🥚', 'Huevo', [1, 2]),
  AlimentoLab('🥜', 'Cacahuates', [2, 1]),
  AlimentoLab('🥑', 'Aguacate', [2, 5, 3]),
  AlimentoLab('🌰', 'Nueces', [2, 4]),
  AlimentoLab('🍐', 'Pera', [5, 3, 6]),
  AlimentoLab('🥭', 'Mango', [3, 0]),
  AlimentoLab('🍓', 'Fresas', [3, 6]),
  AlimentoLab('🥬', 'Espinaca', [4, 3, 5]),
  AlimentoLab('🥦', 'Brócoli', [3, 5, 4]),
  AlimentoLab('🥕', 'Zanahoria', [3, 5]),
  AlimentoLab('🥛', 'Leche', [4, 1, 6]),
  AlimentoLab('🥣', 'Yogur natural', [1, 4]),
  AlimentoLab('🍉', 'Sandía', [6, 3]),
  AlimentoLab('🥒', 'Pepino', [6, 5]),
];

class _Particula {
  _Particula(this.nutriente, this.desde, this.retraso);
  final int nutriente;
  final Offset desde;
  double retraso, t = 0;
}

class ModeloEscaner extends ModeloJuego {
  static const escaner = Rect.fromLTWH(70, 92, 150, 86);
  static const pantalla = Rect.fromLTWH(420, 16, 170, 220);
  static const minimoAlimentos = 8;

  final analizados = <int>{};
  final descubiertos = <int>{};
  final _particulas = <_Particula>[];
  int? arrastrado, ultimo, _analizando;
  Offset? posArrastre;
  double _escaneo = 0, tiempo = 0;
  final _brillo = List<double>.filled(nutrientesEscaner.length, 0);

  bool get listo => descubiertos.length == nutrientesEscaner.length && analizados.length >= minimoAlimentos;
  double brillo(int n) => _brillo[n];
  bool get escaneando => _analizando != null;
  double get progresoEscaneo => _escaneo;
  List<({Offset pos, Color color, String simbolo})> get particulas => [
        for (final p in _particulas)
          if (p.t > 0) (pos: _posParticula(p), color: nutrientesEscaner[p.nutriente].color, simbolo: nutrientesEscaner[p.nutriente].simbolo),
      ];

  /// Lugar de un alimento en la bandeja (dos filas abajo).
  static Offset lugar(int i) => Offset(30 + (i % 12) * 49.0, 268 + (i ~/ 12) * 50.0);

  @override
  void reiniciar() {
    analizados.clear();
    descubiertos.clear();
    _particulas.clear();
    arrastrado = ultimo = _analizando = null;
    posArrastre = null;
    _escaneo = tiempo = 0;
    _brillo.fillRange(0, _brillo.length, 0);
  }

  void tomar(Offset p) {
    if (!jugando || escaneando) return;
    if (arrastrado == null) {
      for (var i = 0; i < alimentosLab.length; i++) {
        if ((lugar(i) - p).distance < 24) {
          arrastrado = i;
          break;
        }
      }
    }
    if (arrastrado != null) posArrastre = p;
    notifyListeners();
  }

  /// Tocar un alimento (sin arrastrar) también lo manda al escáner.
  void tocarAlimento(Offset p) {
    if (!jugando || escaneando) return;
    for (var i = 0; i < alimentosLab.length; i++) {
      if ((lugar(i) - p).distance < 24) {
        analizar(i);
        notifyListeners();
        return;
      }
    }
  }

  void soltar() {
    final i = arrastrado;
    final p = posArrastre;
    arrastrado = null;
    posArrastre = null;
    if (i == null || p == null) return;
    if (escaner.inflate(20).contains(p)) analizar(i);
    notifyListeners();
  }

  /// Pone un alimento en el escáner (también lo usan las pruebas).
  void analizar(int i) {
    if (escaneando) return;
    _analizando = i;
    _escaneo = 0;
  }

  Offset _posParticula(_Particula p) {
    final k = Curves.easeInOut(p.t.clamp(0.0, 1.0));
    final destinoZona = nutrientesEscaner[p.nutriente].zona;
    final cuerpo = cajaCuerpo;
    final destino = Offset(cuerpo.left + destinoZona.center.dx * cuerpo.width, cuerpo.top + destinoZona.center.dy * cuerpo.height);
    final medio = Offset.lerp(p.desde, destino, 0.5)! - const Offset(0, 70);
    // Curva de Bézier cuadrática
    final a = Offset.lerp(p.desde, medio, k)!;
    final b = Offset.lerp(medio, destino, k)!;
    return Offset.lerp(a, b, k)!;
  }

  static Rect get cajaCuerpo => Rect.fromLTWH(pantalla.left + 35, pantalla.top + 22, pantalla.width - 70, pantalla.height - 40);

  @override
  void paso(double dt) {
    tiempo += dt;
    for (var n = 0; n < _brillo.length; n++) {
      if (_brillo[n] > 0) _brillo[n] = math.max(0, _brillo[n] - dt * 0.35);
    }
    final a = _analizando;
    if (a != null) {
      _escaneo += dt / 1.2;
      if (_escaneo >= 1) {
        _analizando = null;
        _escaneo = 0;
        analizados.add(a);
        ultimo = a;
        final al = alimentosLab[a];
        for (var k = 0; k < al.nutrientes.length; k++) {
          for (var j = 0; j < 4; j++) {
            _particulas.add(_Particula(al.nutrientes[k], escaner.center + Offset(j * 8.0 - 12, -10), k * 0.25 + j * 0.08));
          }
        }
        efecto(escaner.center, const Color(0xFF26C6DA), '¡Analizado!');
        notifyListeners();
      }
    }
    for (final p in [..._particulas]) {
      if (p.retraso > 0) {
        p.retraso -= dt;
        continue;
      }
      p.t += dt / 1.3;
      if (p.t >= 1) {
        _particulas.remove(p);
        _brillo[p.nutriente] = 1;
        if (descubiertos.add(p.nutriente)) {
          puntos++;
          efecto(_posParticula(p), nutrientesEscaner[p.nutriente].color, nutrientesEscaner[p.nutriente].nombre);
          notifyListeners();
        }
      }
    }
    if (listo && _particulas.isEmpty) terminar(true);
  }

  @override
  int get estrellas => 3;

  @override
  String get marcador {
    final filas = [
      for (var n = 0; n < nutrientesEscaner.length; n++)
        if (descubiertos.contains(n))
          '${nutrientesEscaner[n].simbolo} ${nutrientesEscaner[n].nombre}: ${nutrientesEscaner[n].funcion} '
              '(${[
            for (final i in analizados)
              if (alimentosLab[i].nutrientes.contains(n)) alimentosLab[i].nombre
          ].take(3).join(', ')})',
    ];
    return 'Nutrientes: ${descubiertos.length}/${nutrientesEscaner.length} · Alimentos: ${analizados.length}/$minimoAlimentos\n${filas.join('\n')}';
  }

  @override
  String get mensaje {
    if (terminado) return '¡Descubriste los 7 nutrientes y lo que hacen en tu cuerpo! Ningún alimento los tiene todos: hay que comer variado.';
    if (!jugando) return 'Arrastra alimentos al escáner nutricional. Verás sus nutrientes y qué hacen en tu cuerpo. ¡Descubre los 7!';
    if (escaneando) return '🔬 Analizando ${alimentosLab[_analizando!].nombre}…';
    final u = ultimo;
    if (u != null) {
      final al = alimentosLab[u];
      return '${al.emoji} ${al.nombre} tiene: ${[
        for (final n in al.nutrientes) '${nutrientesEscaner[n].nombre.toLowerCase()} (${nutrientesEscaner[n].funcion.toLowerCase().replaceAll('.', '')})'
      ].join(', ')}.';
    }
    return 'Arrastra un alimento de la bandeja al escáner.';
  }
}

List<Component> capasEscaner(ModeloEscaner m) => [
      CapaJuego((c) {
        const sc = ModeloEscaner.escaner;
        const pa = ModeloEscaner.pantalla;
        // Pared y mesa del laboratorio
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, 240), Paint()..color = const Color(0xEEE3F2FD));
        for (var y = 30.0; y < 240; y += 40) {
          c.drawLine(Offset(0, y), Offset(anchoJuego, y), Paint()..color = const Color(0x22000000));
        }
        c.drawRect(const Rect.fromLTWH(0, 200, anchoJuego, 40), Paint()..color = const Color(0xFF90A4AE));
        c.drawRect(const Rect.fromLTWH(0, 240, anchoJuego, altoJuego - 240), Paint()..color = const Color(0xEE546E7A));
        // Instrumentos: matraz, tubos de ensayo y microscopio
        c.drawPath(
            Path()
              ..moveTo(262, 200)
              ..lineTo(282, 150)
              ..lineTo(282, 125)
              ..lineTo(296, 125)
              ..lineTo(296, 150)
              ..lineTo(316, 200)
              ..close(),
            Paint()..color = const Color(0xAA80DEEA));
        c.drawRect(const Rect.fromLTWH(266, 180, 46, 20), Paint()..color = const Color(0xFF4DD0E1));
        for (var i = 0; i < 3; i++) {
          final x = 330.0 + i * 16;
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, 150, 10, 48), const Radius.circular(5)), Paint()..color = const Color(0xAAFFFFFF));
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, 175, 10, 23), const Radius.circular(5)),
              Paint()..color = [const Color(0xFFFF7043), const Color(0xFF66BB6A), const Color(0xFFAB47BC)][i]);
        }
        c.drawRect(const Rect.fromLTWH(326, 196, 54, 6), Paint()..color = const Color(0xFF6D4C41));
        // Escáner
        final escaneando = m.escaneando;
        c.drawRRect(RRect.fromRectAndRadius(sc.inflate(8), const Radius.circular(16)), Paint()..color = const Color(0xFF37474F));
        c.drawRRect(RRect.fromRectAndRadius(sc, const Radius.circular(10)), Paint()..color = escaneando ? const Color(0xFF004D40) : const Color(0xFF263238));
        textoJuego(c, 'ESCÁNER NUTRICIONAL', Offset(sc.center.dx, sc.top - 18), tam: 11, fondo: const Color(0xFF00838F));
        if (escaneando) {
          final y = sc.top + sc.height * (0.5 + 0.5 * math.sin(m.tiempo * 8));
          c.drawLine(
              Offset(sc.left + 6, y),
              Offset(sc.right - 6, y),
              Paint()
                ..color = const Color(0xFF64FFDA)
                ..strokeWidth = 3);
          c.drawRect(Rect.fromLTWH(sc.left + 8, sc.bottom - 10, (sc.width - 16) * m.progresoEscaneo, 5), Paint()..color = const Color(0xFF64FFDA));
        } else {
          textoJuego(c, 'Suelta aquí', sc.center, tam: 12, color: const Color(0xFF80CBC4));
        }
        // Pantalla del cuerpo humano
        c.drawRRect(RRect.fromRectAndRadius(pa.inflate(6), const Radius.circular(14)), Paint()..color = const Color(0xFF37474F));
        c.drawRRect(RRect.fromRectAndRadius(pa, const Radius.circular(10)), Paint()..color = const Color(0xFF0D1B2A));
        final b = ModeloEscaner.cajaCuerpo;
        final silueta = Paint()..color = const Color(0xFF1E88E5).withValues(alpha: 0.5);
        c.drawCircle(Offset(b.center.dx, b.top + b.height * 0.1), b.height * 0.09, silueta);
        c.drawRRect(
            RRect.fromRectAndRadius(Rect.fromLTWH(b.left + b.width * 0.25, b.top + b.height * 0.2, b.width * 0.5, b.height * 0.45), const Radius.circular(12)),
            silueta);
        for (final dx in [0.32, 0.56]) {
          c.drawRRect(
              RRect.fromRectAndRadius(Rect.fromLTWH(b.left + b.width * dx, b.top + b.height * 0.65, b.width * 0.12, b.height * 0.35), const Radius.circular(6)),
              silueta);
        }
        for (final dx in [0.08, 0.77]) {
          c.drawRRect(
              RRect.fromRectAndRadius(Rect.fromLTWH(b.left + b.width * dx, b.top + b.height * 0.22, b.width * 0.15, b.height * 0.38), const Radius.circular(6)),
              silueta);
        }
        var mayor = -1;
        for (var n = 0; n < nutrientesEscaner.length; n++) {
          final br = m.brillo(n);
          if (br <= 0) continue;
          if (mayor < 0 || br > m.brillo(mayor)) mayor = n;
          final z = nutrientesEscaner[n].zona;
          final r = Rect.fromLTWH(b.left + z.left * b.width, b.top + z.top * b.height, z.width * b.width, z.height * b.height);
          c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(10)), Paint()..color = nutrientesEscaner[n].color.withValues(alpha: 0.45 * br));
        }
        if (mayor >= 0) {
          final n = nutrientesEscaner[mayor];
          textoJuego(c, '${n.nombre}: ${n.funcion}', Offset(pa.center.dx, pa.bottom - 10),
              tam: 9, fondo: n.color.withValues(alpha: math.max(0.4, m.brillo(mayor))));
        }
        textoJuego(c, 'Tu cuerpo', Offset(pa.center.dx, pa.top + 8), tam: 10, color: const Color(0xFF80DEEA));
        // Partículas de nutrientes
        for (final p in m.particulas) {
          c.drawCircle(p.pos, 9, Paint()..color = p.color);
          emojiEn(c, p.simbolo, p.pos, 11);
        }
        // Bandeja de alimentos
        for (var i = 0; i < alimentosLab.length; i++) {
          if (i == m.arrastrado) continue;
          final p = ModeloEscaner.lugar(i);
          c.drawCircle(p, 22, Paint()..color = m.analizados.contains(i) ? const Color(0xFFB2DFDB) : Colors.white);
          emojiEn(c, alimentosLab[i].emoji, p, 26);
        }
        final pa2 = m.posArrastre;
        final ar = m.arrastrado;
        if (pa2 != null && ar != null) {
          c.drawCircle(pa2, 26, Paint()..color = const Color(0xCCFFFFFF));
          emojiEn(c, alimentosLab[ar].emoji, pa2, 32);
          textoJuego(c, alimentosLab[ar].nombre, pa2 + const Offset(0, 30), tam: 11, fondo: const Color(0xAA000000));
        }
        final u = m.ultimo;
        if (u != null && !m.escaneando) {
          emojiEn(c, alimentosLab[u].emoji, sc.center - const Offset(0, 4), 34);
          textoJuego(c, alimentosLab[u].nombre, Offset(sc.center.dx, sc.bottom + 14), tam: 11, fondo: const Color(0xCC00838F));
        }
        final a = m._analizando;
        if (a != null) emojiEn(c, alimentosLab[a].emoji, sc.center, 34);
      }),
    ];

/// Curva de suavizado sin depender de Flutter widgets.
class Curves {
  static double easeInOut(double x) => x < 0.5 ? 2 * x * x : 1 - math.pow(-2 * x + 2, 2) / 2;
}
