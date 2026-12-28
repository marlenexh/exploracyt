import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../electronica/comun.dart';
import 'heroe.dart';

/// Programación · ¿Cómo son los códigos? La misma orden («saluda 3 veces»)
/// escrita en varios lenguajes de programación. Al tocar un lenguaje se
/// escribe su código letra por letra y el héroe lo ejecuta en el escenario.

class Lenguaje {
  const Lenguaje(this.nombre, this.emoji, this.color, this.paraQue, this.usos, this.codigo);
  final String nombre, emoji, paraQue;
  final Color color;
  final List<String> usos;

  /// Líneas de código; `null` para mostrar bloques en lugar de texto.
  final List<String>? codigo;
}

const lenguajes = [
  Lenguaje('Bloques', '🧩', Color(0xFFFFAB19), 'Para empezar: se arma con piezas, sin escribir.', ['🎮', '🎨', '🤖'], null),
  Lenguaje('Python', '🐍', Color(0xFF3776AB), 'Fácil de leer. Se usa en ciencia, videojuegos e inteligencia artificial.', [
    '🔬',
    '🎮',
    '🧠'
  ], [
    'for i in range(3):',
    '    print("¡Hola!")',
  ]),
  Lenguaje('JavaScript', '🌐', Color(0xFFE0A800), 'Hace que las páginas de internet y las apps se muevan.', [
    '🌐',
    '📱',
    '🎬'
  ], [
    'for (let i = 0; i < 3; i++) {',
    '  console.log("¡Hola!");',
    '}',
  ]),
  Lenguaje('C++', '⚙️', Color(0xFF00599C), 'Muy rápido: para videojuegos grandes y robots.', [
    '🕹️',
    '🤖',
    '🚗'
  ], [
    'for (int i = 0; i < 3; i++) {',
    '  cout << "¡Hola!";',
    '}',
  ]),
];

const _clave = {'for', 'in', 'range', 'let', 'int', 'print', 'console', 'log', 'cout'};

/// Colorea una línea de código como lo hacen los editores.
TextSpan colorearCodigo(String linea) {
  final partes = <TextSpan>[];
  final re = RegExp(r'"[^"]*"?|\d+|[A-Za-z_]+|.');
  for (final m in re.allMatches(linea)) {
    final t = m.group(0)!;
    final Color c;
    if (t.startsWith('"')) {
      c = const Color(0xFF7CB342);
    } else if (RegExp(r'^\d+$').hasMatch(t)) {
      c = const Color(0xFFFFA726);
    } else if (_clave.contains(t)) {
      c = const Color(0xFFCE93D8);
    } else {
      c = const Color(0xFFECEFF1);
    }
    partes.add(TextSpan(text: t, style: TextStyle(color: c)));
  }
  return TextSpan(children: partes, style: const TextStyle(fontFamily: 'monospace', fontSize: 15, fontWeight: FontWeight.w700, height: 1.35));
}

class LenguajesIlustrados extends StatefulWidget {
  const LenguajesIlustrados({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<LenguajesIlustrados> createState() => LenguajesIlustradosState();
}

class LenguajesIlustradosState extends State<LenguajesIlustrados> with TickerProviderStateMixin {
  int? sel;
  final vistos = <int>{};

  /// Avance de la escritura del código (0 a 1) y de la ejecución (0 a 1).
  late final AnimationController _escribe = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..addListener(_r);
  late final AnimationController _corre = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..addListener(_r);

  void _r() => setState(() {});

  @override
  void dispose() {
    _escribe.dispose();
    _corre.dispose();
    super.dispose();
  }

  Future<void> elegir(int i) async {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      vistos.add(i);
    });
    _corre.value = 0;
    await _escribe.forward(from: 0);
    if (mounted && sel == i) _corre.forward(from: 0);
  }

  bool get listo => vistos.length == lenguajes.length;

