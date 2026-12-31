import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 4 · Misión 4: cambios de los seres vivos a través del tiempo,
/// extinción, fósiles y cuidado de la vida actual.

// ===========================================================================
// Simulación: línea del tiempo de la vida (causas y consecuencias)
// ===========================================================================

class EventoTiempo {
  const EventoTiempo(this.cuando, this.titulo, this.emojis, this.causa, this.consecuencia, this.escena);
  final String cuando, titulo, emojis, causa, consecuencia;

  /// 0 mar antiguo · 1 dinosaurios · 2 meteorito · 3 glaciación · 4 megafauna
  /// · 5 bosque talado · 6 contaminación del agua · 7 cuidado
  final int escena;
}

const eventosTiempo = [
  EventoTiempo('Hace 500 millones de años', 'La vida en el mar', '🦑🐚', 'Los primeros animales vivían solo en el mar.',
      'Algunos, como los trilobites, se extinguieron; sus fósiles nos cuentan cómo eran.', 0),
  EventoTiempo('Hace 200 millones de años', 'Los dinosaurios', '🦕🦖', 'El clima era cálido y había grandes bosques de helechos.',
      'Dominaron la Tierra por millones de años.', 1),
  EventoTiempo('Hace 66 millones de años', 'El gran meteorito', '☄️💥', 'Un meteorito cayó en Chicxulub, Yucatán, México.',
      'El cielo se oscureció y se enfrió: se extinguieron los dinosaurios (menos los antepasados de las aves).', 2),
  EventoTiempo('Hace 20 000 años', 'La última glaciación', '🧊🦣', 'Hacía mucho frío; mamuts y perezosos gigantes vivían en México.',
      'Los animales tenían pelaje grueso para el frío.', 3),
  EventoTiempo('Hace 10 000 años', 'Adiós a la megafauna', '🦣🏹', 'El clima se calentó, cambiaron las plantas y los humanos los cazaron.',
      'Se extinguieron el mamut, el gliptodonte y el tigre dientes de sable.', 4),
  EventoTiempo(
      'Hoy', 'Bosques talados', '🪓🐆', 'Se cortan selvas y bosques para construir y sembrar.', 'El jaguar y la mariposa monarca pierden su hogar.', 5),
  EventoTiempo('Hoy', 'Agua contaminada y pesca ilegal', '🛢️🐬', 'Basura, aguas sucias y redes de pesca ilegal.',
      'La vaquita marina y el ajolote están en peligro de extinción.', 6),
  EventoTiempo('Hoy y mañana', '¡Podemos cuidarlos!', '🌱🤝', 'Áreas protegidas, reforestar, no tirar basura y no comprar animales silvestres.',
      'Muchas especies se recuperan cuando las protegemos.', 7),
];

