import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';
import 'q3_comun.dart';

/// Química · Tema 4 · Misión 1: la cocción de los alimentos (qué pasa al
/// cocinar, el calor y la temperatura, métodos, cambios físicos y químicos,
/// factores), el laboratorio «Experimentando con el calor» y mini-juegos.

// ===========================================================================
// Dibujos de cocina
// ===========================================================================

Paint _p(Color c) => Paint()..color = c;

/// Olla con agua; [hervor] 0..1 hace burbujas y vapor.
void olla(Canvas c, Offset base, double ancho, double t, {double hervor = 0, Color agua = const Color(0xFF4FC3F7), bool tapa = false}) {
  final cuerpo = Rect.fromLTWH(base.dx - ancho / 2, base.dy - ancho * 0.55, ancho, ancho * 0.55);
  c.drawRRect(RRect.fromRectAndCorners(cuerpo, bottomLeft: const Radius.circular(12), bottomRight: const Radius.circular(12)), _p(const Color(0xFF78909C)));
  c.drawRect(Rect.fromLTWH(cuerpo.left + 6, cuerpo.top + 8, cuerpo.width - 12, 12), _p(agua));
  for (final dx in [-1.0, 1.0]) {
    c.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(base.dx + dx * (ancho / 2 + 8), cuerpo.top + 14), width: 18, height: 8), const Radius.circular(4)),
        _p(const Color(0xFF546E7A)));
  }
  if (tapa) {
    c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(cuerpo.left - 4, cuerpo.top - 8, cuerpo.width + 8, 10), const Radius.circular(5)), _p(const Color(0xFF607D8B)));
    c.drawCircle(Offset(base.dx, cuerpo.top - 12), 5, _p(const Color(0xFF455A64)));
  }
  if (hervor > 0) {
    final n = (hervor * 10).round();
    for (var k = 0; k < n; k++) {
      final x = cuerpo.left + 14 + (k * 37 % (cuerpo.width - 28));
      c.drawCircle(
          Offset(x, cuerpo.top + 14 - ((t * 20 + k * 5) % 6)),
          3 + k % 2 * 1.5,
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5);
    }
    for (var k = 0; k < (hervor * 6).round(); k++) {
      final f = (t * 0.5 + k / 6) % 1;
      c.drawCircle(Offset(cuerpo.left + 15 + k * cuerpo.width / 6 + math.sin(t * 2 + k) * 6, cuerpo.top - (tapa ? 14 : 0) - f * 60), 5 + f * 8,
          _p(Color.fromRGBO(255, 255, 255, 0.6 * hervor * (1 - f))));
    }
  }
}

/// Rebanada de pan de caja que se tuesta.
void rebanada(Canvas c, Offset base, double tam, double u) {
  final r = Rect.fromLTWH(base.dx - tam / 2, base.dy - tam, tam, tam);
  final borde = Color.lerp(const Color(0xFFD7A15A), const Color(0xFF4E342E), u)!;
  final miga = Color.lerp(const Color(0xFFFFF3D6), const Color(0xFFB0703A), u)!;
  c.drawRRect(
      RRect.fromRectAndCorners(r,
          topLeft: Radius.circular(tam * 0.3),
          topRight: Radius.circular(tam * 0.3),
          bottomLeft: const Radius.circular(6),
          bottomRight: const Radius.circular(6)),
      _p(borde));
  c.drawRRect(
      RRect.fromRectAndCorners(r.deflate(tam * 0.08),
          topLeft: Radius.circular(tam * 0.25),
          topRight: Radius.circular(tam * 0.25),
          bottomLeft: const Radius.circular(4),
          bottomRight: const Radius.circular(4)),
      _p(miga));
}

/// Azúcar: granitos blancos (u = 0) que se funden en caramelo ámbar (u = 1).
void azucar(Canvas c, Offset base, double tam, double u) {
  if (u > 0.2) charco(c, base, tam * 1.6, Color.lerp(const Color(0xFFFFF8E1), const Color(0xFFB5651D), (u - 0.2) / 0.8)!);
  if (u < 0.6) {
    for (var k = 0; k < 26; k++) {
      final x = base.dx - tam * 0.5 + (k * 13 % tam.round());
      final y = base.dy - 4 - (k * 7 % (tam * 0.35).round()) * (1 - u);
      c.drawRect(Rect.fromCenter(center: Offset(x, y), width: 5 * (1 - u), height: 5 * (1 - u)), _p(Colors.white));
    }
  }
}

/// Dibuja un ingrediente de la cocina con transformación [u].
void ingrediente(Canvas c, String clave, Offset base, double tam, double u, double t) {
  switch (clave) {
    case 'mantequilla':
      bloqueQueSeDerrite(c, base, tam, u, const Color(0xFFFFE082), alto: 0.55);
    case 'chocolate':
      bloqueQueSeDerrite(c, base, tam, u, const Color(0xFF6D4C41), cuadros: true, alto: 0.5);
    case 'agua':
      olla(c, base, tam * 1.5, t, hervor: u);
    case 'huevo':
      huevo(c, base.translate(0, -tam * 0.25), tam, u);
    case 'pan':
      rebanada(c, base, tam, u);
    case 'azucar':
      azucar(c, base, tam, u);
    case 'papa':
      final color = Color.lerp(const Color(0xFFF5E6B8), const Color(0xFFFFD54F), math.min(1, u))!;
      c.drawOval(Rect.fromCenter(center: base.translate(0, -tam * 0.3), width: tam, height: tam * 0.6),
          _p(u > 1 ? Color.lerp(color, const Color(0xFF3E2723), math.min(1, u - 1))! : color));
  }
}

// ===========================================================================
// Paso 1: ¿Qué sucede cuando cocinamos? · ¿Qué es la cocción? · Calor y temperatura
// ===========================================================================

class ParteCoccion {
  const ParteCoccion(this.titulo, this.accion, this.antes, this.despues);
  final String titulo, accion, antes, despues;
}

const partesCoccion = [
  ParteCoccion('¿Qué sucede al cocinar?', '🔥 Cocinar el huevo', 'Observa este huevo crudo. Presiona «Cocinar el huevo» y fíjate qué cambia.',
      'Al cocinar, cambian el color, la textura, el olor y el sabor de los alimentos. Además, se vuelven más fáciles de masticar y digerir.'),
  ParteCoccion(
      '¿Qué es la cocción?',
      '🔥 Aplicar calor',
      'La cocción es aplicar calor a un alimento durante un tiempo para transformarlo. Mira los microbios del pollo crudo y presiona «Aplicar calor».',
      '¡El calor eliminó a casi todos los microbios! Cocinar bien la carne, el pollo y el huevo nos protege de enfermedades.'),
  ParteCoccion(
      'El calor y la temperatura',
      '🎚️ Mueve la flama',
      'El CALOR es energía que pasa de lo caliente a lo frío: de la flama a la olla y al alimento. La TEMPERATURA indica qué tan caliente está algo y se mide en °C con un termómetro. Mueve la barra.',
      'Más calor → las partículas se mueven más rápido y la temperatura sube. El agua no pasa de 100 °C mientras hierve.'),
];

class ExplicaCoccion extends StatefulWidget {
  const ExplicaCoccion({super.key, required this.actividad, this.color = const Color(0xFFFB8C00)});
  final String actividad;
  final Color color;
  @override
  State<ExplicaCoccion> createState() => ExplicaCoccionState();
}

class ExplicaCoccionState extends State<ExplicaCoccion> with SingleTickerProviderStateMixin {
  int parte = 0;
  final vistas = <int>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..addListener(() => setState(() {}));
  double flama = 0;
  bool _fin = false;

  bool get listo => vistas.length == partesCoccion.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void ir(int i) {
    setState(() {
      parte = i;
      flama = 0;
    });
    anim.value = 0;
  }

  Future<void> actuar() async {
    HapticFeedback.lightImpact();
    await anim.forward(from: 0);
    if (mounted) setState(() => vistas.add(parte));
  }

