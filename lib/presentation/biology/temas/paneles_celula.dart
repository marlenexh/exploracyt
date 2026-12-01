import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/comunes.dart';

/// Paneles interactivos que acompañan la explicación de la célula vegetal y
/// de la célula animal (uno por pestaña): se toca un botón y se ve qué pasa.
class PanelCelulaInteractiva extends StatefulWidget {
  const PanelCelulaInteractiva({super.key, required this.vegetal, required this.pestana});
  final bool vegetal;
  final int pestana;
  @override
  State<PanelCelulaInteractiva> createState() => _PanelCelulaInteractivaState();
}

class _PanelCelulaInteractivaState extends State<PanelCelulaInteractiva> {
  double _accion = 0; // 0…1: cuánto se aplicó la acción (empujar, luz, agua…)
  bool _probado = false;

  @override
  void didUpdateWidget(PanelCelulaInteractiva old) {
    super.didUpdateWidget(old);
    if (old.pestana != widget.pestana || old.vegetal != widget.vegetal) {
      _accion = 0;
      _probado = false;
    }
  }

  (String titulo, String boton, IconData icono, String antes, String despues) get _info {
    if (widget.vegetal) {
      return switch (widget.pestana) {
        0 => (
            'Prueba la pared',
            'Empujar',
            Icons.back_hand_rounded,
            'Empuja las dos células y compara.',
            'La animal se aplasta; la vegetal no: ¡su pared celular la protege!'
          ),
        1 => (
            'Fotosíntesis',
            'Dar luz',
            Icons.wb_sunny_rounded,
            'Dale luz a la célula.',
            'Con luz, los cloroplastos fabrican alimento y sueltan oxígeno (O₂).'
          ),
        2 => ('La vacuola', 'Dar agua', Icons.water_drop_rounded, 'Dale agua a la célula.', 'La vacuola se llena de agua y la célula queda firme.'),
        _ => (
            'Riega la planta',
            'Regar',
            Icons.local_drink_rounded,
            'La planta está marchita. ¡Riégala!',
            'Sus vacuolas se llenaron de agua: ¡la planta se levantó!'
          ),
      };
    }
    return switch (widget.pestana) {
      0 => (
          'Forma flexible',
          'Mover',
          Icons.waving_hand_rounded,
          'Toca el botón y mira la célula.',
          'Sin pared celular, la célula animal puede cambiar de forma.'
        ),
      1 => (
          'Energía',
          'Dar alimento',
          Icons.restaurant_rounded,
          'Dale alimento a la célula.',
          'Las mitocondrias usan el alimento y el oxígeno para producir energía.'
        ),
      2 => (
          'El núcleo manda',
          'Enviar orden',
          Icons.campaign_rounded,
          'Haz que el núcleo envíe una orden.',
          'El núcleo es el centro de control: envía instrucciones a toda la célula.'
        ),
      _ => (
          'Cerrar una herida',
          'Dividir',
          Icons.call_split_rounded,
          'Las células se dividen para cerrar heridas.',
          '¡Una célula se dividió en dos! Así crece tu cuerpo y sanan las heridas.'
        ),
    };
  }

  void _hacer() {
    HapticFeedback.lightImpact();
    setState(() => _probado = true);
    final inicio = _accion;
    // Animación sencilla de 0 → 1
    const pasos = 30;
    for (var i = 1; i <= pasos; i++) {
      Future.delayed(Duration(milliseconds: 25 * i), () {
        if (!mounted) return;
        setState(() => _accion = inicio >= 1 ? 1 - i / pasos : i / pasos);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final (titulo, boton, icono, antes, despues) = _info;
    final color = widget.vegetal ? const Color(0xFF43A047) : const Color(0xFFE0608B);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(titulo, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: oscurecer(color, 0.1))),
        const SizedBox(height: 4),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Reloj(
              builder: (_, t) => CustomPaint(painter: _PintorPanel(widget.vegetal, widget.pestana, _accion, t), size: Size.infinite),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(_probado && _accion > 0.5 ? despues : antes, style: const TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Parpadeo(
          activo: !_probado,
          child: Rebote(
            onTap: _hacer,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(icono, color: Colors.white, size: 20),
                const SizedBox(width: 6),
                Text(_accion >= 1 ? 'Otra vez' : boton, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
              ]),
            ),
          ),
        ),
        if (!_probado)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(esTactil() ? '👆 Toca el botón' : '🖱️ Haz clic en el botón',
                textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black54)),
          ),
      ]),
    );
  }
}

class _PintorPanel extends CustomPainter {
  _PintorPanel(this.vegetal, this.pestana, this.a, this.t);
  final bool vegetal;
  final int pestana;
  final double a, t;

