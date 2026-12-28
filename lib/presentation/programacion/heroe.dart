import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../main.dart' show store;
import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../electronica/comun.dart';
import 'robot.dart';

/// El héroe que cada alumno crea en el Tema 1 de Programación y que lo
/// acompaña en las aventuras de los demás temas.

const personajesHeroe = ['🦸', '🦸‍♀️', '🧙', '🧙‍♀️', '🥷', '🧝', '🧝‍♀️', '🦊', '🐱', '🐶', '🐸', '🐼'];
const coloresHeroe = [Color(0xFFE53935), Color(0xFF1E88E5), Color(0xFF43A047), Color(0xFFFFA000), Color(0xFF8E24AA), Color(0xFF00ACC1)];
const nombresHeroe = ['Rayo', 'Luna', 'Cometa', 'Chispa', 'Trueno', 'Estrella'];

class Heroe {
  const Heroe(this.emoji, this.color, this.nombre);
  final String emoji;
  final int color;
  final String nombre;

  Color get colorReal => coloresHeroe[color.clamp(0, coloresHeroe.length - 1)];

  String get texto => '$emoji|$color|$nombre';

  static Heroe desde(String s) {
    final p = s.split('|');
    if (p.length < 3 || p[0].isEmpty) return const Heroe('🦸', 1, 'Héroe');
    return Heroe(p[0], int.tryParse(p[1]) ?? 1, p.sublist(2).join('|'));
  }
}

/// El héroe guardado (o uno por omisión si todavía no se crea).
Heroe get heroeActual => Heroe.desde(store.heroe);

/// Dibuja al héroe en una casilla, mirando hacia [d].
void dibujarHeroe(Canvas c, Heroe h, Offset p, double tam, Dir d, double t, {bool choque = false, bool festejo = false}) {
  final u = tam / 10;
  c.save();
  c.translate(p.dx, p.dy + (festejo ? -u * math.sin(t * 20).abs() : 0));
  // Capa del color del héroe
  c.drawCircle(Offset(0, u * 0.8), 4.6 * u, relleno(const Color(0x33000000)));
  c.drawCircle(Offset.zero, 4.6 * u, relleno(choque ? const Color(0xFFE57373) : h.colorReal));
  c.drawCircle(Offset.zero, 4.6 * u, linea(Colors.white, u * 0.6));
  // Flecha de dirección
  final ang = math.atan2(d.dy.toDouble(), d.dx.toDouble());
  c.save();
  c.rotate(ang);
  c.drawPath(
      Path()
        ..moveTo(6.4 * u, 0)
        ..lineTo(4.8 * u, -1.6 * u)
        ..lineTo(4.8 * u, 1.6 * u)
        ..close(),
      relleno(const Color(0xFFFF7043)));
  c.restore();
  dibujarEmoji(c, h.emoji, Offset(0, -0.2 * u), 6.6 * u);
  if (choque) textoEn(c, '💥', Offset(d.dx * 4.5 * u, d.dy * 4.5 * u), tam: 4 * u);
  c.restore();
}

/// Héroe grande para las pantallas de presentación.
class VistaHeroe extends StatelessWidget {
  const VistaHeroe({super.key, required this.heroe, this.tam = 170});
  final Heroe heroe;
  final double tam;
  @override
  Widget build(BuildContext context) => Reloj(
        builder: (_, t) => CustomPaint(size: Size.square(tam), painter: _PintorHeroeGrande(heroe, t)),
      );
}

class _PintorHeroeGrande extends CustomPainter {
  _PintorHeroeGrande(this.h, this.t);
  final Heroe h;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width / 2, r = s.width * 0.42;
    final salto = math.sin(t * 3).abs() * s.height * 0.04;
    // Brillos alrededor
    for (var k = 0; k < 8; k++) {
      final a = t * 0.8 + k * math.pi / 4;
      final q = Offset(cx + math.cos(a) * r * 1.05, s.height * 0.5 + math.sin(a) * r * 1.05);
      c.drawCircle(q, s.width * 0.018 * (1 + 0.5 * math.sin(t * 4 + k)), relleno(Colors.white.withValues(alpha: 0.8)));
    }
    c.drawOval(Rect.fromCenter(center: Offset(cx, s.height * 0.92), width: r * 1.3, height: r * 0.25), relleno(const Color(0x33000000)));
    final centro = Offset(cx, s.height * 0.5 - salto);
    c.drawCircle(centro, r * 0.82, relleno(h.colorReal));
    c.drawCircle(centro, r * 0.82, linea(Colors.white, s.width * 0.03));
    dibujarEmoji(c, h.emoji, centro, r * 1.15);
  }

  @override
  bool shouldRepaint(_PintorHeroeGrande old) => true;
}