class SimLineaTiempo extends StatefulWidget {
  const SimLineaTiempo({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<SimLineaTiempo> createState() => SimLineaTiempoState();
}

class SimLineaTiempoState extends State<SimLineaTiempo> {
  int sel = 0;
  final vistos = <int>{0};

  void ver(int i) => setState(() {
        sel = i;
        vistos.add(i);
      });

  bool get listo => vistos.length == eventosTiempo.length;

  @override
  Widget build(BuildContext context) {
    final e = eventosTiempo[sel];
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'La vida a través del tiempo', widget.color),
        Positioned(
            left: 0,
            top: 62,
            child: ZatiConGlobo(texto: '${e.cuando}: ${e.titulo}.', tamZati: 120, anchoGlobo: 228, altoGlobo: 110, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 240,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorEra(e, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 8,
          top: 300,
          width: 228,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Causa', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFBF360C))),
              Text(e.causa, style: const TextStyle(fontSize: 12.5)),
              const SizedBox(height: 4),
              const Text('Consecuencia', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF1565C0))),
              Text(e.consecuencia, style: const TextStyle(fontSize: 12.5)),
            ]),
          ),
        ),
        // Línea del tiempo
        Positioned(
          left: 240,
          top: 308,
          width: 614,
          height: 110,
          child: CustomPaint(
            painter: _PintorLinea(sel),
            child: Row(children: [
              for (var i = 0; i < eventosTiempo.length; i++)
                Expanded(
                  child: Parpadeo(
                    activo: !vistos.contains(i),
                    periodo: const Duration(milliseconds: 1300),
                    child: Rebote(
                      onTap: () => ver(i),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              color: i == sel ? const Color(0xFFFFE082) : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: widget.color, width: 2)),
                          child: Emoji(eventosTiempo[i].emojis.characters.first, tam: 22),
                        ),
                        Text(eventosTiempo[i].cuando.replaceAll('Hace ', ''),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: Colors.white, shadows: [Shadow(blurRadius: 3)])),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 432,
              child: IndicacionControl(
                  accion: AccionControl.tocar, extra: 'cada momento de la línea del tiempo (${vistos.length}/8).', color: widget.color, tam: 12)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Viajaste en el tiempo!',
                mensaje: 'Los seres vivos y su entorno cambian. Antes, el clima y la caza extinguieron especies; hoy, sobre todo, las acciones humanas.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorLinea extends CustomPainter {
  _PintorLinea(this.sel);
  final int sel;
  @override
  void paint(Canvas c, Size s) {
    c.drawRRect(RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(18)), Paint()..color = const Color(0xCC4E342E));
    c.drawLine(
        Offset(20, s.height * 0.38),
        Offset(s.width - 20, s.height * 0.38),
        Paint()
          ..color = const Color(0xFFFFE082)
          ..strokeWidth = 4);
  }

  @override
  bool shouldRepaint(_PintorLinea old) => old.sel != sel;
}

class _PintorEra extends CustomPainter {
  _PintorEra(this.e, this.t);
  final EventoTiempo e;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    final cielo = switch (e.escena) {
      0 => const Color(0xFF0277BD),
      2 => Color.lerp(const Color(0xFFFF7043), const Color(0xFF263238), (t * 0.3) % 1)!,
      3 || 4 => const Color(0xFFB3E5FC),
      6 => const Color(0xFF78909C),
      _ => const Color(0xFF81D4FA),
    };
    c.drawRect(Offset.zero & s, Paint()..color = cielo);
    if (e.escena != 0) {
      c.drawRect(Rect.fromLTWH(0, h * 0.75, w, h * 0.25),
          Paint()..color = e.escena == 3 ? Colors.white : (e.escena == 5 ? const Color(0xFFA1887F) : const Color(0xFF7CB342)));
    }
    final emojis = e.emojis.characters.toList();
    switch (e.escena) {
      case 0:
        for (var i = 0; i < 6; i++) {
          dibujarEmoji(c, i.isEven ? '🐚' : '🦑', Offset((i * 110 + t * 20) % (w + 60) - 30, h * (0.3 + (i % 3) * 0.2)), 30);
        }
      case 2:
        final k = (t * 0.3) % 1;
        dibujarEmoji(c, '☄️', Offset(w * (0.9 - k * 0.5), h * (0.1 + k * 0.6)), 50);
        if (k > 0.8) dibujarEmoji(c, '💥', Offset(w * 0.45, h * 0.72), 80);
        dibujarEmoji(c, '🦖', Offset(w * 0.2, h * 0.65), 60);
      case 3:
        for (var i = 0; i < 20; i++) {
          c.drawCircle(Offset((i * 37.0 + t * 30) % w, (i * 53.0 + t * 40) % (h * 0.75)), 3, Paint()..color = Colors.white);
        }
        dibujarEmoji(c, '🦣', Offset(w * 0.5 + math.sin(t) * 20, h * 0.62), 80);
      case 5:
        for (var i = 0; i < 6; i++) {
          dibujarEmoji(c, i < 3 ? '🌳' : '🪵', Offset(w * (0.1 + i * 0.16), h * 0.62), 50);
        }
        dibujarEmoji(c, '🐆', Offset(w * (0.8 - (t * 0.1) % 0.6), h * 0.68), 40);
      case 6:
        c.drawRect(Rect.fromLTWH(0, h * 0.5, w, h * 0.25), Paint()..color = const Color(0xFF546E7A));
        for (var i = 0; i < 5; i++) {
          dibujarEmoji(c, i.isEven ? '🛢️' : '🗑️', Offset(w * (0.1 + i * 0.2), h * 0.58 + math.sin(t + i) * 4), 26);
        }
        dibujarEmoji(c, '🐬', Offset(w * 0.5, h * 0.4), 40);
      case 7:
        for (var i = 0; i < 6; i++) {
          final crece = ((t * 0.3 + i / 6) % 1);
          dibujarEmoji(c, '🌳', Offset(w * (0.1 + i * 0.16), h * 0.68), 20 + 40 * crece);
        }
        dibujarEmoji(c, '🦋', Offset(w * 0.5 + math.cos(t) * 100, h * 0.3 + math.sin(t * 2) * 30), 30);
      default:
        for (var i = 0; i < emojis.length; i++) {
          dibujarEmoji(c, emojis[i], Offset(w * (0.35 + i * 0.3) + math.sin(t + i) * 10, h * 0.6), 70);
        }
    }
    textoEn(c, e.cuando, Offset(w * 0.18, 18), tam: 13, color: Colors.white, fondo: const Color(0xAA000000));
  }

  @override
  bool shouldRepaint(_PintorEra old) => true;
}

