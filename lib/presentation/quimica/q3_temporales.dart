import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../ciencia/visor_3d.dart';
import '../minijuegos/base.dart';
import 'q3_comun.dart';
import 'sim_3d_estados.dart' show SimEstados3DState, EstadoMateria;

/// Química · Tema 3 · Misión 1: los cambios temporales. Cambian la forma e
/// incluso algunas propiedades del material, pero no su composición.

// ===========================================================================
// Situación: el chocolate que se derritió
// ===========================================================================

const _cafe = Color(0xFF6D4C41);

void _chocolateEn(Canvas c, Offset base, double tam, double u) =>
    bloqueQueSeDerrite(c, base, tam, u, _cafe, cuadros: true, alto: 0.55, brillo: const Color(0xFFBCAAA4));

/// Burbuja de acercamiento (lupa) con un dibujo dentro.
void _lupa(Canvas c, Offset centro, double r, void Function() dibujo, String texto) {
  c.drawCircle(centro, r + 5, Paint()..color = Colors.white);
  c.save();
  c.clipPath(Path()..addOval(Rect.fromCircle(center: centro, radius: r)));
  c.drawCircle(centro, r, Paint()..color = const Color(0xFFFFF8E1));
  dibujo();
  c.restore();
  c.drawCircle(
      centro,
      r + 5,
      Paint()
        ..color = const Color(0xFF5D4037)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4);
  textoEn(c, texto, centro.translate(0, r + 16), tam: 12, color: Colors.white, fondo: const Color(0xCC4E342E));
}

final escenasChocolate = [
  EscenaCotidiana(
    titulo: 'A la salida',
    narracion: 'Al salir de la escuela, compraste un chocolate en la tiendita. Está duro y tiene sus cuadritos marcados. Presiona «Comprar el chocolate».',
    accion: '🍫 Comprar el chocolate',
    explicacion: 'Tu chocolate es sólido: tiene forma propia, está duro y se puede partir en cuadritos.',
    dibujar: (c, s, t, u) {
      cieloYSuelo(c, s);
      sol(c, const Offset(540, 50), 22, t);
      // Escuela
      c.drawRect(const Rect.fromLTWH(30, 110, 190, 140), Paint()..color = const Color(0xFFFFCC80));
      c.drawPath(
          Path()
            ..moveTo(20, 112)
            ..lineTo(125, 60)
            ..lineTo(230, 112)
            ..close(),
          Paint()..color = const Color(0xFFD84315));
      textoEn(c, 'ESCUELA', const Offset(125, 130), tam: 14, color: Colors.white, fondo: const Color(0xFF6D4C41));
      for (var k = 0; k < 3; k++) {
        c.drawRect(Rect.fromLTWH(45 + k * 60.0, 150, 40, 32), Paint()..color = const Color(0xFF81D4FA));
      }
      c.drawRect(const Rect.fromLTWH(105, 200, 40, 50), Paint()..color = const Color(0xFF5D4037));
      // Tiendita
      c.drawRect(const Rect.fromLTWH(400, 140, 170, 110), Paint()..color = const Color(0xFFE1F5FE));
      for (var k = 0; k < 6; k++) {
        c.drawRect(Rect.fromLTWH(400 + k * 28.3, 125, 28.3, 22), Paint()..color = k.isEven ? const Color(0xFFE53935) : Colors.white);
      }
      textoEn(c, 'Tiendita', const Offset(485, 165), tam: 13, color: Colors.white, fondo: const Color(0xFF1565C0));
      c.drawRect(const Rect.fromLTWH(410, 210, 150, 40), Paint()..color = const Color(0xFF8D6E63));
      estudiante(c, Offset(300 + u * 60, 262), t, caminando: u > 0 && u < 1);
      // El chocolate pasa del mostrador a la mano
      final p = Offset.lerp(const Offset(470, 208), Offset(338 + u * 60, 214), u)!;
      _chocolateEn(c, p, 34, 0);
      if (u >= 1) _lupa(c, const Offset(250, 90), 46, () => _chocolateEn(c, const Offset(250, 104), 66, 0), 'Sólido y duro');
    },
  ),
  EscenaCotidiana(
    titulo: 'Camino a casa',
    narracion: 'Guardaste el chocolate en la bolsa del pantalón y caminaste a casa bajo el sol del mediodía. Presiona «Caminar bajo el sol».',
    accion: '☀️ Caminar bajo el sol',
    pregunta: '¿Qué le pasó al chocolate con el calor?',
    opciones: ['Se derritió: pasó de sólido a líquido', 'Se convirtió en otro material', 'Desapareció'],
    explicacion: 'El calor derritió el chocolate: cambió su forma y su dureza, pero sigue siendo chocolate.',
    dibujar: (c, s, t, u) {
      cieloYSuelo(c, s, cielo: Color.lerp(const Color(0xFF81D4FA), const Color(0xFFFFB74D), u)!, suelo: const Color(0xFFD7CCC8));
      sol(c, const Offset(90, 60), 26 + u * 10, t, fuerza: 1 + u);
      // Ondas de calor
      final onda = Paint()
        ..color = Colors.white.withValues(alpha: 0.35 * u)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      for (var k = 0; k < 4; k++) {
        final y = 200 - k * 30.0 - (t * 20 % 30);
        c.drawPath(
            Path()
              ..moveTo(40, y)
              ..cubicTo(80, y - 8, 120, y + 8, 160, y),
            onda);
      }
      // Casas al fondo
      for (var k = 0; k < 4; k++) {
        c.drawRect(Rect.fromLTWH(160 + k * 110.0, 180, 80, 72),
            Paint()..color = [const Color(0xFFFFE082), const Color(0xFFA5D6A7), const Color(0xFFF48FB1), const Color(0xFF90CAF9)][k]);
      }
      estudiante(c, Offset(140 + u * 160, 262), t, caminando: u > 0 && u < 1);
      termometro(c, const Offset(40, 300), 110, 22 + u * 13);
      _lupa(c, const Offset(500, 110), 66, () => _chocolateEn(c, const Offset(500, 140), 76, u), u < 0.5 ? 'Se pone blando…' : '¡Se derritió!');
    },
  ),
  EscenaCotidiana(
    titulo: 'En casa',
    narracion: 'En casa sacaste el chocolate derretido y lo metiste al refrigerador. Presiona «Meter al refrigerador» y observa.',
    accion: '❄️ Meter al refrigerador',
    pregunta: 'Después de enfriarse, ¿sigue siendo chocolate?',
    opciones: ['Sí: cambió su forma, pero sigue siendo chocolate', 'No: ahora es otro material', 'No: ahora es agua'],
    explicacion: '¡Es un cambio temporal! Cambiaron su forma y su dureza, pero no su composición: volvió a ser chocolate sólido.',
    dibujar: (c, s, t, u) {
      cocina(c, s);
      refrigerador(c, const Rect.fromLTWH(380, 30, 190, 230), t);
      termometro(c, const Offset(330, 230), 100, 30 - u * 26, min: -10, max: 40);
      // El plato con el chocolate entra al refrigerador
      final p = Offset.lerp(const Offset(130, 250), const Offset(475, 165), Curves.easeInOut.transform(math.min(1, u * 1.6)))!;
      c.drawOval(Rect.fromCenter(center: p.translate(0, 2), width: 110, height: 22), Paint()..color = Colors.white);
      final sol = math.max(0.0, (u - 0.6) / 0.4);
      // Charco que se endurece: mismo color, ahora mate y con escarcha
      charco(c, p, 96, Color.lerp(_cafe.withValues(alpha: 0.95), const Color(0xFF4E342E), sol)!);
      if (sol > 0.5) {
        textoEn(c, '¡Sólido otra vez!', p.translate(0, -30), tam: 12, color: Colors.white, fondo: const Color(0xCC2E7D32));
      }
      _lupa(c, const Offset(160, 100), 56, () {
        charco(c, const Offset(160, 120), 90, Color.lerp(_cafe, const Color(0xFF4E342E), sol)!);
        if (sol > 0.3) {
          for (var k = 0; k < 4; k++) {
            dibujarEmoji(c, '❄️', Offset(130 + k * 20.0, 88 + (k % 2) * 8), 10 * sol);
          }
        }
      }, sol < 0.5 ? 'Líquido…' : 'Duro, con otra forma');
    },
  ),
];