  void moverFlama(double v) => setState(() {
        flama = v;
        if (v > 0.9) vistas.add(2);
      });

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Ya sabes qué es cocinar!',
        mensaje:
            'La cocción es aplicar calor durante un tiempo: cambia el color, la textura, el olor y el sabor, y elimina microbios. La temperatura se mide en °C.');
  }

  @override
  Widget build(BuildContext context) {
    final p = partesCoccion[parte];
    final hecho = vistas.contains(parte);
    return marcoQ3(
      seccion: '1. Contenido',
      titulo: p.titulo,
      color: widget.color,
      zati: hecho ? p.despues : p.antes,
      tituloPanel: 'Temas (${vistas.length}/3)',
      icono: Icons.menu_book_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < partesCoccion.length; i++)
          botonAccion('${vistas.contains(i) ? '✅' : '${i + 1}.'} ${const ['Al cocinar', '¿Qué es la cocción?', 'Calor y temperatura'][i]}',
              i == parte ? widget.color : const Color(0xFF8D6E63), anim.isAnimating ? null : () => ir(i),
              parpadea: !vistas.contains(i) && i != parte),
        if (parte == 0 && hecho) ...[
          filaResultado('🎨', 'Color', 'Cambia', widget.color),
          filaResultado('✋', 'Textura', 'Cambia', widget.color),
          filaResultado('👃', 'Olor', 'Cambia', widget.color),
          filaResultado('😋', 'Sabor', 'Cambia', widget.color),
        ],
        if (parte == 2) filaResultado('🌡️', 'Temperatura', '${(20 + flama * 80).round()} °C', widget.color),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorExplica(parte, Curves.easeInOut.transform(anim.value), flama, t), size: Size.infinite)),
      abajo: parte == 2
          ? Row(children: [
              const Text('🔥 Poco', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
              Expanded(child: Slider(key: const ValueKey('barra_flama'), value: flama, activeColor: const Color(0xFFE64A19), onChanged: moverFlama)),
              const Text('Mucho 🔥', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
            ])
          : Wrap(children: [botonAccion(p.accion, const Color(0xFFE64A19), anim.isAnimating || hecho ? null : actuar, parpadea: !hecho)]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorExplica extends CustomPainter {
  _PintorExplica(this.parte, this.u, this.flama, this.t);
  final int parte;
  final double u, flama, t;
  @override
  void paint(Canvas c, Size s) {
    cocina(c, s);
    switch (parte) {
      case 0:
        estufa(c, const Offset(220, 262), 200, t, encendida: u > 0 && u < 1);
        sarten(c, const Offset(210, 236), 200);
        huevo(c, const Offset(210, 228), 74, u);
        final etiquetas = ['🎨 Color', '✋ Textura', '👃 Olor', '😋 Sabor'];
        for (var k = 0; k < 4; k++) {
          if (u > 0.25 * (k + 1) - 0.01) textoEn(c, etiquetas[k], Offset(470, 70 + k * 50.0), tam: 15, color: Colors.white, fondo: const Color(0xFFE65100));
        }
        if (u > 0.3) {
          for (var k = 0; k < 3; k++) {
            c.drawPath(
                Path()
                  ..moveTo(180 + k * 30.0, 190)
                  ..cubicTo(170 + k * 30.0, 170, 195 + k * 30.0, 160, 185 + k * 30.0, 140 - (t * 20 % 20)),
                Paint()
                  ..color = const Color(0x88FFFFFF)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3);
          }
        }
      case 1:
        olla(c, const Offset(260, 262), 220, t, hervor: u, agua: const Color(0xFFFFE0B2));
        estufa(c, const Offset(260, 270), 220, t, encendida: u > 0);
        // Pierna de pollo que se dora
        final color = Color.lerp(const Color(0xFFF8BBD0), const Color(0xFFC77B30), u)!;
        c.drawOval(Rect.fromCenter(center: const Offset(250, 120), width: 120, height: 80), _p(color));
        c.drawRect(const Rect.fromLTWH(300, 112, 50, 14), _p(const Color(0xFFFFF8E1)));
        c.drawCircle(const Offset(352, 112), 9, _p(const Color(0xFFFFF8E1)));
        c.drawCircle(const Offset(352, 126), 9, _p(const Color(0xFFFFF8E1)));
        final vivos = ((1 - u) * 10).round();
        for (var k = 0; k < vivos; k++) {
          dibujarEmoji(c, '🦠', Offset(210 + (k * 29 % 90) + math.sin(t * 3 + k) * 4, 100 + (k * 17 % 40) + math.cos(t * 3 + k) * 3), 18);
        }
        textoEn(c, '🦠 Microbios: $vivos', const Offset(470, 90),
            tam: 15, color: Colors.white, fondo: vivos > 0 ? const Color(0xFF7CB342) : const Color(0xFF2E7D32));
        termometro(c, const Offset(470, 290), 150, 20 + u * 55, min: 0, max: 110);
      case 2:
        olla(c, const Offset(220, 262), 220, t, hervor: flama > 0.95 ? 1 : 0);
        estufa(c, const Offset(220, 270), 120 + flama * 120, t, encendida: flama > 0.02);
        // Partículas del agua: más calor, más movimiento
        final r = const Rect.fromLTWH(380, 40, 200, 160);
        c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(16)), _p(const Color(0xFF263238)));
        for (var k = 0; k < 14; k++) {
          final v = 0.5 + flama * 6;
          final p = Offset(r.left + 20 + (k * 37 % 160) + math.sin(t * v + k) * (4 + flama * 18),
              r.top + 20 + (k * 23 % 120) + math.cos(t * v * 1.1 + k) * (4 + flama * 14));
          c.drawCircle(p, 7, _p(const Color(0xFF4FC3F7)));
        }
        textoEn(c, '🔎 Partículas del agua', Offset(r.center.dx, r.bottom + 14), tam: 12, color: Colors.white, fondo: const Color(0xCC263238));
        termometro(c, const Offset(480, 320), 80, 20 + flama * 80, min: 0, max: 110);
        // Flechas de calor
        for (var k = 0; k < 3; k++) {
          final y = 250 - ((t * 40 + k * 20) % 60);
          c.drawLine(
              Offset(180 + k * 40.0, y),
              Offset(180 + k * 40.0, y - 14),
              Paint()
                ..color = Color.fromRGBO(255, 87, 34, flama)
                ..strokeWidth = 4
                ..strokeCap = StrokeCap.round);
        }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 2: Métodos de cocción
// ===========================================================================

class MetodoCoccion {
  const MetodoCoccion(this.emoji, this.nombre, this.como, this.ejemplo, this.grados);
  final String emoji, nombre, como, ejemplo;
  final int grados;
}

const metodosCoccion = [
  MetodoCoccion('💧', 'Hervir', 'El alimento se cocina dentro de agua hirviendo.', 'Huevo cocido, pasta, frijoles.', 100),
  MetodoCoccion('♨️', 'Al vapor', 'El vapor del agua caliente cocina el alimento sin tocar el agua.', 'Tamales, verduras.', 100),
  MetodoCoccion('🍳', 'Freír', 'El alimento se cocina en aceite muy caliente.', 'Papas fritas, huevo estrellado.', 180),
  MetodoCoccion('🔥', 'Asar', 'El calor del fuego o de la parrilla llega directo al alimento.', 'Elotes, carne asada.', 250),
  MetodoCoccion('🍞', 'Hornear', 'El aire caliente dentro del horno cocina el alimento por todos lados.', 'Pan, pasteles, galletas.', 180),
];

class MetodosCoccion extends StatefulWidget {
  const MetodosCoccion({super.key, required this.actividad, this.color = const Color(0xFFFB8C00)});
  final String actividad;
  final Color color;
  @override
  State<MetodosCoccion> createState() => MetodosCoccionState();
}

class MetodosCoccionState extends State<MetodosCoccion> {
  int metodo = 0;
  final vistos = <int>{0};
  int? respuesta;
  bool _fin = false;

  bool get todos => vistos.length == metodosCoccion.length;

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      metodo = i;
      vistos.add(i);
    });
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Conoces los métodos de cocción!',
        mensaje: 'Hervir, al vapor, freír, asar y hornear: cada método lleva el calor al alimento de una forma distinta.');
  }

  @override
  Widget build(BuildContext context) {
    final m = metodosCoccion[metodo];
    return marcoQ3(
      seccion: '2. Métodos',
      titulo: 'Métodos de cocción',
      color: widget.color,
      zati: '${m.emoji} ${m.nombre}: ${m.como} Ejemplos: ${m.ejemplo} (unos ${m.grados} °C)',
      tituloPanel: todos ? 'Piensa' : 'Métodos (${vistos.length}/5)',
      icono: Icons.soup_kitchen_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(children: [
          for (var i = 0; i < metodosCoccion.length; i++)
            botonAccion('${metodosCoccion[i].emoji} ${metodosCoccion[i].nombre}${vistos.contains(i) ? ' ✅' : ''}',
                i == metodo ? widget.color : const Color(0xFF8D6E63), () => elegir(i),
                parpadea: !vistos.contains(i)),
        ]),
        if (todos)
          PreguntaQ3(
            titulo: '¿Qué método usa aceite muy caliente?',
            opciones: const ['Freír', 'Al vapor', 'Hervir'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMetodo(metodo, t), size: Size.infinite)),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorMetodo extends CustomPainter {
  _PintorMetodo(this.m, this.t);
  final int m;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    cocina(c, s);
    const base = Offset(304, 262);
    switch (m) {
      case 0:
        olla(c, base, 240, t, hervor: 1);
        estufa(c, base.translate(0, 8), 220, t);
        for (var k = 0; k < 2; k++) {
          c.drawOval(
              Rect.fromCenter(center: base.translate(-30 + k * 60.0, -125 + math.sin(t * 4 + k) * 4), width: 34, height: 44), _p(const Color(0xFFFFF3E0)));
        }
      case 1:
        olla(c, base, 240, t, hervor: 1, tapa: false);
        estufa(c, base.translate(0, 8), 220, t);
        c.drawRect(Rect.fromLTWH(base.dx - 120, base.dy - 150, 240, 16), _p(const Color(0xFFB0BEC5)));
        for (var k = 0; k < 4; k++) {
          c.drawRRect(
              RRect.fromRectAndRadius(Rect.fromLTWH(base.dx - 100 + k * 50.0, base.dy - 190, 36, 40), const Radius.circular(8)), _p(const Color(0xFF9CCC65)));
        }
        for (var k = 0; k < 8; k++) {
          final f = (t * 0.6 + k / 8) % 1;
          c.drawCircle(Offset(base.dx - 110 + k * 30.0, base.dy - 150 - f * 90), 6 + f * 8, _p(Color.fromRGBO(255, 255, 255, 0.7 * (1 - f))));
        }
      case 2:
        estufa(c, base.translate(0, 8), 220, t);
        sarten(c, base.translate(-20, -20), 240);
        c.drawOval(Rect.fromCenter(center: base.translate(-20, -24), width: 200, height: 50), _p(const Color(0xAAFFC107)));
        for (var k = 0; k < 7; k++) {
          c.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromCenter(center: base.translate(-90 + k * 25.0, -30 + (k % 2) * 6), width: 12, height: 44), const Radius.circular(4)),
              _p(const Color(0xFFFFCA28)));
        }
        for (var k = 0; k < 10; k++) {
          c.drawCircle(base.translate(-100 + k * 20.0 + math.sin(t * 9 + k) * 3, -46 - (t * 40 + k * 9) % 20), 2.5, _p(Colors.white70));
        }
      case 3:
        // Parrilla sobre carbón
        c.drawRect(Rect.fromLTWH(base.dx - 140, base.dy - 40, 280, 40), _p(const Color(0xFF37474F)));
        for (var k = 0; k < 9; k++) {
          c.drawCircle(
              base.translate(-120 + k * 30.0, -30), 12, _p(Color.lerp(const Color(0xFF3E2723), const Color(0xFFFF5722), 0.5 + 0.5 * math.sin(t * 4 + k))!));
        }
        for (var k = 0; k < 8; k++) {
          c.drawLine(
              base.translate(-140, -56 + 0.0),
              base.translate(140, -56),
              Paint()
                ..color = const Color(0xFF90A4AE)
                ..strokeWidth = 3);
          c.drawLine(
              base.translate(-130 + k * 37.0, -60),
              base.translate(-130 + k * 37.0, -52),
              Paint()
                ..color = const Color(0xFF90A4AE)
                ..strokeWidth = 3);
        }
        for (var k = 0; k < 2; k++) {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.translate(-60 + k * 120.0, -74), width: 100, height: 30), const Radius.circular(15)),
              _p(const Color(0xFFFBC02D)));
          for (var j = 0; j < 8; j++) {
            c.drawCircle(base.translate(-100 + k * 120.0 + j * 11, -74), 4, _p(const Color(0xFF8D6E63)));
          }
        }
        for (var k = 0; k < 5; k++) {
          final h = 20 + 10 * math.sin(t * 10 + k);
          c.drawPath(
              Path()
                ..moveTo(base.dx - 100 + k * 50 - 8, base.dy - 44)
                ..quadraticBezierTo(base.dx - 100 + k * 50, base.dy - 44 - h, base.dx - 100 + k * 50 + 8, base.dy - 44)
                ..close(),
              _p(const Color(0xAAFF7043)));
        }
      case 4:
        final horno = Rect.fromCenter(center: base.translate(0, -90), width: 300, height: 190);
        c.drawRRect(RRect.fromRectAndRadius(horno, const Radius.circular(16)), _p(const Color(0xFF455A64)));
        final dentro = horno.deflate(22);
        c.drawRRect(RRect.fromRectAndRadius(dentro, const Radius.circular(8)), _p(const Color(0xFFFF8A65)));
        for (var k = 0; k < 6; k++) {
          final a = t * 1.5 + k;
          c.drawCircle(dentro.center + Offset(math.cos(a) * 100, math.sin(a) * 50), 5, _p(const Color(0x88FFF176)));
        }
        pan(c, dentro.bottomCenter.translate(0, -10), 110, 0.5 + 0.5 * math.sin(t * 0.5).abs());
    }
    final me = metodosCoccion[m];
    textoEn(c, '${me.emoji} ${me.nombre} · ~${me.grados} °C', const Offset(304, 26), tam: 16, color: Colors.white, fondo: const Color(0xFFE65100));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 3: Cambios físicos y químicos durante la cocción
