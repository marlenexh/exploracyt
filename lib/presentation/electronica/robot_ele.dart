import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import 'comun.dart';
import 'tono/tono.dart';

/// Electrónica · Construye tu robot: primero eliges sus piezas y después le
/// das una lista de acciones (programa) que el robot realiza en su cuarto.

enum PiezaRobot {
  pilas('Pilas', '🔋', 'Dan la energía. ¡Sin pilas el robot no hace nada!', true),
  ruedas('Ruedas y motores', '⚙️', 'Los motores hacen girar las ruedas para avanzar y dar vuelta.', true),
  sensor('Sensor de distancia', '👀', 'Sus “ojos” mandan un sonido que rebota: así sabe si hay algo enfrente.', false),
  luces('Luces LED', '💡', 'Para alumbrar y hacer señales.', false),
  zumbador('Zumbador', '🔊', 'Para pitar y tocar música.', false),
  brazo('Brazo con pinza', '🦾', 'Un motor pequeño mueve el brazo para saludar o tomar cosas.', false);

  const PiezaRobot(this.nombre, this.emoji, this.info, this.obligatoria);
  final String nombre, emoji, info;
  final bool obligatoria;
}

enum AccionRobot {
  avanzar('Avanzar', '⬆️', null),
  izquierda('Girar a la izquierda', '↺', null),
  derecha('Girar a la derecha', '↻', null),
  hastaObstaculo('Avanzar hasta un obstáculo', '🛑', PiezaRobot.sensor),
  luces('Encender luces', '💡', PiezaRobot.luces),
  pitar('Tocar música', '🎵', PiezaRobot.zumbador),
  saludar('Saludar con el brazo', '👋', PiezaRobot.brazo);

  const AccionRobot(this.nombre, this.emoji, this.necesita);
  final String nombre, emoji;
  final PiezaRobot? necesita;
}

const _coloresRobot = [Color(0xFF1E88E5), Color(0xFFE53935), Color(0xFF43A047), Color(0xFFFFA000), Color(0xFF8E24AA)];

// Cuarto del robot: 6 columnas × 4 filas.
const _cols = 6, _filas = 4;
const _inicio = (0, 3);
const _meta = (5, 0);
const _cajas = {(2, 3), (2, 2), (4, 1)};

/// Resultado de simular un programa.
class SimRobot {
  SimRobot(this.pasos, this.choco, this.llego, this.festejo, this.faltaPieza);
  final List<(int, int, int, AccionRobot?)> pasos; // x, y, dirección, acción
  final bool choco, llego, festejo;
  final PiezaRobot? faltaPieza;
}

/// Dirección: 0 arriba, 1 derecha, 2 abajo, 3 izquierda.
SimRobot simularRobot(List<AccionRobot> prog, Set<PiezaRobot> piezas) {
  var x = _inicio.$1, y = _inicio.$2, d = 1;
  final pasos = <(int, int, int, AccionRobot?)>[(x, y, d, null)];
  bool libre(int nx, int ny) => nx >= 0 && ny >= 0 && nx < _cols && ny < _filas && !_cajas.contains((nx, ny));
  const dx = [0, 1, 0, -1], dy = [-1, 0, 1, 0];
  var luces = false, musica = false, choco = false;
  for (final a in prog) {
    if (a.necesita != null && !piezas.contains(a.necesita)) {
      return SimRobot(pasos, false, false, false, a.necesita);
    }
    switch (a) {
      case AccionRobot.avanzar:
        if (libre(x + dx[d], y + dy[d])) {
          x += dx[d];
          y += dy[d];
        } else {
          choco = true;
        }
      case AccionRobot.hastaObstaculo:
        while (libre(x + dx[d], y + dy[d])) {
          x += dx[d];
          y += dy[d];
          pasos.add((x, y, d, a));
        }
      case AccionRobot.izquierda:
        d = (d + 3) % 4;
      case AccionRobot.derecha:
        d = (d + 1) % 4;
      case AccionRobot.luces:
        if ((x, y) == _meta) luces = true;
      case AccionRobot.pitar:
        if ((x, y) == _meta) musica = true;
      case AccionRobot.saludar:
        break;
    }
    if (a != AccionRobot.hastaObstaculo) pasos.add((x, y, d, a));
    if (choco) break;
  }
  return SimRobot(pasos, choco, (x, y) == _meta, luces || musica, null);
}

