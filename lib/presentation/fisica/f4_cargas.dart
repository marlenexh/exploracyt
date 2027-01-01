import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/ui_divertida.dart' show Reloj;
import '../quimica/q3_comun.dart';

/// Física · Tema 4: cargas positivas y negativas. El niño o la niña elige la
/// carga de dos globos y ve si se atraen o se repelen.
class CargasElectricas extends StatefulWidget {
  const CargasElectricas({super.key, required this.actividad, this.color = const Color(0xFFFFB300)});
  final String actividad;
  final Color color;
  @override
  State<CargasElectricas> createState() => CargasElectricasState();
}

class CargasElectricasState extends State<CargasElectricas> with SingleTickerProviderStateMixin {
  /// Carga de cada globo: 1 = positiva (+), -1 = negativa (−).
  final cargas = [1, 1];
  late final AnimationController mov = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..addListener(() => setState(() {}));

  /// Combinaciones probadas: 'iguales' y 'distintas'.
  final probadas = <String>{};
  bool _fin = false;

  bool get iguales => cargas[0] == cargas[1];
  bool get listo => probadas.length >= 2;

  @override
  void dispose() {
    mov.dispose();
    super.dispose();
  }

  void cambiar(int i) {
    if (mov.isAnimating) return;
    HapticFeedback.selectionClick();
    setState(() => cargas[i] = -cargas[i]);
    mov.value = 0;
  }

  Future<void> acercar() async {
    HapticFeedback.lightImpact();
    mov.value = 0;
    await mov.forward();
    setState(() => probadas.add(iguales ? 'iguales' : 'distintas'));
  }

  String signo(int c) => c > 0 ? '+' : '−';

  String get explicacion {
    if (mov.value < 0.99) {
      return 'Toca un globo para cambiar su carga: positiva (+) o negativa (−). Luego presiona «Acercar» para ver qué pasa.';
    }
    if (iguales) {
      return '¡Se alejan! Tienen cargas iguales (${signo(cargas[0])} y ${signo(cargas[1])}): las cargas iguales SE REPELEN.${listo ? '' : ' Ahora prueba con cargas distintas.'}';
    }
    return '¡Se juntan! Tienen cargas distintas (+ y −): las cargas diferentes SE ATRAEN.${listo ? '' : ' Ahora prueba con cargas iguales.'}';
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Descubriste las cargas eléctricas!',
        mensaje:
            'Hay dos tipos de cargas eléctricas: positiva (+) y negativa (−). Las cargas distintas se atraen y las iguales se repelen. Por eso el globo frotado se pega a tu cabello.');
  }

  @override
  Widget build(BuildContext context) {
    return marcoQ3(
      seccion: '1. Electricidad',
      titulo: 'Cargas que se atraen y se repelen',
      color: widget.color,
      zati: explicacion,
      tituloPanel: 'Lo que descubriste',
      icono: Icons.bolt_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        filaResultado('🎈', 'Globo 1', signo(cargas[0]), widget.color),
        filaResultado('🎈', 'Globo 2', signo(cargas[1]), widget.color),
        const Divider(),
        filaResultado('➕➕', 'Iguales', probadas.contains('iguales') ? 'Se repelen' : '—', widget.color),
        filaResultado('➕➖', 'Distintas', probadas.contains('distintas') ? 'Se atraen' : '—', widget.color),
      ]),
      centro: GestureDetector(
        onTapUp: (d) {
          // El lienzo mide 608 de ancho: la mitad izquierda es el globo 1.
          cambiar(d.localPosition.dx < 304 ? 0 : 1);
        },
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCargas(cargas, mov.value, iguales, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        botonAccion('🎈 Cambiar globo 1', const Color(0xFF1E88E5), mov.isAnimating ? null : () => cambiar(0)),
        botonAccion('🎈 Cambiar globo 2', const Color(0xFFE53935), mov.isAnimating ? null : () => cambiar(1)),
        botonAccion('🤏 Acercar', const Color(0xFF5E35B1), mov.isAnimating ? null : acercar, parpadea: probadas.isEmpty),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorCargas extends CustomPainter {
  _PintorCargas(this.cargas, this.u, this.iguales, this.t);
  final List<int> cargas;
  final double u, t;
  final bool iguales;

  Paint _p(Color c) => Paint()..color = c;

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, _p(const Color(0xFFE3F2FD)));
    c.drawRect(const Rect.fromLTWH(0, 300, 608, 50), _p(const Color(0xFFBBDEFB)));
    // Posición: empiezan separados, se acercan y luego se juntan o se alejan.
    final ida = (u * 2).clamp(0.0, 1.0);
    final vuelta = ((u - 0.5) * 2).clamp(0.0, 1.0);
    var sep = 120 - 50 * ida;
    sep += iguales ? 130 * vuelta : -48 * vuelta;
    final y = 150 + math.sin(t * 2) * 4;
    final pos = [Offset(304 - sep, y), Offset(304 + sep, y)];
    for (var i = 0; i < 2; i++) {
      final p = pos[i];
      final col = cargas[i] > 0 ? const Color(0xFFE53935) : const Color(0xFF1E88E5);
      // Hilo
      final path = Path()
        ..moveTo(p.dx, p.dy + 62)
        ..quadraticBezierTo(p.dx + 10, p.dy + 100, p.dx, p.dy + 150);
      c.drawPath(
          path,
          Paint()
            ..color = const Color(0xFF546E7A)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
      // Globo
      c.drawOval(Rect.fromCenter(center: p, width: 104, height: 124), _p(col));
      c.drawOval(Rect.fromCenter(center: p + const Offset(-22, -28), width: 22, height: 32), _p(const Color(0x66FFFFFF)));
      c.drawPath(
          Path()
            ..moveTo(p.dx - 7, p.dy + 66)
            ..lineTo(p.dx + 7, p.dy + 66)
            ..lineTo(p.dx, p.dy + 56)
            ..close(),
          _p(col));
      // Cargas dibujadas sobre el globo
      for (var k = 0; k < 5; k++) {
        final a = k * 2 * math.pi / 5 + t * 0.6;
        textoEn(c, cargas[i] > 0 ? '+' : '−', p + Offset(math.cos(a) * 28, math.sin(a) * 34), tam: 20, color: Colors.white, peso: FontWeight.w900);
      }
      textoEn(c, 'Globo ${i + 1}: ${cargas[i] > 0 ? 'positiva (+)' : 'negativa (−)'}', Offset(i == 0 ? 150 : 458, 30),
          tam: 14, color: Colors.white, fondo: col);
    }
    if (u >= 0.99) {
      textoEn(c, iguales ? '⬅  ¡Se repelen!  ➡' : '➡  ¡Se atraen!  ⬅', const Offset(304, 325), tam: 18, color: Colors.white, fondo: const Color(0xFF5E35B1));
    } else {
      textoEn(c, 'Toca un globo para cambiar su carga', const Offset(304, 325), tam: 13, color: const Color(0xFF37474F), fondo: const Color(0xCCFFFFFF));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}