// ===========================================================================

class CambioCocina {
  const CambioCocina(this.clave, this.nombre, this.emoji, this.resultado, this.quimico, this.explicacion);
  final String clave, nombre, emoji, resultado, explicacion;
  final bool quimico;
}

const cambiosCocina = [
  CambioCocina('mantequilla', 'Mantequilla', '🧈', 'Se derrite', false, 'Solo cambió de sólido a líquido; si la enfrías, se endurece otra vez.'),
  CambioCocina('agua', 'Agua', '💧', 'Hierve y se evapora', false, 'Pasa de líquido a gas, pero sigue siendo agua.'),
  CambioCocina('chocolate', 'Chocolate', '🍫', 'Se funde', false, 'Sigue siendo chocolate: al enfriarse vuelve a ser sólido.'),
  CambioCocina('huevo', 'Huevo', '🥚', 'Se cuaja', true, 'La clara se vuelve blanca y firme: se formaron sustancias nuevas.'),
  CambioCocina('pan', 'Pan', '🍞', 'Se tuesta', true, 'Cambian su color, olor y sabor: ocurrió una reacción química.'),
  CambioCocina('azucar', 'Azúcar', '🍬', 'Se carameliza', true, 'El azúcar se vuelve caramelo café con otro sabor: es una sustancia nueva.'),
];

class CambiosCoccion extends StatefulWidget {
  const CambiosCoccion({super.key, required this.actividad, this.color = const Color(0xFFFB8C00)});
  final String actividad;
  final Color color;
  @override
  State<CambiosCoccion> createState() => CambiosCoccionState();
}

class CambiosCoccionState extends State<CambiosCoccion> with SingleTickerProviderStateMixin {
  int actual = 0;
  final hechos = <int>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..addListener(() => setState(() {}));
  String? pista;
  bool _fin = false;