  void _celulaVegetal(Canvas c, Rect r, {double agua = 1, double luz = 0}) {
    final rr = RRect.fromRectAndRadius(r, const Radius.circular(10));
    c.drawRRect(rr, Paint()..color = const Color(0xFFF1F8E9));
    c.drawRRect(
        rr,
        Paint()
          ..color = const Color(0xFF689F38)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5);
    final vac = Rect.fromCenter(center: r.center, width: r.width * (0.3 + 0.35 * agua), height: r.height * (0.3 + 0.35 * agua));
    c.drawRRect(RRect.fromRectAndRadius(vac, const Radius.circular(20)), Paint()..color = const Color(0xFF81D4FA));
    c.drawCircle(r.topRight + Offset(-r.width * 0.18, r.height * 0.2), r.width * 0.1, Paint()..color = const Color(0xFF7E57C2));
    for (var i = 0; i < 6; i++) {
      final p = Offset(r.left + r.width * (i.isEven ? 0.14 : 0.86), r.top + r.height * (0.2 + i * 0.12));
      c.drawOval(Rect.fromCenter(center: p, width: 14, height: 8), Paint()..color = Color.lerp(const Color(0xFF2E7D32), const Color(0xFF76FF03), luz)!);
    }
  }

  Path _blob(Offset centro, double rad, double fase, double deformar) {
    final p = Path();
    for (var k = 0; k <= 40; k++) {
      final ang = k / 40 * 2 * math.pi;
      final rr = rad * (1 + deformar * 0.25 * math.sin(ang * 3 + fase) + 0.04 * math.sin(ang * 5 + t));
      final q = centro + Offset(math.cos(ang), math.sin(ang)) * rr;
      k == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
    }
    return p..close();
  }