/// Actividad: el alumno elige cómo es su héroe y le pone nombre.
class CrearHeroe extends StatefulWidget {
  const CrearHeroe({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<CrearHeroe> createState() => CrearHeroeState();
}

class CrearHeroeState extends State<CrearHeroe> {
  late int personaje, color;
  late String nombre;
  final _tocados = <String>{};

  @override
  void initState() {
    super.initState();
    final h = store.heroe.isEmpty ? null : heroeActual;
    personaje = h == null ? 0 : math.max(0, personajesHeroe.indexOf(h.emoji));
    color = h?.color ?? 1;
    nombre = h?.nombre ?? nombresHeroe.first;
  }

  Heroe get heroe => Heroe(personajesHeroe[personaje], color, nombre);

  List<String> get _nombres => [if (store.nombre.isNotEmpty) store.nombre, ...nombresHeroe];

  Future<void> listo() async {
    HapticFeedback.mediumImpact();
    await store.guardarHeroe(heroe.texto);
    if (!mounted) return;
    await terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Hola, $nombre!',
        mensaje: 'Tu héroe te acompañará en todas las aventuras del reino. Para ayudarle, tendrás que darle instrucciones claras, ¡como un programador!');
  }

  Widget _chip(String texto, bool sel, VoidCallback onTap, {String? tooltip}) => Tooltip(
        message: tooltip ?? texto,
        child: GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: sel ? widget.color : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: sel ? Colors.black87 : Colors.black26, width: sel ? 2.5 : 1.2),
            ),
            child: Text(texto, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: sel ? Colors.white : ColoresJuego.texto)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final mensaje = _tocados.length < 3
        ? '¡Crea a tu héroe! Elige cómo se ve, su color y su nombre. Él te acompañará en todo el reino de los algoritmos.'
        : '¡Qué gran héroe! Pero ojo: tu héroe solo hace lo que tú le digas. Cuando esté listo, toca «¡Este es mi héroe!».';
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Tu héroe', 'Crea a tu héroe', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 170, child: GloboZatiEle(mensaje, tam: 13.5)),
        Positioned(
          left: 8,
          top: 238,
          width: 230,
          height: 232,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(18), border: Border.all(color: heroe.colorReal, width: 3)),
            child: Column(children: [
              const SizedBox(height: 6),
              VistaHeroe(heroe: heroe, tam: 170),
              Text(nombre, style: TextStyle(fontFamily: 'LilitaOne', fontSize: 24, color: oscurecerColor(heroe.colorReal))),
            ]),
          ),
        ),
        Positioned(
          left: 246,
          top: 60,
          width: 606,
          height: 350,
          child: PanelEle(
            titulo: 'Así es mi héroe',
            icono: Icons.auto_awesome_rounded,
            color: widget.color,
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('1. ¿Cómo se ve?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (var i = 0; i < personajesHeroe.length; i++)
                    Tooltip(
                      message: 'Personaje ${i + 1}',
                      child: GestureDetector(
                        onTap: () => setState(() {
                          personaje = i;
                          _tocados.add('p');
                        }),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: 50,
                          height: 50,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: i == personaje ? heroe.colorReal.withValues(alpha: 0.25) : const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: i == personaje ? Colors.black87 : Colors.black12, width: i == personaje ? 2.5 : 1),
                          ),
                          child: Text(personajesHeroe[i], style: const TextStyle(fontSize: 30)),
                        ),
                      ),
                    ),
                ]),
                const SizedBox(height: 10),
                const Text('2. ¿De qué color es su capa?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Wrap(spacing: 8, children: [
                  for (var i = 0; i < coloresHeroe.length; i++)
                    Tooltip(
                      message: 'Color ${i + 1}',
                      child: GestureDetector(
                        onTap: () => setState(() {
                          color = i;
                          _tocados.add('c');
                        }),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                              color: coloresHeroe[i],
                              shape: BoxShape.circle,
                              border: Border.all(color: i == color ? Colors.black87 : Colors.white, width: 3.5)),
                        ),
                      ),
                    ),
                ]),
                const SizedBox(height: 10),
                const Text('3. ¿Cómo se llama?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final n in _nombres)
                    _chip(
                        n,
                        n == nombre,
                        () => setState(() {
                              nombre = n;
                              _tocados.add('n');
                            }),
                        tooltip: 'Nombre $n'),
                ]),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 470,
          top: 420,
          child: Tooltip(
            message: '¡Este es mi héroe!',
            child: BotonJuego(texto: '¡Este es mi héroe!', icono: Icons.check_circle_rounded, color: const Color(0xFF2DB84C), onTap: listo),
          ),
        ),
        const BotonVolverEscena(),
      ],
    );
  }
}

Color oscurecerColor(Color c) => Color.lerp(c, Colors.black, 0.3)!;