  String get _mensaje {
    final s = sel;
    if (s == null) {
      return 'Las personas hablamos idiomas distintos: «hola», «hello», «niltze». ¡Las computadoras también! Cada lenguaje de programación escribe las órdenes a su manera. Toca un lenguaje.';
    }
    if (listo)
      return '¡Viste los ${lenguajes.length} lenguajes! Todos dicen lo mismo: saluda 3 veces. Por dentro, la computadora solo entiende ceros y unos (el lenguaje máquina); un programa traductor convierte tu código a 0101.';
    final l = lenguajes[s];
    return '${l.emoji} ${l.nombre}: ${l.paraQue} Toca otro lenguaje (llevas ${vistos.length} de ${lenguajes.length}).';
  }

  @override
  Widget build(BuildContext context) {
    final s = sel;
    final l = s == null ? null : lenguajes[s];
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Los códigos', 'Una orden, muchos lenguajes', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 190, child: GloboZatiEle(_mensaje, tam: 13)),
        // Lenguajes
        Positioned(
          left: 8,
          top: 258,
          width: 230,
          height: 214,
          child: Column(children: [
            for (var i = 0; i < lenguajes.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Tooltip(
                  message: 'Lenguaje ${lenguajes[i].nombre}',
                  child: Material(
                    color: i == s ? lenguajes[i].color : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    elevation: i == s ? 5 : 1,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => elegir(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: Row(children: [
                          Text(lenguajes[i].emoji, style: const TextStyle(fontSize: 24)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(lenguajes[i].nombre,
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: i == s ? Colors.white : ColoresJuego.texto)),
                          ),
                          if (vistos.contains(i)) Icon(Icons.check_circle_rounded, size: 20, color: i == s ? Colors.white : const Color(0xFF2E7D32)),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        // La orden y su código
        Positioned(
          left: 246,
          top: 60,
          width: 330,
          height: 350,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color(0xFF263238), borderRadius: BorderRadius.circular(18), border: Border.all(color: l?.color ?? Colors.white54, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Text('🗣️', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 6),
                const Expanded(child: Text('La orden: «Saluda 3 veces»', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800))),
                if (l != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: l.color, borderRadius: BorderRadius.circular(10)),
                    child: Text('${l.emoji} ${l.nombre}', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
                  ),
              ]),
              const Divider(color: Colors.white24),
              Expanded(child: l == null ? _vacio() : (l.codigo == null ? _bloques() : _codigo(l.codigo!))),
              if (l != null) ...[
                const Divider(color: Colors.white24),
                Row(children: [
                  const Text('Se usa para:', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w700)),
                  const SizedBox(width: 6),
                  for (final u in l.usos) Padding(padding: const EdgeInsets.only(right: 6), child: Text(u, style: const TextStyle(fontSize: 26))),
                ]),
              ],
            ]),
          ),
        ),
        // Escenario donde el héroe ejecuta el código
        Positioned(
          left: 584,
          top: 60,
          width: 268,
          height: 350,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorEscena(heroeActual, _corre.value, s == null ? null : lenguajes[s].color, t))),
          ),
        ),
        if (listo)
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: 3,
                  titulo: '¡Políglota del código!',
                  mensaje:
                      'Un código son instrucciones escritas en un lenguaje de programación. Hay muchos lenguajes, y cada uno es bueno para algo distinto.'),
            ),
          ),
        const BotonVolverEscena(),
      ],
    );
  }

  Widget _vacio() => const Center(
        child: Text('👈 Elige un lenguaje para ver cómo se escribe la orden.',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w700)),
      );

  Widget _codigo(List<String> lineas) {
    final total = lineas.fold(0, (a, x) => a + x.length);
    var quedan = (_escribe.value * total).round();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final (i, x) in lineas.indexed)
        Builder(builder: (_) {
          final n = math.min(quedan, x.length);
          quedan -= n;
          final cursor = n < x.length && n > 0 || (i == lineas.length - 1 && n == x.length && _escribe.isAnimating);
          return Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 22, child: Text('${i + 1}', style: const TextStyle(color: Colors.white38, fontFamily: 'monospace', fontSize: 13, height: 1.6))),
              Expanded(
                  child: Text.rich(
                      TextSpan(children: [colorearCodigo(x.substring(0, n)), if (cursor) const TextSpan(text: '▌', style: TextStyle(color: Colors.white))]))),
            ]),
          );
        }),
    ]);
  }

  Widget _bloques() {
    final v = _escribe.value;
    Widget pieza(String t, Color c, double desde, {double izq = 0}) => Opacity(
          opacity: ((v - desde) * 4).clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - ((v - desde) * 4).clamp(0, 1))),
            child: Container(
              margin: EdgeInsets.only(left: izq, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                  color: c,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: Color.lerp(c, Colors.black, 0.4)!, offset: const Offset(0, 3))]),
              child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            ),
          ),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      pieza('🚩 al empezar', const Color(0xFFFFBF00), 0),
      pieza('🔁 repetir 3 veces', const Color(0xFFFFAB19), 0.2),
      pieza('💬 decir «¡Hola!»', const Color(0xFF9966FF), 0.45, izq: 24),
    ]);
  }
}