// ===========================================================================
// Explicación interactiva: ¿qué cambia y qué no cambia?
// ===========================================================================

class EjemploTemporal {
  const EjemploTemporal(this.clave, this.emoji, this.nombre, this.cambio, this.forma, this.propiedad, this.color);
  final String clave, emoji, nombre, cambio, forma, propiedad;
  final Color color;
}

const ejemplosTemporal = [
  EjemploTemporal('hielo', '🧊', 'Hielo', 'El hielo se derrite y se vuelve agua; si lo congelas, vuelve a ser hielo.', 'Cambia', 'Cambia: de duro a líquido',
      Color(0xFF4FC3F7)),
  EjemploTemporal(
      'chocolate', '🍫', 'Chocolate', 'Con calor se ablanda y se derrite; al enfriarse se endurece otra vez.', 'Cambia', 'Cambia: de duro a blando', _cafe),
  EjemploTemporal('plastilina', '🟢', 'Plastilina', 'La moldeas como gusano o como bolita: solo cambia su forma.', 'Cambia', 'No cambia', Color(0xFF66BB6A)),
  EjemploTemporal(
      'liga', '⭕', 'Liga', 'Al estirarla se hace larga y delgada; al soltarla regresa a su tamaño.', 'Cambia', 'Cambia: se pone tensa', Color(0xFFEF6C00)),
];

class ExplicaTemporal extends StatefulWidget {
  const ExplicaTemporal({super.key, required this.actividad, this.color = const Color(0xFF00ACC1)});
  final String actividad;
  final Color color;
  @override
  State<ExplicaTemporal> createState() => ExplicaTemporalState();
}

class ExplicaTemporalState extends State<ExplicaTemporal> {
  int ejemplo = 0;
  double u = 0;
  final _llego = <int>{};
  final vistos = <int>{};
  int? respuesta;
  bool _fin = false;

  bool get todos => vistos.length == ejemplosTemporal.length;

  void elegir(int i) => setState(() {
        ejemplo = i;
        u = 0;
      });

