import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../electronica/comun.dart';
import '../electronica/tono/tono.dart';
import 'heroe.dart';

/// Programación · Creación libre: el alumno elige un escenario y un
/// personaje, arma una lista de acciones y la reproduce como animación.

enum Escena {
  bosque('Bosque', '🌳'),
  playa('Playa', '🏖️'),
  espacio('Espacio', '🚀'),
  castillo('Castillo', '🏰');

  const Escena(this.nombre, this.emoji);
  final String nombre, emoji;
}

enum AccionAnim {
  caminar('Caminar', '➡️'),
  regresar('Regresar', '⬅️'),
  saltar('Saltar', '⬆️'),
  girar('Dar una vuelta', '🔄'),
  hola('Decir «¡Hola!»', '💬'),
  presentarse('Decir su nombre', '🗨️'),
  logre('Decir «¡Lo logré!»', '🎉'),
  musica('Tocar música', '🎵'),
  brillar('Brillar', '✨');

  const AccionAnim(this.nombre, this.emoji);
  final String nombre, emoji;
  bool get habla => this == hola || this == presentarse || this == logre;
}

const _otrosPersonajes = ['🐉', '🤖', '👽', '🦄'];

class EstudioAnimacion extends StatefulWidget {
  const EstudioAnimacion({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<EstudioAnimacion> createState() => EstudioAnimacionState();
}

class EstudioAnimacionState extends State<EstudioAnimacion> with SingleTickerProviderStateMixin {
  Escena escena = Escena.bosque;
  int personaje = 0; // 0 = el héroe
  final programa = <AccionAnim>[];
  bool repetirDos = false;
  bool listo = false;
  int reproducciones = 0;
  String _mensaje = '¡Bienvenido al estudio! Aquí tú creas. Elige un escenario y un personaje, agrega acciones a tu programa y toca «Reproducir».';

  // Estado de la animación
  Timer? _timer;
  int _accion = -1;
  double _x = 0.2;
  late final AnimationController _a = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..addListener(() => setState(() {}));

  bool get reproduciendo => _timer?.isActive ?? false;

  List<AccionAnim> get _completo => repetirDos ? [...programa, ...programa] : programa;

  @override
  void dispose() {
    _timer?.cancel();
    _a.dispose();
    super.dispose();
  }

  void agregar(AccionAnim a) {
    if (reproduciendo || programa.length >= 10) return;
    HapticFeedback.selectionClick();
    setState(() => programa.add(a));
  }

  void quitar(int i) {
    if (reproduciendo) return;
    setState(() => programa.removeAt(i));
  }

  void reproducir() {
    if (reproduciendo) return;
    if (programa.isEmpty) {
      setState(() => _mensaje = 'Tu programa está vacío. Toca algunas acciones para agregarlas.');
      return;
    }
    HapticFeedback.lightImpact();
    final lista = _completo;
    setState(() {
      _x = 0.2;
      _accion = -1;
      _mensaje = '🎬 ¡Acción! La computadora hace cada instrucción en orden.';
    });
    var k = 0;
    void siguiente() {
      if (k >= lista.length) {
        _timer?.cancel();
        _fin();
        return;
      }
      final a = lista[k];
      setState(() {
        _accion = k;
        if (a == AccionAnim.caminar) _x = math.min(0.85, _x + 0.16);
        if (a == AccionAnim.regresar) _x = math.max(0.15, _x - 0.16);
      });
      if (a == AccionAnim.musica) {
        sonarTono(523, ms: 180);
        Future.delayed(const Duration(milliseconds: 220), () => sonarTono(659, ms: 180));
        Future.delayed(const Duration(milliseconds: 440), () => sonarTono(784, ms: 220));
      }
      _a.forward(from: 0);
      k++;
    }

    siguiente();
    _timer = Timer.periodic(const Duration(milliseconds: 800), (_) {
      if (!mounted) return _timer?.cancel();
      siguiente();
    });
  }

  void _fin() {
    setState(() {
      reproducciones++;
      _accion = -1;
      final habla = programa.any((a) => a.habla);
      if (programa.length >= 4 && habla) {
        listo = true;
        _mensaje = '¡Qué gran animación! 🎬 Puedes cambiar tu programa y volver a reproducirlo. Cuando te guste, toca «Terminar».';
      } else if (programa.length < 4) {
        _mensaje = 'Tu animación tiene ${programa.length} acción${programa.length == 1 ? '' : 'es'}. ¿Qué crees que pasará si agregas más? Usa al menos 4.';
      } else {
        _mensaje = '¡Se mueve muy bien! Ahora haz que tu personaje diga algo: agrega una acción de 💬 hablar.';
      }
    });
  }

  String get _emojiPersonaje => personaje == 0 ? heroeActual.emoji : _otrosPersonajes[personaje - 1];

  @override
  Widget build(BuildContext context) {
    final lista = _completo;
    final actual = _accion >= 0 && _accion < lista.length ? lista[_accion] : null;
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Creación libre', 'Estudio de animación', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 140, child: GloboZatiEle(_mensaje, tam: 12.5)),
        Positioned(
          left: 8,
          top: 206,
          width: 230,
          height: 266,
          child: PanelEle(
            titulo: 'Escenario y personaje',
            icono: Icons.theater_comedy_rounded,
            color: widget.color,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 5, runSpacing: 5, children: [
                for (final e in Escena.values) _chip('${e.emoji} ${e.nombre}', e == escena, () => setState(() => escena = e), 'Escenario ${e.nombre}'),
              ]),
              const SizedBox(height: 10),
              Wrap(spacing: 5, runSpacing: 5, children: [
                _chip(heroeActual.emoji, personaje == 0, () => setState(() => personaje = 0), 'Personaje: mi héroe', grande: true),
                for (var i = 0; i < _otrosPersonajes.length; i++)
                  _chip(_otrosPersonajes[i], personaje == i + 1, () => setState(() => personaje = i + 1), 'Personaje ${i + 2}', grande: true),
              ]),
            ]),
          ),
        ),
        // Escenario animado
        Positioned(
          left: 246,
          top: 60,
          width: 330,
          height: 352,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Reloj(
              builder: (_, t) => CustomPaint(
                painter: _PintorEstudio(escena, _emojiPersonaje, personaje == 0 ? heroeActual.nombre : '', _x, actual, _a.value, t),
              ),
            ),
          ),
        ),
        // Acciones
        Positioned(
          left: 584,
          top: 60,
          width: 268,
          height: 214,
          child: PanelEle(
            titulo: 'Acciones',
            icono: Icons.touch_app_rounded,
            color: widget.color,
            child: SingleChildScrollView(
              child: Wrap(spacing: 4, runSpacing: 4, children: [
                for (final a in AccionAnim.values) _chip('${a.emoji} ${a.nombre}', false, () => agregar(a), 'Agregar ${a.nombre}'),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 584,
          top: 280,
          width: 268,
          height: 132,
          child: PanelEle(
            titulo: 'Mi programa (${programa.length}/10)',
            icono: Icons.list_alt_rounded,
            color: widget.color,
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (programa.isEmpty)
                  const Text('Toca acciones para agregarlas aquí. Toca una del programa para quitarla.',
                      style: TextStyle(fontSize: 12.5, color: Colors.black54)),
                for (final (i, a) in programa.indexed)
                  Tooltip(
                    message: 'Quitar ${a.nombre}',
                    child: GestureDetector(
                      onTap: () => quitar(i),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 2),
                        padding: EdgeInsets.only(left: repetirDos ? 18 : 6, right: 6, top: 2, bottom: 2),
                        decoration: BoxDecoration(
                          color: actual != null && _accion % math.max(1, programa.length) == i ? const Color(0xFFFFF59D) : const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text('${i + 1}. ${a.emoji} ${a.nombre}',
                            maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 246,
          top: 420,
          child: Row(children: [
            Tooltip(
                message: 'Reproducir animación',
                child: BotonJuego(texto: 'Reproducir', icono: Icons.play_arrow_rounded, color: const Color(0xFF2DB84C), onTap: reproducir)),
            const SizedBox(width: 8),
            Tooltip(
              message: 'Repetir todo dos veces',
              child: BotonJuego(
                  texto: repetirDos ? '🔁 ×2 sí' : '🔁 ×2',
                  icono: Icons.repeat_rounded,
                  color: repetirDos ? const Color(0xFFFFAB19) : const Color(0xFF90A4AE),
                  onTap: reproduciendo ? null : () => setState(() => repetirDos = !repetirDos)),
            ),
            const SizedBox(width: 8),
            Tooltip(
                message: 'Borrar programa',
                child: BotonJuego(
                    texto: '',
                    icono: Icons.delete_sweep_rounded,
                    color: const Color(0xFFE57373),
                    onTap: reproduciendo ? null : () => setState(programa.clear))),
          ]),
        ),
        if (listo && !reproduciendo)
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: 3,
                  titulo: '¡Creaste tu animación!',
                  mensaje:
                      'Programaste una historia: elegiste el escenario, el personaje y el orden de las acciones. ¡Eso hacen los creadores de videojuegos y caricaturas!'),
            ),
          ),
        const BotonVolverEscena(),
      ],
    );
  }

  Widget _chip(String t, bool sel, VoidCallback onTap, String tooltip, {bool grande = false}) => Tooltip(
        message: tooltip,
        child: GestureDetector(
          onTap: reproduciendo
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  onTap();
                },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: grande ? 6 : 8, vertical: grande ? 2 : 3),
            decoration: BoxDecoration(
              color: sel ? widget.color.withValues(alpha: 0.25) : const Color(0xFFF3E5F5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: sel ? Colors.black87 : Colors.black12, width: sel ? 2.5 : 1),
            ),
            child: Text(t, style: TextStyle(fontSize: grande ? 26 : 12.5, fontWeight: FontWeight.w700)),
          ),
        ),
      );
}