  bool get listo => hechos.length == cambiosCocina.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (anim.isAnimating) return;
    setState(() {
      actual = i;
      pista = null;
    });
    anim.value = hechos.contains(i) ? 1 : 0;
  }

  Future<void> calentar() async {
    HapticFeedback.lightImpact();
    await anim.forward(from: 0);
  }

  void clasificar(bool quimico) {
    final c = cambiosCocina[actual];
    if (c.quimico == quimico) {
      HapticFeedback.mediumImpact();
      setState(() {
        hechos.add(actual);
        pista = null;
      });
      final sig = List.generate(cambiosCocina.length, (i) => i).where((i) => !hechos.contains(i));
      if (sig.isNotEmpty) Future.delayed(const Duration(milliseconds: 900), () => mounted ? elegir(sig.first) : null);
    } else {
      setState(() => pista = quimico
          ? '🤔 ¿Se formó algo nuevo? ${c.nombre} solo cambió de estado: si lo enfrías, regresa.'
          : '🤔 ¿Puede regresar a como era? Mira el color, el olor y el sabor: ¡son nuevos!');
    }
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Físicos y químicos!',
        mensaje:
            'Cambio físico: cambia la forma o el estado, pero no se forma nada nuevo. Cambio químico: se forman sustancias nuevas (color, olor y sabor nuevos).');
  }

  @override
  Widget build(BuildContext context) {
    final c = cambiosCocina[actual];
    final calentado = anim.value >= 1;
    return marcoQ3(
      seccion: '3. Cambios',
      titulo: 'Cambios físicos y químicos al cocinar',
      color: widget.color,
      zati: listo
          ? 'Físico: cambia la forma o el estado, no se forma nada nuevo y puede regresar. Químico: se forman sustancias nuevas y no regresa.'
          : pista ??
              (hechos.contains(actual)
                  ? '✅ ${c.explicacion}'
                  : !calentado
                      ? '${c.emoji} ${c.nombre}: presiona «Calentar» y observa.'
                      : '${c.nombre}: ${c.resultado.toLowerCase()}. ¿Es un cambio físico (no se forma nada nuevo) o químico (se forma algo nuevo)?'),
      tituloPanel: 'Bitácora (${hechos.length}/6)',
      icono: Icons.menu_book_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < cambiosCocina.length; i++)
          GestureDetector(
            onTap: () => elegir(i),
            child: filaResultado(
                cambiosCocina[i].emoji,
                '${cambiosCocina[i].nombre}${i == actual ? ' 👈' : ''}',
                hechos.contains(i) ? (cambiosCocina[i].quimico ? 'Químico' : 'Físico') : '?',
                cambiosCocina[i].quimico ? const Color(0xFFE53935) : const Color(0xFF00ACC1)),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCambio(c, anim.value, t), size: Size.infinite)),
      abajo: Wrap(children: [
        if (!calentado) botonAccion('🔥 Calentar', const Color(0xFFE64A19), anim.isAnimating ? null : calentar, parpadea: true),
        if (calentado && !hechos.contains(actual)) ...[
          botonAccion('💧 Cambio físico', const Color(0xFF00ACC1), () => clasificar(false)),
          botonAccion('⚗️ Cambio químico', const Color(0xFFE53935), () => clasificar(true)),
        ],
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorCambio extends CustomPainter {
  _PintorCambio(this.c, this.u, this.t);
  final CambioCocina c;
  final double u, t;
  @override
  void paint(Canvas cv, Size s) {
    cocina(cv, s);
    estufa(cv, const Offset(220, 268), 220, t, encendida: u > 0 && u < 1);
    if (c.clave != 'agua') sarten(cv, const Offset(210, 244), 220);
    ingrediente(cv, c.clave, c.clave == 'agua' ? const Offset(220, 262) : const Offset(210, 238), 100, Curves.easeInOut.transform(u), t);
    termometro(cv, const Offset(420, 290), 170, 20 + u * (c.clave == 'azucar' ? 150 : (c.clave == 'pan' ? 130 : (c.clave == 'agua' ? 80 : 50))),
        min: 0, max: 200);
    textoEn(cv, '${c.emoji} ${c.nombre}${u >= 1 ? ': ${c.resultado.toLowerCase()}' : ''}', const Offset(304, 26),
        tam: 16, color: Colors.white, fondo: const Color(0xFFE65100));
    // Lupa con partículas: iguales (físico) o nuevas (químico)
    final r = const Rect.fromLTWH(460, 80, 136, 130);
    cv.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(14)), _p(const Color(0xFF263238)));
    particulasMaterial(cv, r, t, c.quimico ? u * 0.5 : u, const Color(0xFFFFCA28), n: 12, nuevas: c.quimico, colorNuevo: const Color(0xFFE53935));
    textoEn(cv, u < 1 ? '🔎 Partículas' : (c.quimico ? '¡Sustancias nuevas!' : 'Las mismas'), Offset(r.center.dx, r.bottom + 14),
        tam: 11.5, color: Colors.white, fondo: const Color(0xCC263238));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 4: Factores que influyen en la cocción
// ===========================================================================

class FactoresCoccion extends StatefulWidget {
  const FactoresCoccion({super.key, required this.actividad, this.color = const Color(0xFFFB8C00)});
  final String actividad;
  final Color color;
  @override
  State<FactoresCoccion> createState() => FactoresCoccionState();
}

class FactoresCoccionState extends State<FactoresCoccion> with SingleTickerProviderStateMixin {
  /// 0 = bajo, 1 = medio, 2 = alto.
  int fuego = 1;
  int minutos = 10;
  bool trozoChico = false, tapa = false;
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..addListener(() => setState(() {}));
  final retos = <int>{};
  double? resultado;
  bool _fin = false;

  static const textosRetos = [
    'Cocina una papa en su punto',
    'Quema una papa (fuego alto, mucho tiempo)',
    'Con trozos chicos, en su punto en menos tiempo',
    'Con tapa, en su punto en menos tiempo',
  ];

  bool get listo => retos.length == textosRetos.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  /// Qué tan cocida queda: < 0.8 cruda, 0.8–1.3 en su punto, > 1.3 quemada.
  double get coccion {
    final calor = [0.5, 1.0, 1.8][fuego];
    final tam = trozoChico ? 2.0 : 1.0;
    final t = tapa ? 1.4 : 1.0;
    return calor * tam * t * minutos / 20;
  }

  String estado(double v) => v < 0.8 ? 'Cruda' : (v <= 1.3 ? 'En su punto' : 'Quemada');

  Future<void> cocinar() async {
    HapticFeedback.lightImpact();
    setState(() => resultado = null);
    await anim.forward(from: 0);
    if (!mounted) return;
    final v = coccion;
    setState(() {
      resultado = v;
      final punto = v >= 0.8 && v <= 1.3;
      if (punto) retos.add(0);
      if (v > 1.3 && fuego == 2) retos.add(1);
      if (punto && trozoChico && minutos < 20) retos.add(2);
      if (punto && tapa && minutos < 20) retos.add(3);
    });
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Controlas la cocción!',
        mensaje:
            'La temperatura, el tiempo, el tamaño de los trozos y tapar la olla influyen en la cocción. Con poco, el alimento queda crudo; con demasiado, se quema.');
  }

  @override
  Widget build(BuildContext context) {
    final r = resultado;
    final zati = r == null
        ? 'Cambia los factores: fuego, tiempo, tamaño de los trozos y tapa. Luego presiona «Cocinar» y mira cómo queda la papa.'
        : '${estado(r)}. ${r < 0.8 ? 'Le faltó calor o tiempo.' : r <= 1.3 ? '¡Perfecta! Suave por dentro y lista para comer.' : 'Demasiado calor o tiempo: se quemó (cambio químico).'}';
    return marcoQ3(
      seccion: '4. Factores',
      titulo: 'Factores que influyen en la cocción',
      color: widget.color,
      zati: zati,
      tituloPanel: 'Retos (${retos.length}/4)',
      icono: Icons.flag_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(spacing: 4, runSpacing: 4, children: [
          for (var f = 0; f < 3; f++)
            ChipEle(
                texto: ['🔥 Bajo', '🔥🔥 Medio', '🔥🔥🔥 Alto'][f], activo: fuego == f, color: const Color(0xFFE64A19), onTap: () => setState(() => fuego = f)),
          ChipEle(
              texto: trozoChico ? '🔪 Trozos chicos' : '🥔 Papa entera',
              activo: trozoChico,
              color: const Color(0xFF8D6E63),
              onTap: () => setState(() => trozoChico = !trozoChico)),
          ChipEle(texto: tapa ? '🫕 Con tapa' : 'Sin tapa', activo: tapa, color: const Color(0xFF546E7A), onTap: () => setState(() => tapa = !tapa)),
        ]),
        const Divider(),
        for (var i = 0; i < textosRetos.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('${retos.contains(i) ? '✅' : '⬜'} ${textosRetos[i]}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, height: 1.15)),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorFactores(this, t), size: Size.infinite)),
      abajo: Row(children: [
        Text('⏲️ $minutos min', style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
        Expanded(
          child: Slider(
            key: const ValueKey('barra_minutos'),
            value: minutos.toDouble(),
            min: 5,
            max: 40,
            divisions: 7,
            activeColor: widget.color,
            onChanged: (v) => setState(() => minutos = v.round()),
          ),
        ),
        botonAccion('🍳 Cocinar', const Color(0xFFE64A19), anim.isAnimating ? null : cocinar, parpadea: r == null),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorFactores extends CustomPainter {
  _PintorFactores(this.s, this.t);
  final FactoresCoccionState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    cocina(c, z);
    final u = s.anim.value;
    final v = (s.resultado ?? (s.anim.isAnimating ? s.coccion * u : 0)).toDouble();
    olla(c, const Offset(220, 262), 240, t, hervor: s.anim.isAnimating ? 1 : 0.2, tapa: s.tapa);
    estufa(c, const Offset(220, 270), 100 + s.fuego * 70, t, encendida: s.anim.isAnimating);
    // Papas dentro (se ven por encima)
    final n = s.trozoChico ? 4 : 1;
    for (var k = 0; k < n; k++) {
      final tam = s.trozoChico ? 44.0 : 90.0;
      ingrediente(c, 'papa', Offset(220 - (n - 1) * 25 + k * 50.0, s.tapa ? 120 : 200), tam, v, t);
    }
    if (s.tapa) textoEn(c, '(dentro de la olla)', const Offset(220, 140), tam: 11, color: Colors.white, fondo: const Color(0x99000000));
    // Medidor
    final m = const Rect.fromLTWH(420, 60, 160, 24);
    c.drawRRect(
        RRect.fromRectAndRadius(m, const Radius.circular(12)),
        Paint()
          ..shader = const LinearGradient(colors: [Color(0xFFFFF59D), Color(0xFF66BB6A), Color(0xFF66BB6A), Color(0xFF4E342E)], stops: [0.0, 0.4, 0.6, 1.0])
              .createShader(m));
    final x = m.left + m.width * (v / 2).clamp(0.0, 1.0);
    c.drawCircle(Offset(x, m.center.dy), 10, _p(Colors.white));
    c.drawCircle(Offset(x, m.center.dy), 6, _p(const Color(0xFFE65100)));
    for (final (tx, fx) in const [('Cruda', 0.15), ('En su punto', 0.5), ('Quemada', 0.88)]) {
      textoEn(c, tx, Offset(m.left + m.width * fx, m.bottom + 14), tam: 10.5, color: Colors.white, fondo: const Color(0xAA000000));
    }
    termometro(
        c, const Offset(500, 300), 140, s.anim.isAnimating || s.resultado != null ? [70, 100, 100][s.fuego] + (s.fuego == 2 && v > 1.3 ? 40 : 0) * 1.0 : 20,
        min: 0, max: 160);
    if (s.resultado != null && s.resultado! > 1.3) {
      for (var k = 0; k < 4; k++) {
        c.drawCircle(Offset(200 + k * 15.0, 150 - (t * 30 + k * 10) % 40), 10, _p(const Color(0x55424242)));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Laboratorio: Experimentando con el calor
// ===========================================================================

class ExperimentoCalor {
  const ExperimentoCalor(this.clave, this.nombre, this.emoji, this.utensilio, this.grados, this.observacion, this.lupa, this.quimico);
  final String clave, nombre, emoji, utensilio, observacion, lupa;
  final int grados;
  final bool quimico;
}

const utensiliosLab = [('olla', '🍲', 'Olla'), ('sarten', '🍳', 'Sartén'), ('tostador', '🔲', 'Tostador'), ('cazo', '🥘', 'Cazo')];

const experimentosCalor = [
  ExperimentoCalor('mantequilla', 'Derretir mantequilla', '🧈', 'sarten', 35, 'Se derrite a unos 35 °C.',
      'Las partículas se separan un poco y se deslizan: siguen siendo grasa.', false),
  ExperimentoCalor(
      'agua', 'Hervir agua', '💧', 'olla', 100, 'Hierve a 100 °C y sale vapor.', 'Las burbujas son vapor de agua: el agua pasa de líquido a gas.', false),
  ExperimentoCalor('huevo', 'Cocer un huevo', '🥚', 'sarten', 70, 'A unos 70 °C la clara se vuelve blanca y firme.',
      'Las proteínas de la clara se desenredan y se unen: ya no regresan.', true),
  ExperimentoCalor('pan', 'Tostar pan', '🍞', 'tostador', 150, 'A unos 150 °C se dora y huele a tostado.',
      'Aparecen sustancias nuevas de color café y con aroma: es una reacción química.', true),
  ExperimentoCalor('azucar', 'Caramelizar azúcar', '🍬', 'cazo', 170, 'A unos 170 °C se funde y se vuelve caramelo ámbar.',
      'El azúcar se descompone y forma caramelo, con otro color y sabor.', true),
];

class LabCalor extends StatefulWidget {
  const LabCalor({super.key, required this.actividad, this.color = const Color(0xFFFB8C00)});
  final String actividad;
  final Color color;
  @override
  State<LabCalor> createState() => LabCalorState();
}

class LabCalorState extends State<LabCalor> with SingleTickerProviderStateMixin {
  int? actual;

  /// 0 = elegir utensilio, 1 = calentar, 2 = usar la lupa, 3 = anotar en la bitácora.
  int fase = 0;
  String? utensilio;
  bool lupa = false;
  late final AnimationController calor = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..addListener(() => setState(() {}));
  final bitacora = <int, bool>{};
  String? pista;
  int? conclusion;
  bool _fin = false;

  bool get listo => bitacora.length == experimentosCalor.length;
  ExperimentoCalor? get exp => actual == null ? null : experimentosCalor[actual!];

  @override
  void dispose() {
    calor.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (bitacora.containsKey(i) || calor.isAnimating) return;
    HapticFeedback.selectionClick();
    setState(() {
      actual = i;
      fase = 0;
      utensilio = null;
      lupa = false;
      pista = null;
    });
    calor.value = 0;
  }

  void usarUtensilio(String u) {
    if (exp == null || fase != 0) return;
    if (u == exp!.utensilio) {
      setState(() {
        utensilio = u;
        fase = 1;
        pista = null;
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() => pista =
          '🤔 ${exp!.clave == 'agua' ? 'El agua necesita un recipiente hondo.' : exp!.clave == 'pan' ? 'El pan se dora en un aparato que lo calienta por los dos lados.' : exp!.clave == 'azucar' ? 'El caramelo se hace en un cazo pequeño y hondo.' : 'Necesitas un recipiente plano con mango.'}');
    }
  }

  Future<void> calentar() async {
    if (fase != 1) return;
    HapticFeedback.lightImpact();
    await calor.forward(from: 0);
    if (mounted) setState(() => fase = 2);
  }

  void verConLupa() {
    if (fase != 2) return;
    setState(() {
      lupa = true;
      fase = 3;
    });
  }

  void anotar(bool quimico) {
    final e = exp;
    if (e == null || fase != 3) return;
    if (e.quimico == quimico) {
      HapticFeedback.mediumImpact();
      setState(() {
        bitacora[actual!] = quimico;
        actual = null;
        pista = null;
      });
    } else {
      setState(() => pista = quimico ? '🤔 Mira la lupa: ¿se formó algo nuevo o solo cambió de estado?' : '🤔 Mira la lupa: ¿puede regresar a como era?');
    }
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Experimentaste con el calor!',
        mensaje:
            'Con calor la mantequilla se derrite y el agua hierve (cambios físicos). El huevo se cuaja, el pan se tuesta y el azúcar se carameliza (cambios químicos).');
  }

  @override
  Widget build(BuildContext context) {
    final e = exp;
    final zati = listo
        ? '¡Tu bitácora está completa! Responde la pregunta para terminar.'
        : pista ??
            (e == null
                ? 'Elige un experimento: toca un ingrediente de la mesa.'
                : switch (fase) {
                    0 => '${e.emoji} ${e.nombre}: ¿qué utensilio usarás? Elige abajo.',
                    1 => 'Presiona «Calentar» y mira el termómetro.',
                    2 => '${e.observacion} Ahora usa la lupa 🔎 para ver de cerca.',
                    _ => '🔎 ${e.lupa} Anota en tu bitácora: ¿cambio físico o químico?',
                  });
    return marcoQ3(
      seccion: '5. Laboratorio',
      titulo: 'Experimentando con el calor',
      color: widget.color,
      zati: zati,
      tituloPanel: 'Bitácora científica (${bitacora.length}/5)',
      icono: Icons.menu_book_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final k in bitacora.keys)
          filaResultado(experimentosCalor[k].emoji, '${experimentosCalor[k].nombre} · ${experimentosCalor[k].grados} °C', bitacora[k]! ? 'Químico' : 'Físico',
              bitacora[k]! ? const Color(0xFFE53935) : const Color(0xFF00ACC1)),
        if (bitacora.isEmpty) const Text('Aquí anotarás la temperatura y el tipo de cambio de cada experimento.', style: TextStyle(fontSize: 12)),
        if (listo)
          PreguntaQ3(
            titulo: '¿Qué experimentos fueron cambios químicos?',
            opciones: const ['Huevo, pan y azúcar', 'Mantequilla y agua', 'Todos'],
            color: widget.color,
            elegida: conclusion == 0 ? 0 : null,
            onElegir: (i) => setState(() => conclusion = i),
          ),
      ]),
      centro: GestureDetector(
        onTapUp: (d) {
          for (var k = 0; k < experimentosCalor.length; k++) {
            if ((d.localPosition - Offset(60 + k * 60.0, 300)).distance < 28) return elegir(k);
          }
        },
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorLabCalor(this, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        if (e != null && fase == 0)
          for (final (id, emoji, nombre) in utensiliosLab) botonAccion('$emoji $nombre', const Color(0xFF546E7A), () => usarUtensilio(id)),
        if (e != null && fase == 1) botonAccion('🔥 Calentar', const Color(0xFFE64A19), calor.isAnimating ? null : calentar, parpadea: true),
        if (e != null && fase == 2) botonAccion('🔎 Usar la lupa', const Color(0xFF5E35B1), verConLupa, parpadea: true),
        if (e != null && fase == 3) ...[
          botonAccion('💧 Cambio físico', const Color(0xFF00ACC1), () => anotar(false)),
          botonAccion('⚗️ Cambio químico', const Color(0xFFE53935), () => anotar(true)),
        ],
        if (e == null && !listo)
          for (var k = 0; k < experimentosCalor.length; k++)
            if (!bitacora.containsKey(k)) botonAccion('${experimentosCalor[k].emoji} ${experimentosCalor[k].nombre}', widget.color, () => elegir(k)),
      ]),
      alTerminar: conclusion == 0 ? terminar : null,
    );
  }
}

class _PintorLabCalor extends CustomPainter {
  _PintorLabCalor(this.s, this.t);
  final LabCalorState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    c.drawRect(Offset.zero & z, _p(const Color(0xFFFFF8E1)));
    // Mesa de trabajo
    c.drawRect(const Rect.fromLTWH(0, 270, 608, 80), _p(const Color(0xFFA1887F)));
    c.drawRect(const Rect.fromLTWH(0, 270, 608, 8), _p(const Color(0xFFD7CCC8)));
    // Ingredientes sobre la mesa
    for (var k = 0; k < experimentosCalor.length; k++) {
      final e = experimentosCalor[k];
      final p = Offset(60 + k * 60.0, 300);
      if (s.actual == k) {
        c.drawCircle(p, 26, _p(const Color(0x55FF9800)));
      }
      dibujarEmoji(c, e.emoji, p, 30);
      if (s.bitacora.containsKey(k)) textoEn(c, '✅', p.translate(16, -18), tam: 13);
    }
    // Bitácora y lupa dibujadas en la mesa
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(390, 284, 80, 56), const Radius.circular(6)), _p(const Color(0xFF6D4C41)));
    c.drawRect(const Rect.fromLTWH(398, 290, 64, 44), _p(const Color(0xFFFFFDE7)));
    textoEn(c, '📓', const Offset(430, 312), tam: 20);
    dibujarEmoji(c, '🔎', const Offset(510, 310), 34);
    final e = s.exp;
    if (e == null) {
      textoEn(c, 'Toca un ingrediente para empezar', const Offset(304, 130), tam: 16, color: Colors.white, fondo: const Color(0xCCE65100));
      return;
    }
    final u = Curves.easeInOut.transform(s.calor.value);
    // Estufa y utensilio
    estufa(c, const Offset(200, 262), 200, t, encendida: s.calor.isAnimating);
    final base = const Offset(200, 236);
    switch (s.utensilio) {
      case 'olla':
        olla(c, const Offset(200, 252), 170, t, hervor: u);
      case 'sarten':
        sarten(c, base, 190);
      case 'tostador':
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.translate(0, -18), width: 170, height: 70), const Radius.circular(20)),
            _p(const Color(0xFFB0BEC5)));
      case 'cazo':
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.translate(0, -6), width: 120, height: 50), const Radius.circular(12)),
            _p(const Color(0xFF8D6E63)));
        c.drawRect(Rect.fromLTWH(base.dx + 60, base.dy - 14, 70, 8), _p(const Color(0xFF5D4037)));
    }
    if (s.utensilio != null && e.clave != 'agua') {
      final pos = s.utensilio == 'tostador' ? base.translate(0, -36) : base.translate(0, -6);
      if (s.utensilio == 'tostador') {
        c.save();
        c.clipRect(Rect.fromLTWH(0, 0, 608, base.dy - 50));
        ingrediente(c, e.clave, pos.translate(0, -10 - (u >= 1 ? 30 : 0)), 70, u, t);
        c.restore();
      } else {
        ingrediente(c, e.clave, pos, e.clave == 'azucar' ? 60 : 80, u, t);
      }
    } else if (s.utensilio == null) {
      dibujarEmoji(c, e.emoji, const Offset(200, 170), 60);
      textoEn(c, '¿Qué utensilio usarás?', const Offset(200, 120), tam: 14, color: Colors.white, fondo: const Color(0xCC546E7A));
    }
    // Termómetro
    termometro(c, const Offset(360, 250), 170, 20 + u * (e.grados - 20), min: 0, max: 200);
    textoEn(c, '${e.emoji} ${e.nombre}', const Offset(200, 24), tam: 15, color: Colors.white, fondo: const Color(0xFFE65100));
    // Lupa
    if (s.lupa) {
      const centro = Offset(500, 140);
      c.drawCircle(centro, 92, _p(Colors.white));
      c.save();
      c.clipPath(Path()..addOval(Rect.fromCircle(center: centro, radius: 86)));
      c.drawCircle(centro, 86, _p(const Color(0xFF263238)));
      particulasMaterial(c, Rect.fromCenter(center: centro, width: 160, height: 150), t, e.quimico ? 0.5 : 1,
          e.clave == 'agua' ? const Color(0xFF4FC3F7) : const Color(0xFFFFCA28),
          n: 12, nuevas: e.quimico, colorNuevo: const Color(0xFFE53935));
      c.restore();
      c.drawCircle(
          centro,
          92,
          Paint()
            ..color = const Color(0xFF5E35B1)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 6);
      textoEn(c, e.quimico ? '¡Sustancias nuevas!' : 'Las mismas partículas', centro.translate(0, 106),
          tam: 12, color: Colors.white, fondo: const Color(0xFF5E35B1));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Mini-juego (Flame): Chef a tiempo
// ===========================================================================

class Platillo {
  Platillo(this.emoji, this.nombre, this.velocidad);
  final String emoji, nombre;
  final double velocidad;
  double coccion = 0;
  bool listo = false;
}

const _platillos = [('🥚', 'Huevo'), ('🌽', 'Elote'), ('🥔', 'Papa'), ('🍗', 'Pollo'), ('🥕', 'Zanahoria'), ('🫘', 'Frijoles')];

class ModeloChefTiempo extends ModeloJuego {
  static const meta = 10;
  final fuegos = <Platillo?>[null, null, null];
  double tiempo = 0;
  final _espera = [0.5, 1.6, 2.8];
  int _n = 0;

  static Offset centro(int k) => Offset(120 + k * 184.0, 220);

  @override
  void reiniciar() {
    for (var k = 0; k < 3; k++) {
      fuegos[k] = null;
      _espera[k] = 0.5 + k * 1.1;
    }
    tiempo = 0;
    _n = 0;
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    for (var k = 0; k < 3; k++) {
      final p = fuegos[k];
      if (p == null) {
        _espera[k] -= dt;
        if (_espera[k] <= 0) {
          final d = _platillos[(_n * 5) % _platillos.length];
          _n++;
          fuegos[k] = Platillo(d.$1, d.$2, 0.14 + azar.nextDouble() * 0.1 + math.min(0.08, puntos * 0.008));
        }
        continue;
      }
      p.coccion += p.velocidad * dt;
      if (p.coccion >= 1.35) {
        errores++;
        efecto(centro(k).translate(0, -40), const Color(0xFF424242), '¡Se quemó!');
        _quitar(k);
        notifyListeners();
      }
    }
  }

  void _quitar(int k) {
    fuegos[k] = null;
    _espera[k] = 0.8 + azar.nextDouble();
  }

  void tocar(Offset p) {
    for (var k = 0; k < 3; k++) {
      if ((p - centro(k)).distance < 80) return servir(k);
    }
  }

  void servir(int k) {
    final p = fuegos[k];
    if (!jugando || p == null) return;
    if (p.coccion < 0.75) {
      errores++;
      efecto(centro(k).translate(0, -40), const Color(0xFFFFF59D), '¡Crudo!');
      p.coccion = math.max(0, p.coccion - 0.1);
    } else {
      puntos++;
      efecto(centro(k).translate(0, -40), const Color(0xFF66BB6A), '¡En su punto!');
      _quitar(k);
      if (puntos >= meta) return terminar(true);
    }
    notifyListeners();
  }

  @override
  int get estrellas => errores <= 2 ? 3 : (errores <= 5 ? 2 : 1);

  @override
  String get marcador => '🍽️ Platillos en su punto: $puntos/$meta\n❌ Crudos o quemados: $errores';

  @override
  String get mensaje {
    if (terminado) return '¡Chef a tiempo! El tiempo de cocción importa: muy poco deja el alimento crudo y demasiado lo quema.';
    if (!jugando) return 'En la estufa se cocinan varios platillos. Toca cada uno cuando su barra esté en la zona verde: ¡ni crudo ni quemado!';
    return 'Toca cuando la barra esté en verde. Cada alimento tarda distinto en cocinarse.';
  }
}

List<Component> capasChefTiempo(ModeloChefTiempo m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFFFF3E0)));
        c.drawRect(const Rect.fromLTWH(0, 250, anchoJuego, 100), _p(const Color(0xFF455A64)));
        for (var k = 0; k < 3; k++) {
          final ce = ModeloChefTiempo.centro(k);
          final p = m.fuegos[k];
          estufa(c, ce.translate(0, 45), 150, m.tiempo, encendida: p != null);
          sarten(c, ce.translate(-10, 20), 150);
          if (p != null) {
            final u = p.coccion;
            dibujarEmoji(c, p.emoji, ce.translate(-10, -2), 46);
            if (u > 1) c.drawCircle(ce.translate(-10, -2), 26, _p(Color.fromRGBO(62, 39, 35, math.min(0.8, (u - 1) * 2.5))));
            if (u > 0.4) {
              for (var j = 0; j < 3; j++) {
                c.drawCircle(
                    ce.translate(-30 + j * 18.0, -40 - (m.tiempo * 30 + j * 9) % 30), 6, _p(u > 1.1 ? const Color(0x88424242) : const Color(0x88FFFFFF)));
              }
            }
            // Barra de cocción
            final barra = Rect.fromLTWH(ce.dx - 70, ce.dy - 110, 140, 16);
            c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(8)), _p(const Color(0xFFFFF59D)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * 0.75 / 1.35, barra.top, barra.width * 0.25 / 1.35, barra.height), _p(const Color(0xFF66BB6A)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width / 1.35, barra.top, barra.width * 0.35 / 1.35, barra.height), _p(const Color(0xFF6D4C41)));
            final x = barra.left + barra.width * (u / 1.35).clamp(0.0, 1.0);
            c.drawRect(Rect.fromLTWH(x - 2, barra.top - 4, 4, barra.height + 8), _p(const Color(0xFF263238)));
            textoJuego(c, p.nombre, ce.translate(0, -130), tam: 12, fondo: const Color(0xCC5D4037));
          }
        }
      }),
    ];