class _PintorEscena extends CustomPainter {
  _PintorEscena(this.h, this.avance, this.color, this.t);
  final Heroe h;
  final double avance, t;
  final Color? color;

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF81D4FA), Color(0xFFE1F5FE)])
              .createShader(Offset.zero & s));
    // Escenario de teatro
    final piso = Rect.fromLTWH(0, s.height * 0.72, s.width, s.height * 0.28);
    c.drawRect(piso, relleno(const Color(0xFF8D6E63)));
    c.drawRect(Rect.fromLTWH(0, piso.top, s.width, 6), relleno(const Color(0xFF5D4037)));
    for (final lado in [0.0, 1.0]) {
      final x = lado * s.width;
      c.drawPath(
          Path()
            ..moveTo(x, 0)
            ..lineTo(x + (lado == 0 ? 50 : -50), 0)
            ..quadraticBezierTo(x + (lado == 0 ? 26 : -26), s.height * 0.4, x + (lado == 0 ? 34 : -34), s.height * 0.72)
            ..lineTo(x, s.height * 0.72)
            ..close(),
          relleno(const Color(0xFFC62828)));
    }
    textoEn(c, 'Pantalla de resultados', Offset(s.width / 2, 16), tam: 12, color: const Color(0xFF01579B));
    // El héroe saluda 3 veces
    final vuelta = (avance * 3).floor().clamp(0, 2);
    final f = (avance * 3) % 1;
    final saludando = avance > 0 && avance < 1;
    final centro = Offset(s.width / 2, s.height * 0.56 - (saludando ? math.sin(f * math.pi) * 14 : 0));
    c.drawOval(Rect.fromCenter(center: Offset(s.width / 2, s.height * 0.74), width: 90, height: 16), relleno(const Color(0x33000000)));
    c.drawCircle(centro, 46, relleno(h.colorReal));
    dibujarEmoji(c, h.emoji, centro, 64);
    if (saludando) dibujarEmoji(c, '👋', centro + Offset(52, -30 + math.sin(t * 18) * 6), 34);
    // Globos de "¡Hola!"
    final hechos = avance >= 1 ? 3 : (saludando ? vuelta + (f > 0.3 ? 1 : 0) : 0);
    for (var k = 0; k < hechos; k++) {
      final g = Rect.fromCenter(center: Offset(50 + k * 84.0, 52.0 + (k.isOdd ? 22 : 0)), width: 72, height: 34);
      c.drawRRect(RRect.fromRectAndRadius(g, const Radius.circular(14)), relleno(Colors.white));
      c.drawRRect(RRect.fromRectAndRadius(g, const Radius.circular(14)), linea(color ?? Colors.grey, 2.5));
      textoEn(c, '¡Hola!', g.center, tam: 15, color: const Color(0xFF37474F));
    }
    // Contador
    textoEn(c, hechos == 0 ? '' : '$hechos de 3', Offset(s.width / 2, s.height * 0.88), tam: 18, color: Colors.white);
  }

  @override
  bool shouldRepaint(_PintorEscena old) => true;
}