// ===========================================================================
// Laboratorio: modelo de fosilización y excavación
// ===========================================================================

class LabFosilizacion extends StatefulWidget {
  const LabFosilizacion({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<LabFosilizacion> createState() => LabFosilizacionState();
}

const pasosFosil = [
  ('Un pez muere y cae al fondo del lago.', 'Dejar caer'),
  ('La arena y el lodo lo cubren antes de que se descomponga.', 'Echar sedimentos'),
  ('Pasan millones de años: más capas lo aplastan y los minerales del agua ocupan el lugar del hueso.', 'Pasar el tiempo'),
  ('El lago se seca y la tierra se mueve: las capas suben y el viento y la lluvia las desgastan.', 'Erosión'),
  ('¡Ahora excava con el pincel para descubrir el fósil!', ''),
];

class LabFosilizacionState extends State<LabFosilizacion> {
  int paso = 0;
  double capas = 0;
  final limpio = <int>{}; // celdas de tierra retiradas al excavar
  static const columnas = 12, filas = 6;

  bool get excavado => limpio.length >= columnas * filas * 0.8;

  void avanzar() {
    HapticFeedback.lightImpact();
    setState(() {
      if (paso == 1 && capas < 3) {
        capas++;
        if (capas < 3) return;
      }
      paso++;
    });
  }

  void excavar(Offset p, Size s) {
    if (paso < 4) return;
    final c = (p.dx / s.width * columnas).floor();
    final f = (p.dy / s.height * filas).floor();
    setState(() {
      for (var dc = -1; dc <= 1; dc++) {
        for (var df = -1; df <= 1; df++) {
          final cc = c + dc, ff = f + df;
          if (cc >= 0 && cc < columnas && ff >= 0 && ff < filas) limpio.add(ff * columnas + cc);
        }
      }
    });
  }

  /// Para pruebas: excava todo.
  void excavarTodo() => setState(() {
        for (var i = 0; i < columnas * filas; i++) {
          limpio.add(i);
        }
      });

  @override
  Widget build(BuildContext context) {
    final (texto, boton) = pasosFosil[paso.clamp(0, 4)];
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', paso < 4 ? 'Modelo de fosilización' : 'Excava el fósil', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: excavado
                ? '¡Encontraste el fósil de un pez! Los fósiles son restos o huellas de seres vivos del pasado conservados en las rocas. Nos ayudan a saber cómo era la vida antes.'
                : '${paso < 4 ? 'Paso ${paso + 1}: ' : ''}$texto${paso == 1 ? ' (capas: ${capas.round()}/3)' : ''}',
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 190,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 350,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LayoutBuilder(
              builder: (_, cons) => GestureDetector(
                onPanUpdate: (d) => excavar(d.localPosition, cons.biggest),
                onTapDown: (d) => excavar(d.localPosition, cons.biggest),
                child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorFosil(paso, capas, limpio, t), size: Size.infinite)),
              ),
            ),
          ),
        ),
        if (paso < 4)
          Positioned(
              left: 640, top: 420, child: Parpadeo(child: BotonJuego(texto: boton, icono: Icons.play_arrow_rounded, color: widget.color, onTap: avanzar))),
        if (paso == 4 && !excavado)
          Positioned(
              left: 250,
              top: 426,
              child: IndicacionControl(accion: AccionControl.arrastrar, extra: 'el pincel sobre la tierra para excavar.', color: widget.color, tam: 12.5)),
        if (excavado)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Eres paleontólogo!',
                mensaje:
                    'Los fósiles son restos o huellas de seres vivos de otras épocas, como los huesos y las huellas de los dinosaurios. Se forman cuando un ser vivo queda cubierto por capas de tierra y, en millones de años, se vuelve roca: a eso se le llama fosilización.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorFosil extends CustomPainter {
  _PintorFosil(this.paso, this.capas, this.limpio, this.t);
  final int paso;
  final double capas, t;
  final Set<int> limpio;

  void _pez(Canvas c, Offset p, double tam, {bool hueso = false}) {
    final color = hueso ? const Color(0xFFD7CCC8) : const Color(0xFFFF8A65);
    c.drawOval(
        Rect.fromCenter(center: p, width: tam, height: tam * 0.45),
        Paint()
          ..color = color
          ..style = hueso ? PaintingStyle.stroke : PaintingStyle.fill
          ..strokeWidth = 4);
    c.drawPath(
        Path()
          ..moveTo(p.dx + tam * 0.45, p.dy)
          ..lineTo(p.dx + tam * 0.7, p.dy - tam * 0.2)
          ..lineTo(p.dx + tam * 0.7, p.dy + tam * 0.2)
          ..close(),
        Paint()..color = color);
    if (hueso) {
      c.drawLine(
          Offset(p.dx - tam * 0.4, p.dy),
          Offset(p.dx + tam * 0.45, p.dy),
          Paint()
            ..color = color
            ..strokeWidth = 3);
      for (var i = 0; i < 7; i++) {
        final x = p.dx - tam * 0.3 + i * tam * 0.1;
        c.drawLine(
            Offset(x, p.dy - tam * 0.18),
            Offset(x, p.dy + tam * 0.18),
            Paint()
              ..color = color
              ..strokeWidth = 2);
      }
    }
  }

  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    if (paso < 3) {
      // Lago visto de lado
      c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF81D4FA));
      c.drawRect(Rect.fromLTWH(0, h * 0.15, w, h * 0.85), Paint()..color = const Color(0xFF4FC3F7));
      final fondo = h * 0.82;
      c.drawRect(Rect.fromLTWH(0, fondo, w, h - fondo), Paint()..color = const Color(0xFF8D6E63));
      final caida = paso == 0 ? 0.3 + 0.1 * math.sin(t * 2) : 1.0;
      _pez(c, Offset(w / 2, h * 0.2 + (fondo - 20 - h * 0.2) * caida), 90, hueso: paso >= 2);
      final colores = [const Color(0xFFBCAAA4), const Color(0xFFA1887F), const Color(0xFF8D6E63)];
      for (var i = 0; i < capas.round(); i++) {
        c.drawRect(Rect.fromLTWH(0, fondo - 30 - i * 28.0, w, 30), Paint()..color = colores[i % 3]);
      }
      if (paso == 2) {
        textoEn(c, '⏳ millones de años', Offset(w * 0.5, 30), tam: 16, color: Colors.white, fondo: const Color(0xAA000000));
        for (var i = 0; i < 6; i++) {
          final k = (t * 0.5 + i / 6) % 1;
          c.drawCircle(Offset(w * (0.2 + i * 0.12), h * (0.3 + k * 0.4)), 3, Paint()..color = const Color(0xFFFFF59D));
        }
      }
      return;
    }
    // Capas de roca (corte del suelo)
    final colores = [const Color(0xFFD7CCC8), const Color(0xFFBCAAA4), const Color(0xFFA1887F), const Color(0xFF8D6E63), const Color(0xFF6D4C41)];
    for (var i = 0; i < 5; i++) {
      c.drawRect(Rect.fromLTWH(0, h * i / 5, w, h / 5 + 1), Paint()..color = colores[i]);
    }
    if (paso == 3) {
      c.drawRect(Rect.fromLTWH(0, 0, w, h * 0.2), Paint()..color = const Color(0xFF81D4FA));
      for (var i = 0; i < 8; i++) {
        final k = (t * 0.6 + i / 8) % 1;
        c.drawLine(
            Offset(w * (i / 8) + k * 30, h * 0.05 + k * h * 0.15),
            Offset(w * (i / 8) + k * 30 + 6, h * 0.05 + k * h * 0.15 + 10),
            Paint()
              ..color = const Color(0xFF1E88E5)
              ..strokeWidth = 2);
      }
    }
    _pez(c, Offset(w / 2, h * 0.55), 220, hueso: true);
    if (paso >= 4) {
      final cw = w / LabFosilizacionState.columnas, ch = h / LabFosilizacionState.filas;
      for (var f = 0; f < LabFosilizacionState.filas; f++) {
        for (var col = 0; col < LabFosilizacionState.columnas; col++) {
          if (limpio.contains(f * LabFosilizacionState.columnas + col)) continue;
          c.drawRect(Rect.fromLTWH(col * cw, f * ch, cw + 1, ch + 1), Paint()..color = const Color(0xFF795548));
          c.drawCircle(Offset(col * cw + cw * 0.3, f * ch + ch * 0.4), 3, Paint()..color = const Color(0xFF5D4037));
        }
      }
      dibujarEmoji(c, '🖌️', Offset(w - 30, 30), 30);
    }
  }

  @override
  bool shouldRepaint(_PintorFosil old) => true;
}