Widget juegoChefTiempo(String actividad, {Color color = const Color(0xFFFB8C00)}) => PantallaMiniJuego<ModeloChefTiempo>(
      actividad: actividad,
      titulo: 'Chef a tiempo',
      seccion: '6. Mini-juego',
      color: color,
      crearModelo: ModeloChefTiempo.new,
      capas: capasChefTiempo,
      aprendizaje: 'El tiempo y la temperatura deciden la cocción: muy poco deja el alimento crudo y demasiado lo quema.',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'cada platillo cuando su barra esté en verde.',
    );

// ===========================================================================
// Mini-juego (Flame): Las estaciones de la cocina
// ===========================================================================

class PedidoCocina {
  const PedidoCocina(this.emoji, this.nombre, this.metodo);
  final String emoji, nombre;
  final int metodo;
}

const pedidosCocina = [
  PedidoCocina('🥚', 'Huevo cocido', 0),
  PedidoCocina('🫔', 'Tamales', 1),
  PedidoCocina('🍟', 'Papas fritas', 2),
  PedidoCocina('🌽', 'Elote asado', 3),
  PedidoCocina('🍞', 'Pan', 4),
  PedidoCocina('🍝', 'Pasta', 0),
  PedidoCocina('🥦', 'Brócoli al vapor', 1),
  PedidoCocina('🍳', 'Huevo estrellado', 2),
  PedidoCocina('🥩', 'Carne asada', 3),
  PedidoCocina('🍪', 'Galletas', 4),
];