  void mover(double v) {
    setState(() {
      u = v;
      if (u >= 0.95) _llego.add(ejemplo);
      if (u <= 0.05 && _llego.contains(ejemplo) && vistos.add(ejemplo)) HapticFeedback.mediumImpact();
    });
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Cambios temporales!',
        mensaje: 'En un cambio temporal cambian la forma y hasta algunas propiedades, pero no la composición: el material sigue siendo el mismo.');
  }

  @override
  Widget build(BuildContext context) {
    final e = ejemplosTemporal[ejemplo];
    final zati = todos
        ? 'Un cambio temporal transforma la forma e incluso algunas propiedades de un material, pero NO su composición. ¡Por eso puede regresar!'
        : u < 0.05
            ? '${e.emoji} ${e.nombre}: mueve la barra para transformarlo y luego regrésala al inicio. Mira la lupa: ¿cambian sus partículas?'
            : '${e.cambio} Mira la lupa: ¡son las mismas partículas! Su composición no cambia.';
    return marcoQ3(
      seccion: '2. Explicación',
      titulo: '¿Qué es un cambio temporal?',
      color: widget.color,
      zati: zati,
      tituloPanel: todos ? 'Piensa' : 'Transforma y regresa (${vistos.length}/4)',
      icono: todos ? Icons.psychology_rounded : Icons.touch_app_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(spacing: 4, runSpacing: 4, children: [
          for (var i = 0; i < ejemplosTemporal.length; i++)
            botonAccion(
                '${ejemplosTemporal[i].emoji} ${ejemplosTemporal[i].nombre}${vistos.contains(i) ? ' ✅' : ''}', ejemplosTemporal[i].color, () => elegir(i),
                parpadea: !vistos.contains(i) && i != ejemplo),
        ]),
        const SizedBox(height: 4),
        filaResultado('📐', 'Forma', e.forma, widget.color),
        filaResultado('✋', 'Propiedades', e.propiedad.split(':').first, widget.color),
        filaResultado('🧩', 'Composición', 'No cambia', ColoresJuego.correcto),
        if (todos)
          PreguntaQ3(
            titulo: 'En un cambio temporal, ¿qué NO cambia?',
            opciones: const ['Su composición (de qué está hecho)', 'Su forma', 'Su tamaño'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
        if (respuesta != null && respuesta != 0)
          const Text('🤔 La forma sí cambió. ¿Qué siguió igual en la lupa?',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ColoresJuego.incorrecto)),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorTemporal(e, u, t), size: Size.infinite)),
      abajo: Row(children: [
        const Text('Original', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
        Expanded(
          child: Slider(
            key: const ValueKey('barra_temporal'),
            value: u,
            activeColor: e.color,
            onChanged: mover,
          ),
        ),
        const Text('Transformado', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
      ]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorTemporal extends CustomPainter {
  _PintorTemporal(this.e, this.u, this.t);
  final EjemploTemporal e;
  final double u, t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF8E1));
    c.drawRect(Rect.fromLTWH(0, 250, 300, 100), Paint()..color = const Color(0xFFBCAAA4));
    final base = const Offset(150, 255);
    switch (e.clave) {
      case 'hielo':
      case 'chocolate':
        if (u > 0.05) sol(c, const Offset(60, 60), 20, t, fuerza: u);
        dibujarMaterial(c, e.clave, base, 90, u);
      case 'plastilina':
        // De bolita a gusano: las mismas bolitas, acomodadas distinto
        for (var k = 0; k < 9; k++) {
          final bolita = base + Offset(math.cos(k * 0.7) * 22 * (k / 9), -45 + math.sin(k * 0.7) * 22 * (k / 9));
          final gusano = base + Offset(-110 + k * 27.0, -22 + math.sin(k * 0.9 + t * 2) * 8);
          c.drawCircle(Offset.lerp(bolita, gusano, u)!, 26 - u * 8, Paint()..color = e.color);
        }
        c.drawCircle(Offset.lerp(base.translate(-8, -60), base.translate(-118, -30), u)!, 6, Paint()..color = Colors.white54);
      case 'liga':
        final ancho = 70 + u * 160, alto = 46 - u * 30;
        c.drawOval(
            Rect.fromCenter(center: base.translate(0, -80), width: ancho, height: alto),
            Paint()
              ..color = e.color
              ..style = PaintingStyle.stroke
              ..strokeWidth = 9 - u * 4);
        if (u > 0.05) {
          dibujarEmoji(c, '👈', base.translate(-ancho / 2 - 22, -80), 30);
          dibujarEmoji(c, '👉', base.translate(ancho / 2 + 22, -80), 30);
        }
    }
    textoEn(c, '${e.emoji} ${e.nombre}${u > 0.5 ? ' transformado' : ''}', const Offset(150, 24), tam: 15, color: Colors.white, fondo: oscurecer(e.color, 0.2));
    // Lupa con las partículas
    final centro = const Offset(455, 165);
    c.drawCircle(centro, 125, Paint()..color = Colors.white);
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: centro, radius: 118)));
    c.drawCircle(centro, 118, Paint()..color = const Color(0xFF263238));
    final suelta = e.clave == 'hielo' || e.clave == 'chocolate' ? u : u * 0.35;
    particulasMaterial(c, Rect.fromCenter(center: centro, width: 220, height: 200), t, suelta, e.color);
    c.restore();
    c.drawCircle(
        centro,
        125,
        Paint()
          ..color = oscurecer(e.color, 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6);
    textoEn(c, '🔎 Sus partículas: ¡siempre las mismas 16!', centro.translate(0, 148), tam: 12, color: Colors.white, fondo: const Color(0xCC263238));
    c.drawLine(
        const Offset(250, 160),
        const Offset(330, 160),
        Paint()
          ..color = Colors.black26
          ..strokeWidth = 3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Laboratorio: Transformaciones de la materia (placa caliente y cámara fría)
// ===========================================================================

class MaterialLab {
  const MaterialLab(this.clave, this.nombre, this.emoji, this.verbo, this.observacion, this.temporal);
  final String clave, nombre, emoji, verbo, observacion;
  final bool temporal;
}

const materialesLab = [
  MaterialLab('hielo', 'Hielo', '🧊', 'Calentar', 'Se derrite y vuelve a congelarse', true),
  MaterialLab('cera', 'Cera', '🕯️', 'Calentar', 'Pasa de sólido a líquido y viceversa', true),
  MaterialLab('chocolate', 'Chocolate', '🍫', 'Calentar', 'Se derrite y vuelve a solidificarse', true),
  MaterialLab('huevo', 'Huevo', '🥚', 'Cocinar', 'No recupera sus características', false),
  MaterialLab('pan', 'Masa de pan', '🍞', 'Hornear', 'Se transforma en pan', false),
];

class LabTransformaciones extends StatefulWidget {
  const LabTransformaciones({super.key, required this.actividad, this.color = const Color(0xFF00ACC1)});
  final String actividad;
  final Color color;
  @override
  State<LabTransformaciones> createState() => LabTransformacionesState();
}

class LabTransformacionesState extends State<LabTransformaciones> with TickerProviderStateMixin {
  int? actual;

  /// 0 = en la placa, 1 = ya se calentó, 2 = ya se enfrió.
  int fase = 0;
  late final AnimationController calor = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..addListener(_r);
  late final AnimationController frio = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..addListener(_r);
  final hechos = <int>{};
  int? clasificacion, conclusion;
  String? pista;
  bool _fin = false;

  void _r() => setState(() {});
  bool get listo => hechos.length == materialesLab.length;

  @override
  void dispose() {
    calor.dispose();
    frio.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (hechos.contains(i) || (actual != null && fase > 0 && fase < 2) || calor.isAnimating || frio.isAnimating) return;
    HapticFeedback.selectionClick();
    setState(() {
      actual = i;
      fase = 0;
      clasificacion = null;
      pista = null;
    });
    calor.value = 0;
    frio.value = 0;
  }

  Future<void> calentar() async {
    if (actual == null || fase != 0) return;
    HapticFeedback.lightImpact();
    await calor.forward(from: 0);
    if (mounted) setState(() => fase = 1);
  }

  Future<void> enfriar() async {
    if (fase != 1) return;
    HapticFeedback.lightImpact();
    await frio.forward(from: 0);
    if (mounted) setState(() => fase = 2);
  }

  void clasificar(bool temporal) {
    final m = materialesLab[actual!];
    if (temporal == m.temporal) {
      HapticFeedback.mediumImpact();
      setState(() {
        hechos.add(actual!);
        actual = null;
        pista = null;
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() => pista = m.temporal
          ? '🤔 Mira bien: ¿${m.nombre.toLowerCase()} volvió a ser como antes al enfriarse? Si regresa, es temporal.'
          : '🤔 Al enfriarse, ¿${m.nombre.toLowerCase()} volvió a ser como antes? Si ya no regresa, es permanente.');
    }
  }

  void tocar(Offset p) {
    for (var k = 0; k < materialesLab.length; k++) {
      if ((p - Offset(70 + k * 115.0, 62)).distance < 45) return elegir(k);
    }
    if ((p - const Offset(180, 270)).distance < 80) calentar();
    if (Rect.fromLTWH(380, 120, 200, 200).contains(p)) enfriar();
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Transformaciones de la materia!',
        mensaje: 'El hielo, la cera y el chocolate regresan a como eran (cambio temporal). El huevo y el pan ya no regresan (cambio permanente).');
  }

  @override
  Widget build(BuildContext context) {
    final m = actual == null ? null : materialesLab[actual!];
    final zati = listo
        ? '¡Probaste todos! Responde la pregunta para terminar.'
        : pista ??
            (m == null
                ? 'Toca un material del estante para ponerlo en la placa caliente.'
                : fase == 0
                    ? '${m.emoji} ${m.nombre} está en la placa. Presiona «${m.verbo}».'
                    : fase == 1
                        ? '¡Mira cómo cambió! Ahora mételo a la cámara de enfriamiento.'
                        : m.temporal
                            ? '¿Volvió a ser como antes? Decide: ¿temporal o permanente?'
                            : 'Aunque se enfrió, ¿regresó a como era? Decide: ¿temporal o permanente?');
    return marcoQ3(
      seccion: '3. Laboratorio',
      titulo: 'Transformaciones de la materia',
      color: widget.color,
      zati: zati,
      tituloPanel: 'Resultados (${hechos.length}/5)',
      icono: Icons.table_chart_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final k in hechos)
          filaResultado(materialesLab[k].emoji, '${materialesLab[k].nombre}: ${materialesLab[k].observacion}',
              materialesLab[k].temporal ? 'Temporal' : 'Permanente', materialesLab[k].temporal ? const Color(0xFF00ACC1) : const Color(0xFFE53935)),
        if (hechos.isEmpty) const Text('Aquí aparecerá lo que observes de cada material.', style: TextStyle(fontSize: 12)),
        if (listo)
          PreguntaQ3(
            titulo: '¿Qué materiales recuperaron su estado original?',
            opciones: const ['Hielo, cera y chocolate', 'Huevo y masa de pan', 'Todos'],
            color: widget.color,
            elegida: conclusion == 0 ? 0 : null,
            onElegir: (i) => setState(() => conclusion = i),
          ),
        if (conclusion != null && conclusion != 0)
          const Text('🤔 Revisa tu tabla: ¿cuáles dicen «Temporal»?',
              style: TextStyle(fontSize: 12, color: ColoresJuego.incorrecto, fontWeight: FontWeight.w700)),
      ]),
      centro: GestureDetector(
        onTapUp: (d) => tocar(d.localPosition),
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorLab(this, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        if (m != null && fase == 0) botonAccion('🔥 ${m.verbo}', const Color(0xFFE64A19), calor.isAnimating ? null : calentar, parpadea: true),
        if (m != null && fase == 1) botonAccion('❄️ A la cámara de enfriamiento', const Color(0xFF0288D1), frio.isAnimating ? null : enfriar, parpadea: true),
        if (m != null && fase == 2) ...[
          botonAccion('🔁 Temporal', const Color(0xFF00ACC1), () => clasificar(true)),
          botonAccion('⛔ Permanente', const Color(0xFFE53935), () => clasificar(false)),
        ],
      ]),
      alTerminar: conclusion == 0 ? terminar : null,
    );
  }
}

