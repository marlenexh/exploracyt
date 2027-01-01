import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/ui_divertida.dart' show Reloj;
import 'q3_comun.dart';

/// Química · Tema 4: la manzana que se oxida. Tres mitades de manzana
/// (sin nada, con limón y con almíbar) cambian de color con el tiempo.
class LabManzanaOxidada extends StatefulWidget {
  const LabManzanaOxidada({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<LabManzanaOxidada> createState() => LabManzanaOxidadaState();
}

/// Cada plato: nombre, rapidez con la que se pone café (1 = la más rápida).
const platosManzana = <(String, String, double)>[
  ('Sin nada', '🍎', 1.0),
  ('Con limón', '🍋', 0.35),
  ('Con almíbar', '🍯', 0.1),
];

class LabManzanaOxidadaState extends State<LabManzanaOxidada> with SingleTickerProviderStateMixin {
  late final AnimationController tiempo = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..addListener(() => setState(() {}));
  bool _fin = false;

  /// Minutos que han pasado (de 0 a 60).
  double get minutos => tiempo.value * 60;
  bool get listo => minutos >= 59.9;

  /// Qué tan café está cada plato (0 = fresca, 1 = muy café).
  double oxido(int i) => (tiempo.value * platosManzana[i].$3).clamp(0.0, 1.0);

  @override
  void dispose() {
    tiempo.dispose();
    super.dispose();
  }

  Future<void> adelantar() async {
    HapticFeedback.lightImpact();
    final meta = math.min(60, minutos.round() + 20) / 60;
    await tiempo.animateTo(meta, duration: const Duration(milliseconds: 900));
  }

  String get explicacion {
    final m = minutos;
    if (m < 1) {
      return 'Partimos una manzana en tres mitades. A una no le ponemos nada, a otra le ponemos jugo de limón y a otra almíbar (agua con azúcar). ¡Adelanta el tiempo!';
    }
    if (m < 30) {
      return 'Minuto ${m.round()}: la mitad sin nada empieza a ponerse café. El oxígeno del aire está cambiando la manzana: se está OXIDANDO.';
    }
    if (!listo) return 'Minuto ${m.round()}: la de limón y la de almíbar casi no han cambiado. ¿Por qué será?';
    return 'El limón es ácido y frena la oxidación. El almíbar cubre la manzana como una capa y no deja que el aire la toque. Por eso las dos se conservan mejor.';
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Salvaste la manzana!',
        mensaje:
            'Cuando partes una manzana, el oxígeno del aire la oxida y se pone café: es un cambio permanente. El limón y el almíbar la protegen, por eso se usan para conservar la fruta picada.');
  }

  @override
  Widget build(BuildContext context) {
    String estado(int i) {
      final o = oxido(i);
      if (o < 0.2) return 'Fresca';
      if (o < 0.5) return 'Un poco café';
      return 'Muy café';
    }

    return marcoQ3(
      seccion: 'Laboratorio',
      titulo: 'La manzana que se oxida',
      color: widget.color,
      zati: explicacion,
      tituloPanel: 'Color de cada mitad',
      icono: Icons.visibility_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < platosManzana.length; i++) filaResultado(platosManzana[i].$2, platosManzana[i].$1, estado(i), widget.color),
        const Divider(),
        Text('Tiempo: ${minutos.round()} minutos', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorManzanas([for (var i = 0; i < 3; i++) oxido(i)], minutos, t), size: Size.infinite)),
      abajo: Wrap(children: [
        botonAccion('⏩ +20 minutos', const Color(0xFF5E35B1), tiempo.isAnimating || listo ? null : adelantar, parpadea: minutos < 1),
        botonAccion('⏪ Minuto 0', const Color(0xFF00897B), tiempo.isAnimating || minutos < 0.5 ? null : () => tiempo.animateTo(0)),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorManzanas extends CustomPainter {
  _PintorManzanas(this.oxido, this.minutos, this.t);
  final List<double> oxido;
  final double minutos, t;

  Paint _p(Color c) => Paint()..color = c;

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, _p(const Color(0xFFFFF3E0)));
    // Mesa de madera
    c.drawRect(const Rect.fromLTWH(0, 250, 608, 100), _p(const Color(0xFFA1887F)));
    for (var k = 0; k < 4; k++) {
      c.drawLine(Offset(0, 270 + k * 20.0), Offset(608, 270 + k * 20.0), _p(const Color(0xFF8D6E63))..strokeWidth = 2);
    }
    // Moléculas de oxígeno flotando en el aire
    for (var k = 0; k < 9; k++) {
      final x = (k * 71 + t * 30) % 608;
      final y = 60 + (k * 37 % 110) + math.sin(t * 2 + k) * 6;
      c.drawCircle(Offset(x - 5, y), 6, _p(const Color(0x664FC3F7)));
      c.drawCircle(Offset(x + 5, y), 6, _p(const Color(0x664FC3F7)));
    }
    textoEn(c, 'O₂  oxígeno del aire', const Offset(500, 30), tam: 12, color: const Color(0xFF0277BD), fondo: const Color(0xCCFFFFFF));

    for (var i = 0; i < 3; i++) {
      final cx = 110.0 + i * 194;
      const cy = 200.0;
      // Plato
      c.drawOval(Rect.fromCenter(center: Offset(cx, cy + 52), width: 170, height: 40), _p(const Color(0xFFECEFF1)));
      c.drawOval(Rect.fromCenter(center: Offset(cx, cy + 50), width: 140, height: 28), _p(const Color(0xFFFFFFFF)));
      // Piel de la manzana (mitad vista de frente)
      final cuerpo = Rect.fromCenter(center: Offset(cx, cy), width: 120, height: 104);
      c.drawOval(cuerpo, _p(const Color(0xFFC62828)));
      // Pulpa: de crema a café según la oxidación
      final pulpa = Color.lerp(const Color(0xFFFFF8E1), const Color(0xFF8D6E63), oxido[i])!;
      c.drawOval(cuerpo.deflate(9), _p(pulpa));
      // Manchas cafés
      if (oxido[i] > 0.2) {
        for (var k = 0; k < 6; k++) {
          final a = k * 1.1 + i;
          c.drawCircle(Offset(cx + math.cos(a) * 30, cy + math.sin(a) * 24), 5 + 6 * oxido[i],
              _p(Color.lerp(const Color(0x00795548), const Color(0x995D4037), oxido[i])!));
        }
      }
      // Semillas y corazón
      c.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: 30, height: 44), _p(Color.lerp(const Color(0xFFFFECB3), const Color(0xFF6D4C41), oxido[i])!));
      c.drawOval(Rect.fromCenter(center: Offset(cx - 6, cy), width: 7, height: 12), _p(const Color(0xFF3E2723)));
      c.drawOval(Rect.fromCenter(center: Offset(cx + 6, cy), width: 7, height: 12), _p(const Color(0xFF3E2723)));
      // Tallo
      c.drawRect(Rect.fromCenter(center: Offset(cx, cy - 56), width: 5, height: 16), _p(const Color(0xFF5D4037)));
      // Capa protectora
      if (i == 1) {
        for (var k = 0; k < 5; k++) {
          c.drawCircle(Offset(cx - 36 + k * 18.0, cy - 20 + (k.isEven ? 0 : 12)), 4, _p(const Color(0xAAFFEB3B)));
        }
      }
      if (i == 2) {
        c.drawOval(
            cuerpo.inflate(4),
            Paint()
              ..color = const Color(0x66FFB300)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 7);
      }
      textoEn(c, '${platosManzana[i].$2} ${platosManzana[i].$1}', Offset(cx, 318), tam: 14, color: Colors.white, fondo: const Color(0xFF6D4C41));
    }
    textoEn(c, '⏱ ${minutos.round()} min', const Offset(70, 30), tam: 16, color: Colors.white, fondo: const Color(0xFF5E35B1));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}