// ===========================================================================
// Fósiles y seres actuales: ¿quién es su pariente?
// ===========================================================================

/// (fósil, emoji fósil, pariente actual, emoji, qué nos dice)
const paresFosiles = [
  ('Mamut', '🦣', 'Elefante', '🐘', 'Ambos tienen trompa y colmillos; el mamut tenía pelo para el frío.'),
  ('Tigre dientes de sable', '🐅', 'Jaguar', '🐆', 'Los dos son felinos; el dientes de sable tenía colmillos enormes.'),
  ('Archaeopteryx', '🦖', 'Aves', '🐦', 'Tenía plumas y dientes: las aves descienden de dinosaurios.'),
  ('Megalodón', '🦈', 'Tiburón blanco', '🐟', 'Un tiburón enorme; sus dientes fósiles son del tamaño de una mano.'),
  ('Helecho fósil', '🌿', 'Helecho actual', '🪴', 'Algunas plantas casi no han cambiado en millones de años.'),
];

class FosilesParientes extends StatefulWidget {
  const FosilesParientes({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<FosilesParientes> createState() => FosilesParientesState();
}

class FosilesParientesState extends State<FosilesParientes> {
  int? fosil;
  final unidos = <int>{};
  int errores = 0;
  String? aviso;
  late final List<int> orden = List.generate(paresFosiles.length, (i) => i)..shuffle(math.Random(4));

  void elegirFosil(int i) => setState(() {
        fosil = i;
        aviso = null;
      });

  void elegirActual(int j) {
    final f = fosil;
    if (f == null) {
      setState(() => aviso = 'Primero toca un fósil.');
      return;
    }
    setState(() {
      if (f == j) {
        HapticFeedback.lightImpact();
        unidos.add(j);
        aviso = '✅ ${paresFosiles[j].$5}';
        fosil = null;
      } else {
        HapticFeedback.heavyImpact();
        errores++;
        aviso = '🤔 Mira bien su forma. ¿A quién se parece el ${paresFosiles[f].$1.toLowerCase()}?';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final listo = unidos.length == paresFosiles.length;
    Widget tarjeta(String emoji, String nombre, bool hecho, bool activo, VoidCallback onTap, {bool piedra = false}) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Rebote(
            onTap: hecho ? null : onTap,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: hecho ? const Color(0xFFC8E6C9) : (activo ? const Color(0xFFFFE082) : (piedra ? const Color(0xFFD7CCC8) : Colors.white)),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: widget.color, width: 2),
              ),
              child: Row(children: [
                Opacity(opacity: piedra && !hecho ? 0.7 : 1, child: Emoji(emoji, tam: 28)),
                const SizedBox(width: 6),
                Expanded(child: Text(nombre, style: const TextStyle(fontWeight: FontWeight.w800))),
                if (hecho) const Icon(Icons.link_rounded, color: ColoresJuego.correcto),
              ]),
            ),
          ),
        );
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Fósiles y evolución', 'Del fósil al presente', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: listo
                ? 'Los fósiles muestran que los seres vivos cambian con el tiempo: muchos de hoy son parientes de los del pasado. A eso se le llama evolución.'
                : (aviso ?? 'Toca un fósil y después al ser vivo actual que es su pariente.'),
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 186,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 250,
          top: 60,
          width: 280,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Text('🦴 Fósiles (el pasado)', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
            for (var i = 0; i < paresFosiles.length; i++)
              tarjeta(paresFosiles[i].$2, paresFosiles[i].$1, unidos.contains(i), fosil == i, () => elegirFosil(i), piedra: true),
          ]),
        ),
        Positioned(
          left: 570,
          top: 60,
          width: 280,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Text('🌎 Seres vivos de hoy', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
            for (final j in orden) tarjeta(paresFosiles[j].$4, paresFosiles[j].$3, unidos.contains(j), false, () => elegirActual(j)),
          ]),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 426,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'un fósil y luego su pariente actual.', color: widget.color, tam: 12.5)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 2 ? 2 : 1),
                titulo: '¡Conectaste el pasado con el presente!',
                mensaje: 'Los fósiles son evidencia de cómo era la vida antes y de cómo los seres vivos han cambiado (evolución).',
              ),
            ),
          ),
      ],
    );
  }
}