class TallerRobot extends StatefulWidget {
  const TallerRobot({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<TallerRobot> createState() => TallerRobotState();
}

class TallerRobotState extends State<TallerRobot> with TickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
  late final AnimationController _corre = AnimationController(vsync: this)
    ..addListener(_cuadro)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) _termino();
    });
  final piezas = <PiezaRobot>{};
  int colorCuerpo = 0;
  bool programando = false;
  final programa = <AccionRobot>[];
  SimRobot? _sim;
  int _paso = 0;
  bool listo = false;
  int _errores = 0;
  String _mensaje = '¡Vamos a construir un robot! Toca las piezas para ponérselas. Necesita al menos pilas y ruedas con motores. Elige también su color.';

  /// Para pruebas.
  SimRobot? get ultimaSimulacion => _sim;

  @override
  void dispose() {
    _anim.dispose();
    _corre.dispose();
    super.dispose();
  }

  void _alternar(PiezaRobot p) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!piezas.remove(p)) piezas.add(p);
      _mensaje = '${p.emoji} ${p.nombre}: ${p.info}';
    });
  }

  void aProgramar() {
    final faltan = PiezaRobot.values.where((p) => p.obligatoria && !piezas.contains(p)).toList();
    if (faltan.isNotEmpty) {
      HapticFeedback.heavyImpact();
      setState(() => _mensaje = 'A tu robot le falta: ${faltan.map((p) => p.nombre.toLowerCase()).join(' y ')}. Sin eso no puede moverse.');
      return;
    }
    setState(() {
      programando = true;
      _mensaje =
          '¡Tu robot está listo! Ahora prográmalo: lleva al robot hasta la ⭐ sin chocar con las cajas y, al llegar, haz que festeje con luces o música. Toca las acciones para agregarlas.';
    });
  }

  void ejecutar() {
    if (_corre.isAnimating || programa.isEmpty) return;
    final sim = simularRobot(programa, piezas);
    setState(() {
      _sim = sim;
      _paso = 0;
    });
    _corre.duration = Duration(milliseconds: 450 * sim.pasos.length);
    _corre.forward(from: 0);
  }

  void _cuadro() {
    final s = _sim;
    if (s == null) return;
    final p = (_corre.value * (s.pasos.length - 1)).round().clamp(0, s.pasos.length - 1);
    if (p != _paso) {
      setState(() => _paso = p);
      final a = s.pasos[p].$4;
      if (a == AccionRobot.pitar) {
        sonarTono(659, ms: 300);
      }
      if (a == AccionRobot.avanzar || a == AccionRobot.hastaObstaculo) HapticFeedback.selectionClick();
    }
  }

  void _termino() {
    final s = _sim!;
    setState(() {
      _paso = s.pasos.length - 1;
      if (s.faltaPieza != null) {
        _errores++;
        _mensaje = 'Tu robot no tiene ${s.faltaPieza!.nombre.toLowerCase()}. Regresa a armarlo o quita esa acción.';
      } else if (s.choco) {
        _errores++;
        HapticFeedback.heavyImpact();
        _mensaje = '¡Pum! El robot chocó. Revisa hacia dónde mira antes de avanzar y corrige tu programa.';
      } else if (!s.llego) {
        _errores++;
        _mensaje = 'El robot no llegó a la ⭐. Agrega o cambia acciones y vuelve a probar.';
      } else if (!s.festejo) {
        _mensaje =
            '¡Llegó a la estrella! Ahora haz que festeje: agrega “Encender luces” o “Tocar música” al final. (Si no tiene esas piezas, regresa a armarlo).';
      } else {
        listo = true;
        _mensaje =
            '¡Lo lograste! Tu robot usa sus motores para moverse, su programa para decidir qué hacer y sus luces o zumbador para festejar. ¡Eres ingeniero de robots!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final col = _coloresRobot[colorCuerpo];
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Taller', programando ? 'Programa tu robot' : 'Construye tu robot', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: programando ? 168 : 200, child: GloboZatiEle(_mensaje, tam: 13)),
        if (!programando) ..._armado(col) else ..._programacion(col),
        if (listo)
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: _errores == 0 ? 3 : (_errores < 3 ? 2 : 1),
                  titulo: '¡Ingeniero de robots!',
                  mensaje: 'Construiste un robot con pilas, motores y más piezas, y le diste un programa con acciones para que llegara a la meta.'),
            ),
          ),
        const BotonVolverEscena(),
      ],
    );
  }

  List<Widget> _armado(Color col) => [
        Positioned(
          left: 8,
          top: 268,
          width: 230,
          height: 140,
          child: PanelEle(
            titulo: 'Color del robot',
            icono: Icons.palette_rounded,
            color: widget.color,
            child: Wrap(spacing: 8, runSpacing: 8, children: [
              for (var i = 0; i < _coloresRobot.length; i++)
                Tooltip(
                  message: 'Color ${i + 1}',
                  child: GestureDetector(
                    onTap: () => setState(() => colorCuerpo = i),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                          color: _coloresRobot[i],
                          shape: BoxShape.circle,
                          border: Border.all(color: i == colorCuerpo ? Colors.black87 : Colors.white, width: 3)),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        Positioned(
          left: 244,
          top: 60,
          width: 330,
          height: 350,
          child: Container(
            decoration:
                BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(18), border: Border.all(color: col, width: 3)),
            child: AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => CustomPaint(
                  painter: _PintorRobot(piezas, col, _anim.value, saludando: piezas.contains(PiezaRobot.brazo), luces: piezas.contains(PiezaRobot.luces))),
            ),
          ),
        ),
        Positioned(
          left: 580,
          top: 60,
          width: 272,
          height: 350,
          child: PanelEle(
            titulo: 'Piezas',
            icono: Icons.build_circle_rounded,
            color: widget.color,
            child: Column(children: [
              for (final p in PiezaRobot.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Material(
                    color: piezas.contains(p) ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _alternar(p),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Row(children: [
                          Text(p.emoji, style: const TextStyle(fontSize: 22)),
                          const SizedBox(width: 8),
                          Expanded(
                              child: Text(p.nombre + (p.obligatoria ? ' *' : ''),
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, height: 1.05))),
                          Icon(piezas.contains(p) ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                              color: piezas.contains(p) ? const Color(0xFF2E7D32) : Colors.black38),
                        ]),
                      ),
                    ),
                  ),
                ),
              const Text('* Piezas necesarias', style: TextStyle(fontSize: 12, color: Colors.black54)),
            ]),
          ),
        ),
        Positioned(
          left: 300,
          top: 418,
          child: Tooltip(
            message: 'Terminar de armar y programar',
            child: BotonJuego(texto: '¡Listo, a programar!', icono: Icons.smart_toy_rounded, color: const Color(0xFFF5B400), onTap: aProgramar),
          ),
        ),
      ];

  List<Widget> _programacion(Color col) {
    final s = _sim;
    final (rx, ry, rd, ra) = s == null ? (_inicio.$1, _inicio.$2, 1, null) : s.pasos[_paso];
    final corriendo = _corre.isAnimating;
    return [
      Positioned(
        left: 8,
        top: 234,
        width: 230,
        height: 238,
        child: PanelEle(
          titulo: 'Acciones',
          icono: Icons.touch_app_rounded,
          color: widget.color,
          child: SingleChildScrollView(
            child: Column(children: [
              for (final a in AccionRobot.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Opacity(
                    opacity: a.necesita == null || piezas.contains(a.necesita) ? 1 : 0.4,
                    child: Material(
                      color: const Color(0xFFEDE7F6),
                      borderRadius: BorderRadius.circular(9),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: corriendo || listo || programa.length >= 12 ? null : () => setState(() => programa.add(a)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                          child: Row(children: [
                            SizedBox(width: 26, child: Text(a.emoji, style: const TextStyle(fontSize: 16))),
                            Expanded(child: Text(a.nombre, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, height: 1.0))),
                          ]),
                        ),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      ),
      Positioned(
        left: 244,
        top: 60,
        width: 402,
        height: 290,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AnimatedBuilder(
            animation: _anim,
            builder: (_, __) => CustomPaint(
              painter: _PintorCuarto(
                rx,
                ry,
                rd,
                piezas,
                col,
                _anim.value,
                luces: listo || (ra == AccionRobot.luces),
                saludando: ra == AccionRobot.saludar,
                musica: ra == AccionRobot.pitar,
                choque: s != null && s.choco && _paso == s.pasos.length - 1 && !corriendo,
              ),
            ),
          ),
        ),
      ),
      Positioned(
        left: 652,
        top: 60,
        width: 200,
        height: 350,
        child: PanelEle(
          titulo: 'Programa (${programa.length}/12)',
          icono: Icons.list_alt_rounded,
          color: widget.color,
          child: programa.isEmpty
              ? const Text('Toca las acciones de la izquierda para agregarlas aquí, en orden.', style: TextStyle(fontSize: 13, color: Colors.black54))
              : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (final (i, a) in programa.indexed)
                    Tooltip(
                      message: 'Quitar ${a.nombre}',
                      child: GestureDetector(
                        onTap: corriendo || listo ? null : () => setState(() => programa.removeAt(i)),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 2),
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: s != null && corriendo && s.pasos[_paso].$4 == a ? const Color(0xFFFFF59D) : const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text('${i + 1}. ${a.emoji} ${a.nombre}',
                              maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                ]),
        ),
      ),
      if (!listo) ...[
        Positioned(
          left: 250,
          top: 360,
          child: Tooltip(
            message: 'Ejecutar el programa',
            child: BotonJuego(texto: 'Ejecutar', icono: Icons.play_arrow_rounded, color: const Color(0xFF43A047), onTap: ejecutar),
          ),
        ),
        Positioned(
          left: 400,
          top: 360,
          child: Tooltip(
            message: 'Borrar el programa',
            child: BotonJuego(
                texto: 'Borrar',
                icono: Icons.delete_sweep_rounded,
                color: const Color(0xFF78909C),
                onTap: corriendo
                    ? null
                    : () => setState(() {
                          programa.clear();
                          _sim = null;
                          _paso = 0;
                        })),
          ),
        ),
        Positioned(
          left: 250,
          top: 420,
          child: Tooltip(
            message: 'Cambiar las piezas del robot',
            child: BotonJuego(
                texto: 'Cambiar piezas',
                icono: Icons.build_rounded,
                color: const Color(0xFF5C6BC0),
                onTap: corriendo
                    ? null
                    : () => setState(() {
                          programando = false;
                          _sim = null;
                          _paso = 0;
                          _mensaje = 'Agrega o quita piezas y vuelve a programar.';
                        })),
          ),
        ),
      ],
    ];
  }
}

/// Dibuja el robot con las piezas elegidas, centrado en (0,0) y mirando hacia arriba en pantalla de frente.
void _dibujarRobot(Canvas c, Set<PiezaRobot> piezas, Color col, double t, {bool saludando = false, bool luces = false, bool musica = false}) {
  final rebote = math.sin(t * 2 * math.pi) * 2;
  c.save();
  c.translate(0, rebote);
  // Ruedas.
  if (piezas.contains(PiezaRobot.ruedas)) {
    for (final x in [-38.0, 38.0]) {
      c.save();
      c.translate(x, 46);
      c.drawCircle(Offset.zero, 16, Paint()..color = const Color(0xFF263238));
      c.rotate(t * 2 * math.pi);
      c.drawLine(
          const Offset(-10, 0),
          const Offset(10, 0),
          Paint()
            ..color = const Color(0xFF90A4AE)
            ..strokeWidth = 3);
      c.restore();
    }
  } else {
    c.drawRect(const Rect.fromLTWH(-30, 40, 60, 10), Paint()..color = const Color(0xFFBDBDBD));
  }
  // Brazo.
  if (piezas.contains(PiezaRobot.brazo)) {
    final ang = saludando ? -1.2 + math.sin(t * 2 * math.pi * 3) * 0.5 : 0.4;
    c.save();
    c.translate(44, 4);
    c.rotate(ang);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(0, -5, 34, 10), const Radius.circular(5)), Paint()..color = const Color(0xFF78909C));
    c.drawCircle(const Offset(36, 0), 7, Paint()..color = const Color(0xFF546E7A));
    c.restore();
  }
  // Cuerpo.
  final cuerpo = RRect.fromRectAndRadius(const Rect.fromLTWH(-46, -30, 92, 74), const Radius.circular(16));
  c.drawRRect(cuerpo, Paint()..color = col);
  c.drawRRect(cuerpo.deflate(8), Paint()..color = Colors.white.withValues(alpha: 0.2));
  // Pilas en el pecho.
  if (piezas.contains(PiezaRobot.pilas)) {
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(-16, 10, 32, 22), const Radius.circular(4)), Paint()..color = const Color(0xFF37474F));
    c.drawRect(const Rect.fromLTWH(-12, 14, 18, 14), Paint()..color = const Color(0xFF66BB6A));
  }
  // Zumbador.
  if (piezas.contains(PiezaRobot.zumbador)) {
    c.drawCircle(const Offset(30, 22), 8, Paint()..color = const Color(0xFF212121));
    if (musica) dibujarEmoji(c, '🎵', Offset(58, -30 + math.sin(t * 12) * 6), 22);
  }
  // Cabeza.
  final cabeza = RRect.fromRectAndRadius(const Rect.fromLTWH(-32, -78, 64, 44), const Radius.circular(14));
  c.drawRRect(cabeza, Paint()..color = Color.lerp(col, Colors.white, 0.25)!);
  if (piezas.contains(PiezaRobot.sensor)) {
    for (final x in [-14.0, 14.0]) {
      c.drawCircle(Offset(x, -56), 11, Paint()..color = const Color(0xFFB0BEC5));
      c.drawCircle(Offset(x, -56), 7, Paint()..color = const Color(0xFF263238));
    }
  } else {
    for (final x in [-12.0, 12.0]) {
      c.drawCircle(Offset(x, -56), 5, Paint()..color = const Color(0xFF263238));
    }
  }
  // Antena con LED.
  c.drawLine(
      const Offset(0, -78),
      const Offset(0, -96),
      Paint()
        ..color = const Color(0xFF455A64)
        ..strokeWidth = 3);
  if (piezas.contains(PiezaRobot.luces)) {
    final on = luces && (t * 4 % 1) < 0.6;
    if (on) c.drawCircle(const Offset(0, -100), 14, Paint()..color = const Color(0x66FFEB3B));
    c.drawCircle(const Offset(0, -100), 7, Paint()..color = on ? const Color(0xFFFFEB3B) : const Color(0xFFE53935));
  } else {
    c.drawCircle(const Offset(0, -100), 4, Paint()..color = const Color(0xFF455A64));
  }
  c.restore();
}