class ModeloEstaciones extends ModeloJuego {
  static const meta = 10;
  int pedido = 0;
  double tiempo = 0, y = 40;
  String? ultimo;

  PedidoCocina get actual => pedidosCocina[pedido % pedidosCocina.length];
  static Offset estacion(int k) => Offset(64 + k * 120.0, 290);
  double get velocidad => 32 + math.min(30, puntos * 3.0);

  @override
  void reiniciar() {
    pedido = azar.nextInt(pedidosCocina.length);
    tiempo = 0;
    y = 40;
    ultimo = null;
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    y += velocidad * dt;
    if (y > 230) {
      errores++;
      ultimo = '⏰ Se enfrió el pedido: «${actual.nombre}» se prepara en ${metodosCoccion[actual.metodo].nombre.toLowerCase()}.';
      _siguiente();
      notifyListeners();
    }
  }

  void _siguiente() {
    pedido += 3;
    y = 40;
  }

  void tocar(Offset p) {
    for (var k = 0; k < 5; k++) {
      if ((p - estacion(k)).distance < 55) return elegir(k);
    }
  }

  void elegir(int k) {
    if (!jugando) return;
    if (k == actual.metodo) {
      puntos++;
      ultimo = '✅ ${actual.nombre}: ${metodosCoccion[k].nombre.toLowerCase()}.';
      efecto(estacion(k).translate(0, -40), const Color(0xFF66BB6A), '¡Bien!');
      _siguiente();
      if (puntos >= meta) return terminar(true);
    } else {
      errores++;
      ultimo = '🤔 «${actual.nombre}» no se prepara así. ${metodosCoccion[actual.metodo].como}';
      efecto(estacion(k).translate(0, -40), const Color(0xFF9E9E9E), '✋');
    }
    notifyListeners();
  }