class _PintorLab extends CustomPainter {
  _PintorLab(this.s, this.t);
  final LabTransformacionesState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    c.drawRect(Offset.zero & z, Paint()..color = const Color(0xFFE0F7FA));
    // Estante
    c.drawRect(const Rect.fromLTWH(10, 100, 588, 10), Paint()..color = const Color(0xFF8D6E63));
    for (var k = 0; k < materialesLab.length; k++) {
      final m = materialesLab[k];
      final p = Offset(70 + k * 115.0, 100);
      final usado = s.hechos.contains(k) || s.actual == k;
      if (!usado && m.clave == 'huevo') {
        // Huevo entero, con cascarón
        c.drawOval(Rect.fromCenter(center: p.translate(0, -22), width: 34, height: 44), Paint()..color = const Color(0xFFF3E0C7));
        c.drawOval(Rect.fromCenter(center: p.translate(-6, -32), width: 8, height: 12), Paint()..color = Colors.white54);
      } else if (!usado) {
        dibujarMaterial(c, m.clave, p, 42, 0);
      } else if (s.hechos.contains(k)) {
        textoEn(c, '✅', p.translate(0, -24), tam: 22);
      }
      textoEn(c, m.nombre, p.translate(0, -78), tam: 11, color: Colors.white, fondo: s.actual == k ? const Color(0xFFE64A19) : const Color(0xCC455A64));
    }
    // Mesa
    c.drawRect(const Rect.fromLTWH(0, 320, 608, 30), Paint()..color = const Color(0xFF78909C));
    // Placa caliente
    final calor = s.calor.value;
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(95, 290, 170, 30), const Radius.circular(8)), Paint()..color = const Color(0xFF455A64));
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(105, 280, 150, 12), const Radius.circular(6)),
        Paint()..color = Color.lerp(const Color(0xFF90A4AE), const Color(0xFFFF5722), s.fase == 0 ? calor : 0)!);
    textoEn(c, '🔥 Placa caliente', const Offset(180, 305), tam: 11, color: Colors.white);
    if (s.calor.isAnimating) {
      for (var k = 0; k < 6; k++) {
        final y = 270 - ((t * 60 + k * 25) % 100);
        c.drawCircle(Offset(120 + k * 25.0, y), 3, Paint()..color = const Color(0x88FF7043));
      }
    }
    // Cámara de enfriamiento
    final camara = const Rect.fromLTWH(390, 130, 180, 190);
    c.drawRRect(RRect.fromRectAndRadius(camara, const Radius.circular(14)), Paint()..color = const Color(0xFFCFD8DC));
    c.drawRRect(RRect.fromRectAndRadius(camara.deflate(12), const Radius.circular(10)), Paint()..color = const Color(0xFF81D4FA));
    for (var k = 0; k < 7; k++) {
      dibujarEmoji(c, '❄️', Offset(camara.left + 24 + (k * 37) % 140, camara.top + 20 + ((t * 25 + k * 31) % 150)), 11);
    }
    textoEn(c, '❄️ Cámara de enfriamiento', Offset(camara.center.dx, camara.top - 10), tam: 11, color: Colors.white, fondo: const Color(0xFF0277BD));
    // Termómetro
    final grados = s.actual == null ? 22.0 : (s.fase == 0 ? 22 + calor * 70 : 92 - s.frio.value * 88);
    termometro(c, const Offset(330, 300), 120, grados, min: -10, max: 100);
    // El material
    if (s.actual != null) {
      final m = materialesLab[s.actual!];
      final f = Curves.easeInOut.transform(s.frio.value);
      final pos = Offset.lerp(const Offset(180, 282), Offset(camara.center.dx, camara.bottom - 18), math.min(1, f * 1.8))!;
      final u = m.temporal ? calor * (1 - f) : calor;
      if (m.clave == 'hielo' || m.clave == 'chocolate' || m.clave == 'cera') {
        // Un recipiente para que el líquido no se escurra
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: pos.translate(0, -4), width: 110, height: 12), const Radius.circular(6)),
            Paint()..color = Colors.white70);
      }
      dibujarMaterial(c, m.clave, pos.translate(0, -8), 62, u);
      if (m.clave == 'pan' && calor > 0.2 && s.fase == 0) {
        for (var k = 0; k < 3; k++) {
          c.drawCircle(pos.translate(-20 + k * 20.0, -70 - (t * 30 + k * 10) % 30), 6, Paint()..color = const Color(0x55FFFFFF));
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Animación 3D: ¿por qué derretir es un cambio temporal?
// ===========================================================================

const _materiales3d = [
  ('Hielo', '🧊', Color(0xFF81D4FA)),
  ('Chocolate', '🍫', Color(0xFF6D4C41)),
  ('Cera', '🕯️', Color(0xFFFFF176)),
];

class Sim3DTemporal extends StatefulWidget {
  const Sim3DTemporal({super.key, required this.actividad, this.color = const Color(0xFF00ACC1)});
  final String actividad;
  final Color color;
  @override
  State<Sim3DTemporal> createState() => Sim3DTemporalState();
}

class Sim3DTemporalState extends State<Sim3DTemporal> with SingleTickerProviderStateMixin {
  int material = 0;
  late final AnimationController derretir = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..addListener(_r);
  final calentados = <int>{};
  final vistos = <int>{};
  int? respuesta;
  bool _fin = false;

  void _r() => setState(() {});
  bool get todos => vistos.length == _materiales3d.length;

  @override
  void dispose() {
    derretir.dispose();
    super.dispose();
  }

  void elegir(int i) {
    setState(() => material = i);
    derretir.value = 0;
  }

  Future<void> calentar() async {
    HapticFeedback.lightImpact();
    await derretir.forward();
    if (mounted) setState(() => calentados.add(material));
  }

  Future<void> enfriar() async {
    HapticFeedback.lightImpact();
    await derretir.reverse();
    if (mounted && calentados.contains(material)) setState(() => vistos.add(material));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Lo viste en 3D!',
        mensaje: 'Al derretirse, las partículas solo se separan y se mueven más; al enfriarse se vuelven a acomodar. Son las mismas: por eso es temporal.');
  }

  Escena3D _escena() {
    final (nombre, _, color) = _materiales3d[material];
    final u = Curves.easeInOut.transform(derretir.value);
    final lado = 0.55;
    final ancho = lado * (1 + u * 0.9), alto = lado * (1 - u * 0.82);
    return Escena3D(
      distancia: 6,
      fondo: const [Color(0xC8102A43), Color(0xC82B4F73)],
      objetos: [
        Objeto3D(id: 'placa', malla: mallaCilindro(), color: const Color(0xFF546E7A), escala: const V3(1.25, 0.1, 1.25), posicion: const V3(-1.3, -0.9, 0)),
        Objeto3D(
            id: 'resistencia',
            malla: mallaCilindro(),
            color:
                Color.lerp(const Color(0xFF78909C), const Color(0xFFFF5722), derretir.isAnimating && derretir.status == AnimationStatus.forward ? 1 : u * 0.6)!,
            escala: const V3(1.0, 0.03, 1.0),
            posicion: const V3(-1.3, -0.78, 0),
            brillo: 0.6),
        Objeto3D(
            id: 'bloque',
            malla: u > 0.6 ? mallaCilindro() : mallaCaja(),
            color: color,
            opacidad: 0.95,
            escala: V3(ancho, alto, ancho),
            posicion: V3(-1.3, -0.75 + alto, 0)),
        Objeto3D(
            id: 'lupa',
            malla: Malla.esfera(),
            color: const Color(0xFFB3E5FC),
            escala: const V3(0.95, 0.95, 0.95),
            posicion: const V3(1.35, 0, 0),
            opacidad: 0.14),
      ],
      particulas: (t) => [
        for (var i = 0; i < 27; i++)
          Particula3D(
              V3.lerp(SimEstados3DState.posEn(EstadoMateria.solido, i, t), SimEstados3DState.posEn(EstadoMateria.liquido, i, t), u) * 0.8 +
                  const V3(1.35, 0.15, 0),
              color,
              0.1),
        // Rayita que une el bloque con su lupa
        for (var k = 0; k < 6; k++) Particula3D(V3(-0.6 + k * 0.17, 0.1 + k * 0.01, 0), const Color(0x66FFFFFF), 0.025),
        if (nombre == 'Hielo' && u > 0.1)
          for (var k = 0; k < 4; k++) Particula3D(V3(-1.3 + math.sin(t * 2 + k) * 0.6, -0.65, math.cos(t * 2 + k) * 0.6), const Color(0x8829B6F6), 0.06),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final (nombre, emoji, _) = _materiales3d[material];
    final u = derretir.value;
    final zati = todos
        ? '¡Lo viste con los tres! Las partículas no cambian: solo se acomodan distinto.'
        : u < 0.05
            ? '$emoji $nombre sólido: sus partículas están juntas y ordenadas, solo vibran. Presiona «Calentar».'
            : u > 0.95
                ? '¡$nombre líquido! Las partículas se separan un poco y se deslizan. ¿Son otras partículas? No: son las mismas. Ahora presiona «Enfriar».'
                : 'Observa la lupa: las mismas partículas cambian su orden…';
    return marcoQ3(
      seccion: '4. Animación 3D',
      titulo: '¿Por qué es un cambio temporal?',
      color: widget.color,
      zati: zati,
      tituloPanel: todos ? 'Piensa' : 'Calienta y enfría (${vistos.length}/3)',
      icono: todos ? Icons.psychology_rounded : Icons.view_in_ar_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(children: [
          for (var i = 0; i < _materiales3d.length; i++)
            botonAccion(
                '${_materiales3d[i].$2} ${_materiales3d[i].$1}${vistos.contains(i) ? ' ✅' : ''}', widget.color, derretir.isAnimating ? null : () => elegir(i)),
        ]),
        if (todos)
          PreguntaQ3(
            titulo: '¿Por qué derretir es un cambio temporal?',
            opciones: const ['Las partículas son las mismas; solo cambia su orden y movimiento', 'Se forman partículas nuevas', 'Las partículas desaparecen'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
        if (respuesta != null && respuesta != 0)
          const Text('🤔 Mira la lupa otra vez: ¿apareció alguna partícula nueva?',
              style: TextStyle(fontSize: 12, color: ColoresJuego.incorrecto, fontWeight: FontWeight.w700)),
      ]),
      centro: Visor3D(
        escena: _escena(),
        etiquetas: {'bloque': nombre, 'lupa': '🔎 Sus partículas'},
        yaw: 0.25,
        pitch: -0.3,
        ayuda: 'Arrastra para girar',
      ),
      abajo: Wrap(children: [
        botonAccion('🔥 Calentar', const Color(0xFFE64A19), derretir.isAnimating || u > 0.95 ? null : calentar, parpadea: u < 0.05),
        botonAccion('❄️ Enfriar', const Color(0xFF0288D1), derretir.isAnimating || u < 0.05 ? null : enfriar, parpadea: u > 0.95),
      ]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

// ===========================================================================
// Juego (Flame): Guardián del frío
// ===========================================================================

class Ranura {
  Ranura(this.clave);
  String clave;
  double u = 0;
  bool derretido = false;
}

const _clavesJuego = ['hielo', 'chocolate', 'cera', 'paleta', 'mantequilla'];

class ModeloGuardianFrio extends ModeloJuego {
  static const meta = 10;
  static const yBase = 300.0;
  final ranuras = <Ranura>[];
  double nube = anchoJuego / 2, tiempo = 0;

  static double xDe(int k) => 70 + k * 117.0;

  @override
  void reiniciar() {
    ranuras
      ..clear()
      ..addAll([for (final k in _clavesJuego) Ranura(k)]);
    for (var k = 0; k < ranuras.length; k++) {
      ranuras[k].u = 0.1 + k * 0.08;
    }
    nube = anchoJuego / 2;
    tiempo = 0;
  }

  void moverA(Offset p) => nube = p.dx.clamp(40, anchoJuego - 40);

  bool enfriando(int k) => (xDe(k) - nube).abs() < 52;

  @override
  void paso(double dt) {
    tiempo += dt;
    final calor = 0.035 + math.min(0.05, tiempo * 0.0015);
    for (var k = 0; k < ranuras.length; k++) {
      final r = ranuras[k];
      if (enfriando(k)) {
        r.u = math.max(0, r.u - 1.2 * dt);
        if (r.u == 0 && r.derretido) {
          r.derretido = false;
          puntos++;
          efecto(Offset(xDe(k), yBase - 70), const Color(0xFF4FC3F7), '¡Sólido otra vez!');
          if (puntos >= meta) return terminar(true);
          notifyListeners();
        }
      } else {
        r.u += calor * (0.7 + ((k * 37) % 10) / 15) * dt;
        if (r.u >= 0.45) r.derretido = true;
        if (r.u >= 1) {
          errores++;
          efecto(Offset(xDe(k), yBase - 20), const Color(0xFFFF7043), '¡Se escurrió!');
          r
            ..u = 0
            ..derretido = false
            ..clave = _clavesJuego[azar.nextInt(_clavesJuego.length)];
          notifyListeners();
        }
      }
    }
  }

  @override
  int get estrellas => errores <= 2 ? 3 : (errores <= 5 ? 2 : 1);

  @override
  String get marcador => '❄️ Recuperados: $puntos/$meta\n💧 Se escurrieron: $errores';

  @override
  String get mensaje {
    if (terminado) {
      return '¡Excelente guardián! Todo lo que derretía el sol volvió a ser sólido con el frío. Derretir y solidificar son cambios temporales.';
    }
    if (!jugando) {
      return 'El sol derrite el hielo, el chocolate, la cera, la paleta y la mantequilla. Mueve la nube fría ❄️ sobre lo que se derrite para que vuelva a ser sólido.';
    }
    final peor = ranuras.reduce((a, b) => a.u > b.u ? a : b);
    return peor.u > 0.7 ? '¡Rápido! ${_nombre(peor.clave)} está a punto de escurrirse.' : 'El calor lo derrite y el frío lo regresa: ¡es el mismo material!';
  }

  static String _nombre(String c) => switch (c) {
        'hielo' => 'El hielo',
        'chocolate' => 'El chocolate',
        'cera' => 'La cera',
        'paleta' => 'La paleta',
        _ => 'La mantequilla',
      };
}

void _dibujarRanura(Canvas c, Ranura r, Offset base, double t) {
  switch (r.clave) {
    case 'paleta':
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(base.dx - 3, base.dy - 18, 6, 18), const Radius.circular(2)), Paint()..color = const Color(0xFFD7A15A));
      bloqueQueSeDerrite(c, base.translate(0, -14), 34, r.u, const Color(0xFFEC407A), alto: 1.4);
    case 'mantequilla':
      bloqueQueSeDerrite(c, base, 46, r.u, const Color(0xFFFFE082), alto: 0.6);
    default:
      dibujarMaterial(c, r.clave, base, 46, r.u);
  }
  // Barra de qué tan derretido está
  final barra = Rect.fromLTWH(base.dx - 34, base.dy + 12, 68, 8);
  c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(4)), Paint()..color = Colors.white24);
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(barra.left, barra.top, barra.width * r.u.clamp(0, 1), 8), const Radius.circular(4)),
      Paint()..color = Color.lerp(const Color(0xFF4FC3F7), const Color(0xFFFF5722), r.u)!);
}

List<Component> capasGuardianFrio(ModeloGuardianFrio m) => [
      CapaJuego((c) {
        c.drawRect(
            const Rect.fromLTWH(0, 0, anchoJuego, altoJuego),
            Paint()
              ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFB74D), Color(0xFFFFE0B2)])
                  .createShader(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego)));
        sol(c, const Offset(560, 40), 24, m.tiempo, fuerza: 1.5);
        c.drawRect(const Rect.fromLTWH(0, ModeloGuardianFrio.yBase, anchoJuego, 50), Paint()..color = const Color(0xFF8D6E63));
        c.drawRect(const Rect.fromLTWH(0, ModeloGuardianFrio.yBase, anchoJuego, 6), Paint()..color = const Color(0xFFBCAAA4));
        for (var k = 0; k < m.ranuras.length; k++) {
          _dibujarRanura(c, m.ranuras[k], Offset(ModeloGuardianFrio.xDe(k), ModeloGuardianFrio.yBase), m.tiempo);
        }
      }),
      ActorJuego(() => Offset(m.nube, 70), (c) {
        // Rayo frío
        final rayo = Path()
          ..moveTo(-16, 10)
          ..lineTo(16, 10)
          ..lineTo(44, ModeloGuardianFrio.yBase - 70)
          ..lineTo(-44, ModeloGuardianFrio.yBase - 70)
          ..close();
        c.drawPath(rayo, Paint()..color = const Color(0x5581D4FA));
        for (var k = 0; k < 6; k++) {
          final y = 20 + ((m.tiempo * 120 + k * 37) % (ModeloGuardianFrio.yBase - 100));
          dibujarEmoji(c, '❄️', Offset(math.sin(m.tiempo * 3 + k) * 22, y), 12);
        }
        for (final (dx, r) in const [(-22.0, 20.0), (0.0, 28.0), (24.0, 20.0)]) {
          c.drawCircle(Offset(dx, -4), r, Paint()..color = Colors.white);
        }
        c.drawCircle(const Offset(-8, -6), 3, Paint()..color = const Color(0xFF263238));
        c.drawCircle(const Offset(8, -6), 3, Paint()..color = const Color(0xFF263238));
      }, priority: 10),
    ];

Widget juegoGuardianFrio(String actividad, {Color color = const Color(0xFF00ACC1)}) => PantallaMiniJuego<ModeloGuardianFrio>(
      actividad: actividad,
      titulo: 'Guardián del frío',
      seccion: '5. Juego',
      color: color,
      crearModelo: ModeloGuardianFrio.new,
      capas: capasGuardianFrio,
      aprendizaje: 'Con calor el material se derrite y con frío vuelve a ser sólido: es el mismo material. ¡Es un cambio temporal!',
      alTocar: (m, p) => m.moverA(p),
      alArrastrar: (m, p) => m.moverA(p),
      control: AccionControl.mover,
      flechas: true,
      meta: 'Lleva la nube fría a lo que se derrite.',
    );
