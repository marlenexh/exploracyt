import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/comunes.dart';

/// Tema 2 · Misión 3, paso 1: panel animado por pestaña para explicar, parte
/// por parte, los seres unicelulares y pluricelulares. Cada pestaña tiene un
/// botón que hace avanzar la animación.
class PanelUniPluri extends StatefulWidget {
  const PanelUniPluri({super.key, required this.pestana});
  final int pestana;
  @override
  State<PanelUniPluri> createState() => _PanelUniPluriState();
}

class _PanelUniPluriState extends State<PanelUniPluri> {
  int _etapa = 0;

  static const _datos = [
    // (título, botón, ícono, textos por etapa)
    (
      '¿Cuántas células?',
      'Acercar',
      Icons.zoom_in_rounded,
      [
        'Una ameba y una hoja. ¿Cuántas células tiene cada una? Toca “Acercar”.',
        'La ameba es UNA sola célula: es unicelular.',
        'La hoja tiene MUCHAS células juntas: es pluricelular.',
      ]
    ),
    (
      'Se organizan',
      'Siguiente nivel',
      Icons.layers_rounded,
      [
        'En un ser pluricelular, las células se organizan. Empieza con una célula.',
        'Muchas células iguales forman un tejido.',
        'Varios tejidos forman un órgano, como el corazón.',
        'Los órganos forman un organismo: ¡tú!',
      ]
    ),
    (
      'Una célula hace todo',
      'Ver qué hace',
      Icons.play_circle_rounded,
      [
        'En un ser unicelular, esa única célula hace todas las funciones de la vida.',
        'Se mueve: la ameba estira su cuerpo como un brazo.',
        'Se alimenta: rodea su comida y se la “traga”.',
        'Se reproduce: se divide en dos células nuevas.',
      ]
    ),
    (
      'Bacterias en tu vida',
      'Lavar manos',
      Icons.wash_rounded,
      [
        'En tus manos hay bacterias: unas son útiles y otras pueden enfermarte.',
        '¡Al lavarte las manos con jabón se van las bacterias dañinas!',
        'Las bacterias buenas del yogur y de tu intestino te ayudan a digerir.',
      ]
    ),
  ];

  @override
  void didUpdateWidget(PanelUniPluri old) {
    super.didUpdateWidget(old);
    if (old.pestana != widget.pestana) _etapa = 0;
  }

  @override
  Widget build(BuildContext context) {
    final (titulo, boton, icono, textos) = _datos[widget.pestana.clamp(0, 3)];
    final ultima = _etapa >= textos.length - 1;
    const color = Color(0xFF7E57C2);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(titulo, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF5E35B1))),
        const SizedBox(height: 4),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorUniPluri(widget.pestana, _etapa, t), size: Size.infinite)),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 48,
          child: Text(textos[_etapa], style: const TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w600)),
        ),
        Parpadeo(
          activo: !ultima,
          child: Rebote(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _etapa = ultima ? 0 : _etapa + 1);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(ultima ? Icons.replay_rounded : icono, color: Colors.white, size: 20),
                const SizedBox(width: 6),
                Text(ultima ? 'Otra vez' : boton, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
              ]),
            ),
          ),
        ),
        if (_etapa == 0)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(esTactil() ? '👆 Toca el botón' : '🖱️ Haz clic en el botón',
                textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black54)),
          ),
      ]),
    );
  }
}

/// Dibuja una ameba (célula que cambia de forma).
void dibujarAmeba(Canvas c, Offset centro, double r, double t, {double estirar = 0, Color color = const Color(0xFFCE93D8)}) {
  final p = Path();
  for (var k = 0; k <= 48; k++) {
    final a = k / 48 * 2 * math.pi;
    final brazo = estirar * math.max(0, math.cos(a)) * 0.8;
    final rr = r * (1 + 0.12 * math.sin(a * 3 + t * 1.5) + brazo);
    final q = centro + Offset(math.cos(a), math.sin(a)) * rr;
    k == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
  }
  p.close();
  c.drawPath(p, Paint()..color = color.withValues(alpha: 0.85));
  c.drawPath(
      p,
      Paint()
        ..color = const Color(0xFF8E24AA)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2);
  c.drawCircle(centro + Offset(-r * 0.15, 0), r * 0.25, Paint()..color = const Color(0xFF6A1B9A));
}