class _PintorEstudio extends CustomPainter {
  _PintorEstudio(this.escena, this.emoji, this.nombre, this.x, this.accion, this.a, this.t);
  final Escena escena;
  final String emoji, nombre;
  final double x, a, t;
  final AccionAnim? accion;

  @override
  void paint(Canvas c, Size s) {
    final (cielo, suelo) = switch (escena) {
      Escena.bosque => ([const Color(0xFF81D4FA), const Color(0xFFE1F5FE)], const Color(0xFF66BB6A)),
      Escena.playa => ([const Color(0xFF4FC3F7), const Color(0xFFFFF9C4)], const Color(0xFFFFE082)),
      Escena.espacio => ([const Color(0xFF0D1B4C), const Color(0xFF311B92)], const Color(0xFF9E9E9E)),
      Escena.castillo => ([const Color(0xFFFFCCBC), const Color(0xFFFFF3E0)], const Color(0xFF8D6E63)),
    };
    final r = Offset.zero & s;
    c.drawRect(r, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: cielo).createShader(r));
    final piso = s.height * 0.74;
    switch (escena) {
      case Escena.bosque:
        dibujarEmoji(c, '☀️', Offset(s.width * 0.85, 40), 40);
        for (final (px, tam) in const [(0.1, 70.0), (0.32, 56.0), (0.7, 64.0), (0.92, 74.0)]) {
          dibujarEmoji(c, '🌳', Offset(s.width * px, piso - tam * 0.42), tam);
        }
      case Escena.playa:
        dibujarEmoji(c, '☀️', Offset(s.width * 0.15, 40), 42);
        c.drawRect(Rect.fromLTWH(0, piso - 40, s.width, 40), relleno(const Color(0xFF29B6F6)));
        for (var k = 0; k < 6; k++) {
          c.drawArc(
              Rect.fromCenter(center: Offset(k * 60.0 + (t * 20) % 60, piso - 40), width: 60, height: 16), math.pi, math.pi, false, linea(Colors.white, 3));
        }
        dibujarEmoji(c, '🌴', Offset(s.width * 0.88, piso - 50), 80);
      case Escena.espacio:
        for (var k = 0; k < 30; k++) {
          c.drawCircle(Offset((k * 73) % s.width, (k * 41) % (piso - 20)), 1.5 + (math.sin(t * 3 + k) + 1), relleno(Colors.white.withValues(alpha: 0.8)));
        }
        dibujarEmoji(c, '🪐', Offset(s.width * 0.8, 60), 54);
        dibujarEmoji(c, '🚀', Offset(s.width * 0.18, 60 + math.sin(t) * 8), 40);
      case Escena.castillo:
        dibujarEmoji(c, '🏰', Offset(s.width * 0.78, piso - 64), 120);
        dibujarEmoji(c, '🚩', Offset(s.width * 0.12, piso - 30), 46);
    }
    c.drawRect(Rect.fromLTWH(0, piso, s.width, s.height - piso), relleno(suelo));
    // Personaje
    final f = Curves.easeOut.transform(a);
    var y = piso - 34;
    var giro = 0.0;
    if (accion == AccionAnim.saltar) y -= math.sin(f * math.pi) * 70;
    if (accion == AccionAnim.girar) giro = f * 2 * math.pi;
    final p = Offset(s.width * x, y);
    c.drawOval(Rect.fromCenter(center: Offset(p.dx, piso + 4), width: 60, height: 12), relleno(const Color(0x33000000)));
    if (accion == AccionAnim.brillar) {
      for (var k = 0; k < 8; k++) {
        final ang = k * math.pi / 4 + t * 2;
        dibujarEmoji(c, '✨', p + Offset(math.cos(ang), math.sin(ang)) * (40 + f * 20), 20);
      }
    }
    c.save();
    c.translate(p.dx, p.dy);
    c.rotate(giro);
    dibujarEmoji(c, emoji, Offset.zero, 64);
    c.restore();
    if (accion == AccionAnim.musica) {
      for (var k = 0; k < 3; k++) {
        dibujarEmoji(c, k.isEven ? '🎵' : '🎶', p + Offset(30.0 + k * 18, -40 - f * 40 + k * 10), 22);
      }
    }
    final texto = switch (accion) {
      AccionAnim.hola => '¡Hola!',
      AccionAnim.presentarse => nombre.isEmpty ? '¡Hola, soy yo!' : '¡Soy $nombre!',
      AccionAnim.logre => '¡Lo logré!',
      _ => null,
    };
    if (texto != null) {
      final tp = TextPainter(
          text: TextSpan(text: texto, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF37474F))),
          textDirection: TextDirection.ltr)
        ..layout();
      final g = Rect.fromCenter(center: p + const Offset(0, -78), width: tp.width + 24, height: tp.height + 14);
      final gx = g.shift(Offset((g.left < 4 ? 4 - g.left : 0) + (g.right > s.width - 4 ? s.width - 4 - g.right : 0), 0));
      c.drawRRect(RRect.fromRectAndRadius(gx, const Radius.circular(14)), relleno(Colors.white));
      c.drawRRect(RRect.fromRectAndRadius(gx, const Radius.circular(14)), linea(const Color(0xFF7E57C2), 2.5));
      tp.paint(c, gx.topLeft + const Offset(12, 7));
    }
  }

  @override
  bool shouldRepaint(_PintorEstudio old) => true;
}