class _PintorRobot extends CustomPainter {
  _PintorRobot(this.piezas, this.col, this.t, {this.saludando = false, this.luces = false});
  final Set<PiezaRobot> piezas;
  final Color col;
  final double t;
  final bool saludando, luces;
  @override
  void paint(Canvas c, Size s) {
    c.drawOval(Rect.fromCenter(center: Offset(s.width / 2, s.height * 0.78), width: 180, height: 26), Paint()..color = Colors.black12);
    c.save();
    c.translate(s.width / 2, s.height * 0.55);
    c.scale(1.7);
    _dibujarRobot(c, piezas, col, t, saludando: saludando, luces: luces);
    c.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

class _PintorCuarto extends CustomPainter {
  _PintorCuarto(this.x, this.y, this.d, this.piezas, this.col, this.t, {this.luces = false, this.saludando = false, this.musica = false, this.choque = false});
  final int x, y, d;
  final Set<PiezaRobot> piezas;
  final Color col;
  final double t;
  final bool luces, saludando, musica, choque;

  @override
  void paint(Canvas c, Size s) {
    final cw = s.width / _cols, ch = s.height / _filas;
    for (var i = 0; i < _cols; i++) {
      for (var j = 0; j < _filas; j++) {
        c.drawRect(Rect.fromLTWH(i * cw, j * ch, cw, ch), Paint()..color = (i + j).isEven ? const Color(0xFFFFF3E0) : const Color(0xFFFFE0B2));
      }
    }
    for (final (i, j) in _cajas) {
      final r = Rect.fromLTWH(i * cw + 8, j * ch + 8, cw - 16, ch - 16);
      c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(6)), Paint()..color = const Color(0xFFA1887F));
      c.drawLine(
          r.topLeft,
          r.bottomRight,
          Paint()
            ..color = const Color(0xFF6D4C41)
            ..strokeWidth = 2);
      c.drawLine(
          r.topRight,
          r.bottomLeft,
          Paint()
            ..color = const Color(0xFF6D4C41)
            ..strokeWidth = 2);
    }
    dibujarEmoji(c, '⭐', Offset((_meta.$1 + 0.5) * cw, (_meta.$2 + 0.5) * ch), 40 + math.sin(t * 2 * math.pi) * 4);
    final centro = Offset((x + 0.5) * cw, (y + 0.5) * ch) + (choque ? Offset(math.sin(t * 40) * 4, 0) : Offset.zero);
    c.save();
    c.translate(centro.dx, centro.dy);
    // Flecha que indica hacia dónde mira.
    c.save();
    c.rotate(d * math.pi / 2);
    final flecha = Path()
      ..moveTo(0, -ch * 0.5 + 2)
      ..lineTo(-9, -ch * 0.5 + 14)
      ..lineTo(9, -ch * 0.5 + 14)
      ..close();
    c.drawPath(flecha, Paint()..color = const Color(0xFF7E57C2));
    c.restore();
    c.scale(0.42);
    _dibujarRobot(c, piezas, col, t, saludando: saludando, luces: luces, musica: musica);
    c.restore();
    if (choque) dibujarEmoji(c, '💥', centro + Offset(18, -18), 30);
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}