/// Dibuja una bacteria (cápsula con flagelo).
void dibujarBacteriaSimple(Canvas c, Offset p, double tam, double t, {bool buena = true}) {
  final color = buena ? const Color(0xFF66BB6A) : const Color(0xFFEF5350);
  c.save();
  c.translate(p.dx, p.dy);
  c.rotate(math.sin(t + p.dx) * 0.3);
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: tam * 2, height: tam), Radius.circular(tam / 2)), Paint()..color = color);
  final fl = Path()..moveTo(tam, 0);
  for (var i = 1; i <= 6; i++) {
    fl.lineTo(tam + i * tam * 0.25, math.sin(t * 8 + i) * tam * 0.25);
  }
  c.drawPath(
      fl,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5);
  c.restore();
}

class _PintorUniPluri extends CustomPainter {
  _PintorUniPluri(this.pestana, this.etapa, this.t);
  final int pestana, etapa;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFF3E5F5));
    final w = s.width, h = s.height;
    switch (pestana) {
      case 0:
        // Izquierda: ameba; derecha: hoja (o su acercamiento)
        dibujarAmeba(c, Offset(w * 0.27, h * 0.45), w * (etapa >= 1 ? 0.16 : 0.08), t);
        textoEn(c, etapa >= 1 ? '1 célula' : 'Ameba', Offset(w * 0.27, h * 0.85), tam: 12, color: const Color(0xFF6A1B9A));
        if (etapa < 2) {
          final hoja = Path()
            ..moveTo(w * 0.73, h * 0.2)
            ..quadraticBezierTo(w * 0.95, h * 0.45, w * 0.73, h * 0.72)
            ..quadraticBezierTo(w * 0.51, h * 0.45, w * 0.73, h * 0.2);
          c.drawPath(hoja, Paint()..color = const Color(0xFF66BB6A));
          textoEn(c, 'Hoja', Offset(w * 0.73, h * 0.85), tam: 12, color: const Color(0xFF2E7D32));
        } else {
          final caja = Rect.fromCenter(center: Offset(w * 0.73, h * 0.45), width: w * 0.42, height: h * 0.6);
          c.save();
          c.clipRRect(RRect.fromRectAndRadius(caja, const Radius.circular(12)));
          for (var y = caja.top; y < caja.bottom; y += 14) {
            for (var x = caja.left - 10; x < caja.right; x += 22) {
              final r = Rect.fromLTWH(x + ((y ~/ 14).isOdd ? 11 : 0), y, 22, 14);
              c.drawRect(r, Paint()..color = const Color(0xFFC5E1A5));
              c.drawRect(
                  r,
                  Paint()
                    ..color = const Color(0xFF558B2F)
                    ..style = PaintingStyle.stroke);
              c.drawCircle(r.center, 1.8, Paint()..color = const Color(0xFF2E7D32));
            }
          }
          c.restore();
          textoEn(c, '¡Muchas células!', Offset(w * 0.73, h * 0.85), tam: 12, color: const Color(0xFF2E7D32));
        }
      case 1:
        final centro = Offset(w / 2, h * 0.45);
        final r = math.min(w, h) * 0.3;
        switch (etapa) {
          case 0:
            dibujarAmeba(c, centro, r * 0.6, t, color: const Color(0xFFFFCCBC));
          case 1:
            for (var i = 0; i < 4; i++) {
              for (var j = 0; j < 4; j++) {
                final p = centro + Offset((i - 1.5) * r * 0.48, (j - 1.5) * r * 0.48);
                c.drawCircle(p, r * 0.22, Paint()..color = const Color(0xFFFFAB91));
                c.drawCircle(p, r * 0.07, Paint()..color = const Color(0xFF6A1B9A));
              }
            }
          case 2:
            final lat = 1 + 0.08 * math.pow(math.max(0, math.sin(t * 6)), 6);
            c.save();
            c.translate(centro.dx, centro.dy);
            c.scale(lat.toDouble());
            final cor = Path()
              ..moveTo(0, r * 0.8)
              ..cubicTo(-r * 1.3, -r * 0.1, -r * 0.5, -r * 1.0, 0, -r * 0.35)
              ..cubicTo(r * 0.5, -r * 1.0, r * 1.3, -r * 0.1, 0, r * 0.8);
            c.drawPath(cor, Paint()..color = const Color(0xFFE53950));
            c.restore();
          default:
            c.drawCircle(centro + Offset(0, -r * 0.7), r * 0.28, Paint()..color = const Color(0xFFFFCC80));
            c.drawRRect(
                RRect.fromRectAndRadius(Rect.fromCenter(center: centro + Offset(0, r * 0.15), width: r * 0.7, height: r * 1.1), const Radius.circular(14)),
                Paint()..color = const Color(0xFF42A5F5));
            c.drawCircle(centro + Offset(r * 0.1, -r * 0.05), r * 0.1, Paint()..color = const Color(0xFFE53950));
        }
        final nombres = ['Célula', 'Tejido', 'Órgano', 'Organismo'];
        for (var i = 0; i < 4; i++) {
          final p = Offset(w * (0.14 + i * 0.24), h * 0.9);
          c.drawCircle(p, 6, Paint()..color = i <= etapa ? const Color(0xFF7E57C2) : Colors.black12);
          if (i == etapa) textoEn(c, nombres[i], p - const Offset(0, 14), tam: 11, color: const Color(0xFF5E35B1));
        }
      case 2:
        final centro = Offset(w * 0.45, h * 0.48);
        final r = math.min(w, h) * 0.18;
        if (etapa == 3) {
          final sep = (math.sin(t * 1.2) * 0.5 + 0.5) * r * 1.2;
          dibujarAmeba(c, centro - Offset(sep, 0), r * 0.85, t);
          dibujarAmeba(c, centro + Offset(sep, 0), r * 0.85, t + 1);
        } else {
          final mov = etapa == 1 ? ((t * 0.3) % 1) * w * 0.3 - w * 0.15 : 0.0;
          dibujarAmeba(c, centro + Offset(mov, 0), r, t, estirar: etapa == 1 ? 0.5 + 0.5 * math.sin(t * 2) : 0);
          if (etapa == 2) {
            final k = (t * 0.4) % 1;
            final comida = Offset.lerp(Offset(w * 0.9, h * 0.48), centro + Offset(r * 0.3, 0), k)!;
            c.drawCircle(comida, 6, Paint()..color = Color.lerp(const Color(0xFF8D6E63), const Color(0x008D6E63), math.max(0, k - 0.8) * 5)!);
          }
        }
      default:
        // La mano con bacterias
        final mano = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.15, h * 0.25, w * 0.5, h * 0.5), const Radius.circular(30));
        c.drawRRect(mano, Paint()..color = const Color(0xFFFFCC80));
        for (var i = 0; i < 4; i++) {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * (0.17 + i * 0.12), h * 0.08, w * 0.09, h * 0.22), const Radius.circular(10)),
              Paint()..color = const Color(0xFFFFCC80));
        }
        final rnd = math.Random(4);
        for (var i = 0; i < 6; i++) {
          final p = Offset(w * 0.2 + rnd.nextDouble() * w * 0.4, h * 0.3 + rnd.nextDouble() * h * 0.4);
          final mala = i.isEven;
          if (etapa >= 1 && mala) continue;
          dibujarBacteriaSimple(c, p, 6, t, buena: !mala);
        }
        if (etapa == 1) {
          for (var i = 0; i < 8; i++) {
            final k = (t * 0.5 + i / 8) % 1;
            c.drawCircle(Offset(w * (0.2 + (i % 4) * 0.12), h * (0.3 + k * 0.4)), 5, Paint()..color = const Color(0xFF81D4FA).withValues(alpha: 1 - k));
          }
        }
        if (etapa == 2) {
          // Vaso de yogur
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.7, h * 0.4, w * 0.22, h * 0.4), const Radius.circular(6)), Paint()..color = Colors.white);
          c.drawRect(Rect.fromLTWH(w * 0.7, h * 0.4, w * 0.22, h * 0.08), Paint()..color = const Color(0xFFF48FB1));
          dibujarBacteriaSimple(c, Offset(w * 0.8, h * 0.62), 5, t);
          textoEn(c, 'Yogur', Offset(w * 0.81, h * 0.88), tam: 11, color: const Color(0xFF5E35B1));
        }
    }
  }

  @override
  bool shouldRepaint(_PintorUniPluri old) => true;
}