  @override
  int get estrellas => errores <= 2 ? 3 : (errores <= 5 ? 2 : 1);

  @override
  String get marcador => '🧾 Pedidos listos: $puntos/$meta\n❌ Errores: $errores';

  @override
  String get mensaje {
    if (terminado) return '¡La cocina funciona perfecto! Cada alimento tiene un método de cocción: hervir, al vapor, freír, asar u hornear.';
    if (!jugando) return 'Llegan pedidos a la cocina. Toca la estación con el método de cocción correcto antes de que el pedido llegue abajo.';
    return ultimo ?? '¿Con qué método se prepara «${actual.nombre}»?';
  }
}

List<Component> capasEstaciones(ModeloEstaciones m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFFFECB3)));
        c.drawRect(const Rect.fromLTWH(0, 240, anchoJuego, 110), _p(const Color(0xFF6D4C41)));
        for (var k = 0; k < 5; k++) {
          final e = ModeloEstaciones.estacion(k);
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: e, width: 104, height: 80), const Radius.circular(14)), _p(const Color(0xFFFFF8E1)));
          dibujarEmoji(c, metodosCoccion[k].emoji, e.translate(0, -10), 34);
          textoJuego(c, metodosCoccion[k].nombre, e.translate(0, 26), tam: 12, color: const Color(0xFF4E342E));
        }
        // Pedido que baja
        final p = Offset(anchoJuego / 2, m.y);
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: 190, height: 64), const Radius.circular(12)), _p(Colors.white));
        c.drawRRect(
            RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: 190, height: 64), const Radius.circular(12)),
            Paint()
              ..color = const Color(0xFFFB8C00)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3);
        dibujarEmoji(c, m.actual.emoji, p.translate(-64, 0), 36);
        textoJuego(c, m.actual.nombre, p.translate(22, 0), tam: 14, color: const Color(0xFF4E342E));
        c.drawLine(
            const Offset(0, 232),
            const Offset(anchoJuego, 232),
            Paint()
              ..color = const Color(0x88E53935)
              ..strokeWidth = 2);
      }),
    ];