  void _celulaAnimal(Canvas c, Offset centro, double rad, {double deformar = 0, double fase = 0, Color nucleo = const Color(0xFF7E57C2)}) {
    final forma = _blob(centro, rad, fase, deformar);
    c.drawPath(forma, Paint()..color = const Color(0xFFFFE0B2));
    c.drawPath(
        forma,
        Paint()
          ..color = const Color(0xFFE0608B)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    c.drawCircle(centro, rad * 0.3, Paint()..color = nucleo);
  }

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFFDF5));
    final w = s.width, h = s.height;
    if (vegetal) {
      switch (pestana) {
        case 0: // pared: empujar
          final empuje = math.sin(a * math.pi);
          c.drawPath(_blob(Offset(w * 0.27, h * 0.5), w * 0.2, 0, 0), Paint()..color = const Color(0xFFFFE0B2));
          c.save();
          c.translate(w * 0.27, h * 0.5);
          c.scale(1 + 0.3 * empuje, 1 - 0.4 * empuje);
          c.translate(-w * 0.27, -h * 0.5);
          _celulaAnimal(c, Offset(w * 0.27, h * 0.5), w * 0.2);
          c.restore();
          _celulaVegetal(c, Rect.fromCenter(center: Offset(w * 0.73, h * 0.5), width: w * 0.36, height: h * 0.45));
          for (final x in [0.27, 0.73]) {
            final y = h * (0.12 + 0.12 * empuje);
            c.drawLine(
                Offset(w * x, y - 18),
                Offset(w * x, y),
                Paint()
                  ..color = Colors.black54
                  ..strokeWidth = 4);
            c.drawPath(
                Path()
                  ..moveTo(w * x - 7, y - 4)
                  ..lineTo(w * x + 7, y - 4)
                  ..lineTo(w * x, y + 6)
                  ..close(),
                Paint()..color = Colors.black54);
          }
        case 1: // fotosíntesis
          c.drawCircle(Offset(w * 0.82, h * 0.12), 16 + 4 * a, Paint()..color = Color.lerp(const Color(0xFFBDBDBD), const Color(0xFFFFD54F), a)!);
          if (a > 0) {
            for (var i = 0; i < 4; i++) {
              final k = (t * 0.6 + i / 4) % 1;
              c.drawLine(
                  Offset(w * 0.78, h * 0.18) + Offset(-k * w * 0.3, k * h * 0.25),
                  Offset(w * 0.78, h * 0.18) + Offset(-k * w * 0.3 - 8, k * h * 0.25 + 6),
                  Paint()
                    ..color = const Color(0xFFFFC107)
                    ..strokeWidth = 3);
            }
          }
          final r = Rect.fromCenter(center: Offset(w * 0.45, h * 0.58), width: w * 0.6, height: h * 0.58);
          _celulaVegetal(c, r, luz: a);
          if (a > 0.5) {
            for (var i = 0; i < 5; i++) {
              final k = (t * 0.4 + i / 5) % 1;
              final p = Offset(r.left + r.width * (0.15 + i * 0.18), r.top - k * h * 0.25);
              c.drawCircle(p, 7, Paint()..color = const Color(0xFF81D4FA).withValues(alpha: 1 - k));
              textoEn(c, 'O₂', p, tam: 8, color: const Color(0xFF01579B));
            }
          }
        case 2: // vacuola
          _celulaVegetal(c, Rect.fromCenter(center: Offset(w / 2, h / 2), width: w * 0.7, height: h * 0.7), agua: a);
          textoEn(c, a > 0.5 ? 'Firme 💪' : 'Sin agua', Offset(w / 2, h * 0.08), tam: 12, color: const Color(0xFF01579B));
        default: // regar la planta
          c.drawRect(Rect.fromLTWH(w * 0.32, h * 0.72, w * 0.36, h * 0.24), Paint()..color = const Color(0xFF8D6E63));
          final tallo = Path()..moveTo(w * 0.5, h * 0.72);
          final punta = Offset(w * 0.5 + (1 - a) * w * 0.28, h * (0.3 + (1 - a) * 0.28));
          tallo.quadraticBezierTo(w * 0.5, h * 0.45, punta.dx, punta.dy);
          c.drawPath(
              tallo,
              Paint()
                ..color = const Color(0xFF388E3C)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6);
          for (final lado in [-1.0, 1.0]) {
            final hoja = Offset(w * 0.5 + lado * w * 0.12, h * (0.55 + (1 - a) * 0.1));
            c.drawOval(Rect.fromCenter(center: hoja, width: w * 0.2, height: h * 0.07),
                Paint()..color = Color.lerp(const Color(0xFFAFB42B), const Color(0xFF43A047), a)!);
          }
          c.drawCircle(punta, 12, Paint()..color = Color.lerp(const Color(0xFFBCAAA4), const Color(0xFFFFEB3B), a)!);
          if (a > 0 && a < 1) {
            for (var i = 0; i < 4; i++) {
              c.drawCircle(Offset(w * (0.38 + i * 0.08), h * (0.4 + ((t * 2 + i / 4) % 1) * 0.3)), 3, Paint()..color = const Color(0xFF29B6F6));
            }
          }
      }
      return;
    }
    switch (pestana) {
      case 0: // forma flexible
        _celulaAnimal(c, Offset(w / 2, h / 2), w * 0.32, deformar: a, fase: t * 2);
      case 1: // energía
        _celulaAnimal(c, Offset(w / 2, h / 2), w * 0.36);
        for (final p in [Offset(w * 0.32, h * 0.62), Offset(w * 0.68, h * 0.4), Offset(w * 0.6, h * 0.68)]) {
          c.drawOval(Rect.fromCenter(center: p, width: 30, height: 14), Paint()..color = Color.lerp(const Color(0xFFFFAB91), const Color(0xFFFF3D00), a)!);
          if (a > 0.5) textoEn(c, '⚡', p + Offset(0, -16 - 4 * math.sin(t * 6)), tam: 14, color: const Color(0xFFFFC107));
        }
        if (a > 0) {
          final k = (t * 0.5) % 1;
          c.drawCircle(Offset(w * (0.1 + 0.3 * k), h * 0.15), 9, Paint()..color = const Color(0xFFE53935));
        }
      case 2: // núcleo manda
        _celulaAnimal(c, Offset(w / 2, h / 2), w * 0.38, nucleo: Color.lerp(const Color(0xFF7E57C2), const Color(0xFFB388FF), a)!);
        if (a > 0) {
          for (var i = 0; i < 3; i++) {
            final k = (t * 0.7 + i / 3) % 1;
            c.drawCircle(
                Offset(w / 2, h / 2),
                w * 0.12 + k * w * 0.26,
                Paint()
                  ..color = const Color(0xFF7E57C2).withValues(alpha: (1 - k) * 0.8)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3);
          }
        }
      default: // división celular
        final sep = a * w * 0.22;
        if (a < 0.05) {
          _celulaAnimal(c, Offset(w / 2, h / 2), w * 0.28);
        } else {
          _celulaAnimal(c, Offset(w / 2 - sep, h / 2), w * (0.2 + 0.05 * (1 - a)));
          _celulaAnimal(c, Offset(w / 2 + sep, h / 2), w * (0.2 + 0.05 * (1 - a)));
        }
    }
  }

  @override
  bool shouldRepaint(_PintorPanel old) => true;
}