Widget juegoEstacionesCocina(String actividad, {Color color = const Color(0xFFFB8C00)}) => PantallaMiniJuego<ModeloEstaciones>(
      actividad: actividad,
      titulo: 'Las estaciones de la cocina',
      seccion: '7. Mini-juego',
      color: color,
      crearModelo: ModeloEstaciones.new,
      capas: capasEstaciones,
      aprendizaje: 'Cada alimento tiene un método de cocción: hervir, al vapor, freír, asar u hornear.',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'el método de cocción de cada pedido.',
    );

// ===========================================================================
// Mini misión: el ahorcado de la cocina
// ===========================================================================

class PalabraAhorcado {
  const PalabraAhorcado(this.palabra, this.pista);
  final String palabra, pista;
}

const palabrasCoccion = [
  PalabraAhorcado('COCCION', 'Aplicar calor a un alimento durante un tiempo para transformarlo.'),
  PalabraAhorcado('TEMPERATURA', 'Indica qué tan caliente está algo; se mide en °C.'),
  PalabraAhorcado('HORNEAR', 'Método en el que el aire caliente cocina el pan y los pasteles.'),
  PalabraAhorcado('QUIMICO', 'Tipo de cambio en el que se forman sustancias nuevas, como al tostar pan.'),
];

class FaseAhorcado extends StatefulWidget {
  const FaseAhorcado({super.key, required this.palabras, required this.onCompleto, required this.color, this.maxFallos = 6});
  final List<PalabraAhorcado> palabras;
  final ValueChanged<int> onCompleto;
  final Color color;
  final int maxFallos;
  @override
  State<FaseAhorcado> createState() => FaseAhorcadoState();
}

class FaseAhorcadoState extends State<FaseAhorcado> {
  int i = 0, errores = 0, fallos = 0;
  final usadas = <String>{};

  PalabraAhorcado get actual => widget.palabras[i];
  bool get resuelta => actual.palabra.split('').every(usadas.contains);
  bool get perdida => fallos >= widget.maxFallos;

  void letra(String l) {
    if (usadas.contains(l) || resuelta || perdida) return;
    HapticFeedback.selectionClick();
    setState(() {
      usadas.add(l);
      if (!actual.palabra.contains(l)) {
        fallos++;
        errores++;
      }
    });
  }

  void reintentar() => setState(() {
        usadas.clear();
        fallos = 0;
      });

  void siguiente() {
    if (i == widget.palabras.length - 1) {
      widget.onCompleto(errores ~/ 3);
      return;
    }
    setState(() {
      i++;
      usadas.clear();
      fallos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = actual.palabra;
    return Positioned(
      left: 244,
      top: 60,
      width: 610,
      height: 410,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.color, width: 4)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            SizedBox(width: 110, height: 120, child: CustomPaint(painter: _PintorAhorcado(fallos, widget.maxFallos))),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Palabra ${i + 1} de ${widget.palabras.length} · Fallos: $fallos/${widget.maxFallos}',
                    style: TextStyle(fontWeight: FontWeight.w800, color: oscurecer(widget.color, 0.2))),
                Text('💡 ${actual.pista}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, height: 1.2)),
                const SizedBox(height: 8),
                Wrap(spacing: 6, children: [
                  for (final l in w.split(''))
                    Container(
                      width: 30,
                      padding: const EdgeInsets.only(bottom: 2),
                      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: widget.color, width: 3))),
                      child: Text(usadas.contains(l) || perdida ? l : ' ',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: usadas.contains(l) ? Colors.black87 : ColoresJuego.incorrecto)),
                    ),
                ]),
              ]),
            ),
          ]),
          const SizedBox(height: 6),
          Expanded(
            child: Wrap(spacing: 4, runSpacing: 4, alignment: WrapAlignment.center, children: [
              for (final l in 'ABCDEFGHIJKLMNÑOPQRSTUVWXYZ'.split(''))
                Tooltip(
                  message: 'Letra $l',
                  child: Rebote(
                    onTap: usadas.contains(l) ? null : () => letra(l),
                    child: Container(
                      width: 38,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: !usadas.contains(l) ? aclarar(widget.color, 0.8) : (w.contains(l) ? ColoresJuego.correcto : Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(l,
                          style:
                              TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: usadas.contains(l) && w.contains(l) ? Colors.white : Colors.black87)),
                    ),
                  ),
                ),
            ]),
          ),
          if (resuelta || perdida)
            Row(children: [
              Expanded(
                child: Text(resuelta ? '✅ ¡Correcto! La palabra es $w.' : '😮 Era $w. ¡Inténtalo otra vez!',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: resuelta ? ColoresJuego.correcto : ColoresJuego.incorrecto)),
              ),
              BotonJuego(
                texto: resuelta ? (i == widget.palabras.length - 1 ? 'Terminar' : 'Siguiente') : 'Otra vez',
                icono: resuelta ? Icons.arrow_forward_rounded : Icons.replay_rounded,
                color: resuelta ? const Color(0xFF2DB84C) : const Color(0xFF7C4DFF),
                onTap: resuelta ? siguiente : reintentar,
              ),
            ]),
        ]),
      ),
    );
  }
}

class _PintorAhorcado extends CustomPainter {
  _PintorAhorcado(this.fallos, this.max);
  final int fallos, max;
  @override
  void paint(Canvas c, Size s) {
    // Olla que se va llenando de vapor en lugar de un ahorcado: más amigable
    final l = Paint()
      ..color = const Color(0xFF5D4037)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    c.drawLine(Offset(10, s.height - 6), Offset(s.width - 10, s.height - 6), l);
    olla(c, Offset(s.width / 2, s.height - 10), 70, 0, hervor: fallos / max);
    for (var k = 0; k < fallos; k++) {
      c.drawCircle(Offset(20 + k * 14.0, 16 + (k % 2) * 8), 7, _p(const Color(0xFFFF7043)));
    }
  }

  @override
  bool shouldRepaint(covariant _PintorAhorcado o) => o.fallos != fallos;
}
