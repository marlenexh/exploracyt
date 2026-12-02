import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'ilustraciones.dart';
import 'motor.dart' show Emoji, dibujarEmoji;

/// Tema 4 · Misión 1: la reproducción de las plantas.

Widget encabezadoT4(String seccion, String titulo, Color color) => Positioned(
      left: 64,
      top: 10,
      right: 8,
      child: Row(children: [
        EtiquetaSeccion(seccion),
        const SizedBox(width: 10),
        Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo(titulo, tam: 22, color: oscurecer(color, 0.05)))),
      ]),
    );

Offset _q(Rect r, double x, double y) => Offset(r.left + x * r.width, r.top + y * r.height);

/// Dibuja una flor en corte con sus partes reproductoras.
void dibujarFlor(Canvas c, Rect r, double t, String? sel, {double polen = 0, double fruto = 0}) {
  final centro = _q(r, 0.5, 0.52);
  final w = r.width;
  // Tallo y hojas
  c.drawLine(
      _q(r, 0.5, 0.7),
      _q(r, 0.5, 1.0),
      Paint()
        ..color = const Color(0xFF558B2F)
        ..strokeWidth = w * 0.05);
  c.drawOval(Rect.fromCenter(center: _q(r, 0.38, 0.88), width: w * 0.22, height: w * 0.09), Paint()..color = const Color(0xFF7CB342));
  // Sépalos (verdes, abajo)
  for (final dx in [-0.17, 0.17]) {
    final p = Path()
      ..moveTo(_q(r, 0.5, 0.7).dx, _q(r, 0.5, 0.7).dy)
      ..quadraticBezierTo(_q(r, 0.5 + dx * 1.3, 0.7).dx, _q(r, 0.5 + dx * 1.3, 0.7).dy, _q(r, 0.5 + dx * 1.6, 0.6).dx, _q(r, 0.5 + dx * 1.6, 0.6).dy)
      ..close();
    c.drawPath(p, Paint()..color = const Color(0xFF689F38));
  }
  if (fruto > 0) {
    // El ovario crece y se vuelve fruto
    c.drawCircle(_q(r, 0.5, 0.62), w * (0.08 + 0.16 * fruto), Paint()..color = Color.lerp(const Color(0xFF9CCC65), const Color(0xFFE53935), fruto)!);
    for (var i = 0; i < 4; i++) {
      c.drawOval(Rect.fromCenter(center: _q(r, 0.44 + i * 0.04, 0.62), width: w * 0.025, height: w * 0.04), Paint()..color = const Color(0xFFFFF8E1));
    }
    return;
  }
  // Pétalos
  for (var i = 0; i < 2; i++) {
    final lado = i == 0 ? -1.0 : 1.0;
    final p = Path()
      ..moveTo(_q(r, 0.5, 0.66).dx, _q(r, 0.5, 0.66).dy)
      ..cubicTo(_q(r, 0.5 + lado * 0.5, 0.6).dx, _q(r, 0.5, 0.6).dy, _q(r, 0.5 + lado * 0.48, 0.18).dx, _q(r, 0.5, 0.18).dy, _q(r, 0.5 + lado * 0.2, 0.2).dx,
          _q(r, 0.5, 0.2).dy)
      ..close();
    c.drawPath(p, Paint()..color = const Color(0xFFF48FB1));
    c.drawPath(
        p,
        Paint()
          ..color = const Color(0xFFEC407A)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
  }
  // Pistilo: ovario, estilo y estigma
  c.drawOval(Rect.fromCenter(center: _q(r, 0.5, 0.62), width: w * 0.2, height: w * 0.18), Paint()..color = const Color(0xFF9CCC65));
  for (var i = 0; i < 3; i++) {
    c.drawCircle(_q(r, 0.46 + i * 0.04, 0.62), w * 0.018, Paint()..color = const Color(0xFFFFF59D));
  }
  c.drawLine(
      _q(r, 0.5, 0.57),
      _q(r, 0.5, 0.3),
      Paint()
        ..color = const Color(0xFF7CB342)
        ..strokeWidth = w * 0.035);
  c.drawOval(Rect.fromCenter(center: _q(r, 0.5, 0.28), width: w * 0.1, height: w * 0.05), Paint()..color = const Color(0xFF558B2F));
  // Estambres: filamento y antera
  for (final dx in [-0.18, 0.18]) {
    final base = _q(r, 0.5 + dx * 0.3, 0.6);
    final arriba = _q(r, 0.5 + dx, 0.34 + math.sin(t * 2 + dx) * 0.005);
    c.drawLine(
        base,
        arriba,
        Paint()
          ..color = const Color(0xFFFFF176)
          ..strokeWidth = w * 0.015);
    c.drawOval(Rect.fromCenter(center: arriba, width: w * 0.08, height: w * 0.05), Paint()..color = const Color(0xFFFFB300));
  }
  if (polen > 0) {
    for (var i = 0; i < 5; i++) {
      final k = (polen + i * 0.2) % 1;
      c.drawCircle(Offset.lerp(_q(r, 0.32, 0.34), _q(r, 0.5, 0.28), k)!, 3, Paint()..color = const Color(0xFFFFD54F));
    }
  }
  if (sel == null) return;
  c.drawCircle(centro, 0, Paint());
}

const ilFlor = Ilustracion(_florIl, {
  'petalo': Offset(0.2, 0.35),
  'sepalo': Offset(0.27, 0.62),
  'antera': Offset(0.68, 0.34),
  'filamento': Offset(0.6, 0.48),
  'estigma': Offset(0.5, 0.27),
  'estilo': Offset(0.5, 0.42),
  'ovario': Offset(0.5, 0.62),
  'ovulo': Offset(0.54, 0.63),
});

void _florIl(Canvas c, Rect r, double t, String? sel) => dibujarFlor(c, r, t, sel);

// ===========================================================================
// Panel interactivo de la flor (por pestaña)
// ===========================================================================

class PanelFlor extends StatefulWidget {
  const PanelFlor({super.key, required this.pestana});
  final int pestana;
  @override
  State<PanelFlor> createState() => _PanelFlorState();
}

class _PanelFlorState extends State<PanelFlor> {
  int _etapa = 0;
  static const _datos = [
    (
      'Partes de la flor',
      'Ver por dentro',
      [
        'La flor es el órgano de reproducción de muchas plantas. Toca el botón para verla por dentro.',
        'Los estambres (masculinos) tienen polen en sus anteras.',
        'El pistilo (femenino) tiene el estigma, el estilo y el ovario con óvulos.',
      ]
    ),
    (
      'Polinización',
      'Llamar a la abeja',
      [
        'Para formar semillas, el polen debe llegar al estigma. ¿Quién lo lleva?',
        'La abeja busca néctar y se le pega el polen en el cuerpo.',
        '¡Lleva el polen al estigma de otra flor! A eso se le llama polinización.',
      ]
    ),
    (
      'De flor a fruto',
      'Siguiente',
      [
        'El polen baja por el estilo hasta el ovario y fecunda a los óvulos.',
        'Los pétalos se caen y el ovario empieza a crecer.',
        'El ovario se vuelve fruto y los óvulos, semillas. ¡Nuevas plantas!',
      ]
    ),
    (
      'Frutos que comes',
      'Abrir fruto',
      [
        'Muchos alimentos que comes son frutos con semillas. Toca el botón.',
        'El jitomate, la calabaza y el chile son frutos.',
        'Sus semillas, si germinan, darán nuevas plantas.',
      ]
    ),
  ];

  @override
  void didUpdateWidget(PanelFlor old) {
    super.didUpdateWidget(old);
    if (old.pestana != widget.pestana) _etapa = 0;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pestana.clamp(0, 3);
    final (titulo, boton, textos) = _datos[p];
    final ultima = _etapa >= textos.length - 1;
    const color = Color(0xFFEC407A);
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(titulo, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Color(0xFFAD1457))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorPanelFlor(p, _etapa, t), size: Size.infinite)),
          ),
        ),
        SizedBox(height: 50, child: Text(textos[_etapa], style: const TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w600))),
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
              child: Text(ultima ? 'Otra vez' : boton, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _PintorPanelFlor extends CustomPainter {
  _PintorPanelFlor(this.pestana, this.etapa, this.t);
  final int pestana, etapa;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFCE4EC));
    final r = Rect.fromLTWH(s.width * 0.15, s.height * 0.05, s.width * 0.7, s.height * 0.9);
    switch (pestana) {
      case 0:
        if (etapa == 0) {
          dibujarEmoji(c, '🌺', s.center(Offset.zero), s.width * 0.5);
        } else {
          dibujarFlor(c, r, t, null);
          final brillo = Paint()..color = const Color(0x66FFEB3B);
          if (etapa == 1) {
            c.drawCircle(_q(r, 0.32, 0.34), 16, brillo);
            c.drawCircle(_q(r, 0.68, 0.34), 16, brillo);
          } else {
            c.drawOval(Rect.fromCenter(center: _q(r, 0.5, 0.45), width: 30, height: r.height * 0.45), brillo);
          }
        }
      case 1:
        dibujarFlor(c, Rect.fromLTWH(0, s.height * 0.3, s.width * 0.5, s.height * 0.7), t, null);
        dibujarFlor(c, Rect.fromLTWH(s.width * 0.5, s.height * 0.3, s.width * 0.5, s.height * 0.7), t, null, polen: etapa == 2 ? t : 0);
        final k = etapa == 0 ? 0.0 : (etapa == 1 ? 0.3 : 0.5 + 0.5 * ((t * 0.3) % 1));
        final abeja = Offset(s.width * (0.1 + 0.8 * k), s.height * (0.25 + 0.08 * math.sin(t * 6)));
        dibujarEmoji(c, '🐝', abeja, 26);
        if (etapa >= 1) {
          for (var i = 0; i < 4; i++) {
            c.drawCircle(abeja + Offset(-6 + i * 4.0, 10), 2.5, Paint()..color = const Color(0xFFFFB300));
          }
        }
      case 2:
        dibujarFlor(c, r, t, null, fruto: etapa == 0 ? 0 : (etapa == 1 ? 0.4 : 1));
        if (etapa == 0) {
          final k = (t * 0.4) % 1;
          c.drawCircle(Offset.lerp(_q(r, 0.5, 0.28), _q(r, 0.5, 0.6), k)!, 4, Paint()..color = const Color(0xFFFFB300));
        }
      default:
        final frutos = ['🍅', '🎃', '🌶️'];
        for (var i = 0; i < 3; i++) {
          final p = Offset(s.width * (0.2 + i * 0.3), s.height * 0.4);
          dibujarEmoji(c, frutos[i], p, etapa >= 1 ? 40 : 34);
          if (etapa >= 2) {
            for (var k = 0; k < 4; k++) {
              c.drawOval(Rect.fromCenter(center: p + Offset(-12 + k * 8.0, 40), width: 6, height: 9), Paint()..color = const Color(0xFFFFF59D));
            }
          }
        }
    }
  }

  @override
  bool shouldRepaint(_PintorPanelFlor old) => true;
}

// ===========================================================================
// Simulación: polinización, dispersión y germinación
// ===========================================================================

class SimCicloSemilla extends StatefulWidget {
  const SimCicloSemilla({super.key, required this.actividad, this.color = const Color(0xFF43A047)});
  final String actividad;
  final Color color;
  @override
  State<SimCicloSemilla> createState() => SimCicloSemillaState();
}

/// (etapa, agentes: (nombre, emoji, explicación))
const etapasCiclo = [
  (
    'Polinización',
    [
      ('Abeja', '🐝', 'Las abejas visitan flores de colores y olor dulce; el polen viaja pegado a su cuerpo.'),
      ('Colibrí', '🐦', 'Los colibríes buscan néctar en flores con forma de tubo y llevan el polen en el pico.'),
      ('Viento', '🌬️', 'El maíz y el pasto tienen flores sin color: el viento lleva su polen ligero.'),
    ]
  ),
  (
    'Dispersión',
    [
      ('Viento', '🌬️', 'Las semillas del diente de león tienen “paracaídas” y vuelan lejos.'),
      ('Animales', '🐿️', 'Aves y ardillas comen frutos o entierran semillas en otros lugares.'),
      ('Agua', '🌊', 'El coco flota y viaja por el mar hasta otra playa.'),
    ]
  ),
];

class SimCicloSemillaState extends State<SimCicloSemilla> {
  int etapa = 0; // 0 polinización, 1 dispersión, 2 germinación
  final probados = <String>{};
  int? _agente;
  double agua = 0.2, temperatura = 0.2;
  bool germino = false;

  bool get condicionesBuenas => agua > 0.4 && agua < 0.85 && temperatura > 0.35 && temperatura < 0.8;

  void probar(int i) {
    HapticFeedback.lightImpact();
    setState(() {
      _agente = i;
      probados.add('$etapa-$i');
    });
  }

  bool get etapaLista => etapa < 2 ? [for (var i = 0; i < 3; i++) probados.contains('$etapa-$i')].every((x) => x) : germino;

  void siguiente() => setState(() {
        etapa++;
        _agente = null;
      });

  void ajustar({double? a, double? temp}) => setState(() {
        if (a != null) agua = a;
        if (temp != null) temperatura = temp;
        if (condicionesBuenas) germino = true;
      });

  @override
  Widget build(BuildContext context) {
    final String texto;
    if (etapa < 2) {
      final (nombre, agentes) = etapasCiclo[etapa];
      texto = _agente == null
          ? (etapa == 0
              ? 'Polinización: el polen tiene que viajar de una flor a otra. Prueba los tres ayudantes.'
              : 'Dispersión: el fruto lleva las semillas lejos de la planta madre. ¿Cómo viajan? Prueba los tres.')
          : '$nombre con ${agentes[_agente!].$1.toLowerCase()}: ${agentes[_agente!].$3}';
    } else {
      texto = germino
          ? '¡La semilla germinó! Necesitó agua y una temperatura adecuada. Los factores físicos (agua, temperatura) y biológicos (abejas, aves) ayudan a que nazcan nuevas plantas.'
          : 'Germinación: mueve el agua y la temperatura hasta que la semilla despierte. Ni muy seca ni encharcada; ni muy fría ni muy caliente.';
    }
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', ['1. Polinización', '2. Dispersión', '3. Germinación'][etapa], widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 140, anchoGlobo: 228, altoGlobo: 200, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 360,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCiclo(etapa, _agente, t, agua, temperatura, germino), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 650,
          top: 60,
          width: 204,
          height: 360,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
            child: etapa < 2
                ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(etapa == 0 ? '¿Quién lleva el polen?' : '¿Cómo viaja la semilla?', style: const TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    for (var i = 0; i < 3; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Parpadeo(
                          activo: !probados.contains('$etapa-$i'),
                          periodo: const Duration(milliseconds: 1300),
                          child: Rebote(
                            onTap: () => probar(i),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _agente == i ? aclarar(widget.color, 0.75) : const Color(0xFFF1F8E9),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: widget.color, width: 2),
                              ),
                              child: Row(children: [
                                Emoji(etapasCiclo[etapa].$2[i].$2, tam: 26),
                                const SizedBox(width: 6),
                                Expanded(child: Text(etapasCiclo[etapa].$2[i].$1, style: const TextStyle(fontWeight: FontWeight.w800))),
                                if (probados.contains('$etapa-$i')) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 18),
                              ]),
                            ),
                          ),
                        ),
                      ),
                  ])
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Text('Factores físicos', style: TextStyle(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    Text('💧 Agua: ${agua < 0.4 ? 'poca' : (agua < 0.85 ? 'suficiente' : 'demasiada')}', style: const TextStyle(fontWeight: FontWeight.w700)),
                    Slider(value: agua, onChanged: (v) => ajustar(a: v), activeColor: const Color(0xFF29B6F6)),
                    Text('🌡️ Temperatura: ${temperatura < 0.35 ? 'fría' : (temperatura < 0.8 ? 'templada' : 'muy caliente')}',
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Slider(value: temperatura, onChanged: (v) => ajustar(temp: v), activeColor: const Color(0xFFFF7043)),
                    const Spacer(),
                    if (germino)
                      const Text('✅ ¡Germinó!',
                          textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: ColoresJuego.correcto)),
                  ]),
          ),
        ),
        if (!etapaLista)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(
                  accion: AccionControl.tocar, extra: etapa < 2 ? 'cada ayudante.' : 'y mueve los controles.', color: widget.color, tam: 12.5)),
        if (etapaLista && etapa < 2)
          Positioned(left: 660, top: 424, child: BotonSiguiente(texto: etapa == 0 ? 'A la dispersión' : 'A la germinación', onTap: siguiente)),
        if (etapaLista && etapa == 2)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Del polen a la nueva planta!',
                mensaje: 'Polinización, dispersión y germinación dependen de animales, viento, agua y temperatura: plantas y entorno trabajan juntos.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorCiclo extends CustomPainter {
  _PintorCiclo(this.etapa, this.agente, this.t, this.agua, this.temp, this.germino);
  final int etapa;
  final int? agente;
  final double t, agua, temp;
  final bool germino;

  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE1F5FE));
    c.drawRect(Rect.fromLTWH(0, h * 0.78, w, h * 0.22), Paint()..color = const Color(0xFF8D6E63));
    c.drawRect(Rect.fromLTWH(0, h * 0.78, w, 8), Paint()..color = const Color(0xFF7CB342));
    if (etapa == 0) {
      final a = Rect.fromLTWH(w * 0.02, h * 0.38, w * 0.3, h * 0.42);
      final b = Rect.fromLTWH(w * 0.66, h * 0.38, w * 0.3, h * 0.42);
      if (agente == 2) {
        for (final x in [0.15, 0.82]) {
          c.drawLine(
              Offset(w * x, h * 0.78),
              Offset(w * x, h * 0.3),
              Paint()
                ..color = const Color(0xFF9CCC65)
                ..strokeWidth = 6);
          dibujarEmoji(c, '🌾', Offset(w * x, h * 0.28), 40);
        }
      } else {
        dibujarFlor(c, a, t, null);
        dibujarFlor(c, b, t, null);
      }
      if (agente != null) {
        final k = (t * 0.25) % 1;
        final p = Offset(w * (0.15 + 0.67 * k), h * (0.32 - math.sin(k * math.pi) * 0.18));
        if (agente == 2) {
          for (var i = 0; i < 10; i++) {
            final kk = (t * 0.35 + i / 10) % 1;
            c.drawCircle(Offset(w * (0.15 + 0.67 * kk), h * (0.3 + math.sin(kk * 9 + i) * 0.05)), 3, Paint()..color = const Color(0xFFFFD54F));
          }
          dibujarEmoji(c, '🌬️', Offset(w * 0.08, h * 0.15), 34);
        } else {
          dibujarEmoji(c, agente == 0 ? '🐝' : '🐦', p, 32);
          c.drawCircle(p + const Offset(0, 14), 4, Paint()..color = const Color(0xFFFFB300));
        }
      }
    } else if (etapa == 1) {
      // Planta madre
      dibujarEmoji(c, agente == 2 ? '🌴' : '🌳', Offset(w * 0.18, h * 0.55), 110);
      if (agente == 0) {
        for (var i = 0; i < 6; i++) {
          final k = (t * 0.2 + i / 6) % 1;
          final p = Offset(w * (0.2 + 0.75 * k), h * (0.4 + math.sin(k * 6 + i) * 0.12));
          c.drawLine(p, p + const Offset(0, 12), Paint()..color = Colors.brown);
          for (var j = 0; j < 6; j++) {
            final ang = -math.pi / 2 + (j - 2.5) * 0.4;
            c.drawLine(p, p + Offset(math.cos(ang), math.sin(ang)) * 9, Paint()..color = Colors.white);
          }
        }
        dibujarEmoji(c, '🌬️', Offset(w * 0.08, h * 0.15), 34);
      } else if (agente == 1) {
        final k = (t * 0.2) % 1;
        final p = Offset(w * (0.25 + 0.6 * k), h * (0.35 - math.sin(k * math.pi) * 0.15));
        dibujarEmoji(c, '🐦', p, 32);
        dibujarEmoji(c, '🍒', p + const Offset(10, 14), 16);
        if (k > 0.85) dibujarEmoji(c, '🌱', Offset(w * 0.86, h * 0.74), 26);
      } else if (agente == 2) {
        c.drawRect(Rect.fromLTWH(0, h * 0.6, w, h * 0.18), Paint()..color = const Color(0xFF4FC3F7));
        final k = (t * 0.15) % 1;
        dibujarEmoji(c, '🥥', Offset(w * (0.25 + 0.65 * k), h * (0.65 + math.sin(t * 3) * 0.02)), 28);
      }
    } else {
      // Germinación: corte del suelo con la semilla
      final semilla = Offset(w * 0.5, h * 0.88);
      c.drawRect(Rect.fromLTWH(0, h * 0.78, w, h * 0.22), Paint()..color = Color.lerp(const Color(0xFFBCAAA4), const Color(0xFF4E342E), agua)!);
      c.drawRect(Rect.fromLTWH(0, 0, w, h * 0.78), Paint()..color = Color.lerp(const Color(0xFFB3E5FC), const Color(0xFFFFCC80), temp)!.withValues(alpha: 0.6));
      c.drawOval(Rect.fromCenter(center: semilla, width: 34, height: 22), Paint()..color = const Color(0xFF8D6E63));
      if (germino) {
        final crece = math.min(1.0, ((t * 0.4) % 3));
        c.drawLine(
            semilla,
            semilla + Offset(0, 20 * crece),
            Paint()
              ..color = const Color(0xFFFFF8E1)
              ..strokeWidth = 3);
        final tallo = semilla - Offset(0, h * 0.35 * crece);
        c.drawLine(
            semilla,
            tallo,
            Paint()
              ..color = const Color(0xFF66BB6A)
              ..strokeWidth = 5);
        for (final lado in [-1.0, 1.0]) {
          c.drawOval(
              Rect.fromCenter(center: tallo + Offset(lado * 14, 0), width: 26 * crece + 2, height: 12 * crece + 2), Paint()..color = const Color(0xFF43A047));
        }
      }
      if (agua > 0.85) {
        for (var i = 0; i < 6; i++) {
          c.drawCircle(Offset(w * (0.1 + i * 0.16), h * 0.8), 6, Paint()..color = const Color(0xFF29B6F6));
        }
      }
      for (var i = 0; i < (agua * 8).round(); i++) {
        final k = (t * 0.6 + i / 8) % 1;
        c.drawCircle(Offset(w * (0.1 + i * 0.1), h * k * 0.75), 3, Paint()..color = const Color(0xFF4FC3F7));
      }
    }
  }

  @override
  bool shouldRepaint(_PintorCiclo old) => true;
}

// ===========================================================================
// Laboratorio: ¿qué necesita una semilla para germinar?
// ===========================================================================

class FrascoGerminacion {
  const FrascoGerminacion(this.nombre, this.condicion, this.germina, this.nota);
  final String nombre, condicion, nota;

  /// 0 no germina · 1 germina sana · 2 germina pero pálida (sin luz)
  final int germina;
}

const frascosGerminacion = [
  FrascoGerminacion('A', 'Con agua, a temperatura ambiente y con luz', 1, 'Germinó y creció verde.'),
  FrascoGerminacion('B', 'Sin agua', 0, 'La semilla siguió dormida: sin agua no germina.'),
  FrascoGerminacion('C', 'Con agua, dentro del refrigerador', 0, 'Con mucho frío no germinó.'),
  FrascoGerminacion('D', 'Con agua, en la oscuridad', 2, 'Germinó, pero el tallo salió pálido y largo buscando luz.'),
];

class LabGerminacion extends StatefulWidget {
  const LabGerminacion({super.key, required this.actividad, this.color = const Color(0xFF43A047)});
  final String actividad;
  final Color color;
  @override
  State<LabGerminacion> createState() => LabGerminacionState();
}

class LabGerminacionState extends State<LabGerminacion> {
  int? hipotesis;
  double dia = 0;
  int? respuesta;
  int intentos = 0;

  static const _pregunta = '¿Qué necesita una semilla para germinar?';
  static const _opciones = ['Agua y temperatura adecuada', 'Solo luz', 'Nada, germina sola'];

  bool get observado => dia >= 7;

  @override
  Widget build(BuildContext context) {
    final texto = hipotesis == null
        ? 'Pondremos semillas de frijol en 4 frascos con algodón, cada uno en condiciones distintas. ¿Cuál crees que germinará mejor?'
        : (!observado
            ? 'Mueve los días para observar los frascos. Fíjate qué pasa en cada uno.'
            : (respuesta == 0
                ? '¡Exacto! La semilla necesita agua y una temperatura adecuada. La luz la necesita después, para crecer verde.'
                : 'Compara los frascos y contesta: ¿qué necesita una semilla para germinar?'));
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Germinación de frijol', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 140, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 250,
          child: Row(children: [
            for (var i = 0; i < 4; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Rebote(
                    onTap: hipotesis == null ? () => setState(() => hipotesis = i) : null,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: hipotesis == i ? const Color(0xFFFFB300) : widget.color, width: hipotesis == i ? 4 : 2),
                      ),
                      child: Column(children: [
                        Expanded(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorFrasco(frascosGerminacion[i], dia, t), size: Size.infinite))),
                        Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text('${frascosGerminacion[i].nombre}. ${frascosGerminacion[i].condicion}',
                              textAlign: TextAlign.center, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                        ),
                      ]),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        Positioned(
          left: 240,
          top: 318,
          width: 614,
          height: 100,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: hipotesis == null
                ? const Center(child: IndicacionControl(accion: AccionControl.tocar, extra: 'el frasco que crees que germinará mejor (tu hipótesis).'))
                : !observado
                    ? Column(children: [
                        Text('Día ${dia.round()} de 7', style: const TextStyle(fontWeight: FontWeight.w900)),
                        Slider(value: dia, max: 7, divisions: 7, onChanged: (v) => setState(() => dia = v), activeColor: widget.color),
                      ])
                    : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text(_pregunta, style: TextStyle(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Wrap(spacing: 6, children: [
                          for (var k = 0; k < 3; k++)
                            ChoiceChip(
                              label: Text(_opciones[k]),
                              selected: respuesta == k,
                              selectedColor: k == 0 ? const Color(0xFFC8E6C9) : const Color(0xFFFFCDD2),
                              onSelected: respuesta == 0
                                  ? null
                                  : (_) => setState(() {
                                        respuesta = k;
                                        intentos++;
                                      }),
                            ),
                        ]),
                      ]),
          ),
        ),
        if (respuesta == 0)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: intentos == 1 ? 3 : 2,
                titulo: '¡Experimento completado!',
                mensaje: hipotesis == 0
                    ? 'Tu hipótesis se comprobó: con agua, temperatura adecuada y luz la semilla germina y crece sana.'
                    : 'Ahora sabes que la semilla germina con agua y temperatura adecuada; con luz crece verde y sana.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorFrasco extends CustomPainter {
  _PintorFrasco(this.f, this.dia, this.t);
  final FrascoGerminacion f;
  final double dia, t;
  @override
  void paint(Canvas c, Size s) {
    final oscuro = f.nombre == 'D';
    final frio = f.nombre == 'C';
    c.drawRect(Offset.zero & s, Paint()..color = oscuro ? const Color(0xFF37474F) : (frio ? const Color(0xFFE1F5FE) : const Color(0xFFFFFDE7)));
    final frasco = Rect.fromLTWH(s.width * 0.2, s.height * 0.15, s.width * 0.6, s.height * 0.8);
    c.drawRRect(RRect.fromRectAndRadius(frasco, const Radius.circular(10)), Paint()..color = const Color(0x55B3E5FC));
    c.drawRRect(
        RRect.fromRectAndRadius(frasco, const Radius.circular(10)),
        Paint()
          ..color = const Color(0xFF90A4AE)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    // Algodón
    final algodon = Rect.fromLTWH(frasco.left + 4, frasco.bottom - frasco.height * 0.3, frasco.width - 8, frasco.height * 0.28);
    c.drawRRect(RRect.fromRectAndRadius(algodon, const Radius.circular(8)), Paint()..color = f.nombre == 'B' ? Colors.white : const Color(0xFFE3F2FD));
    if (frio) {
      for (var i = 0; i < 5; i++) {
        textoEn(c, '❄', Offset(frasco.left + 8 + i * 14.0, frasco.top + 10 + (i % 2) * 10), tam: 12, color: const Color(0xFF64B5F6));
      }
    }
    final semilla = Offset(frasco.center.dx, algodon.top + 6);
    final avance = f.germina == 0 ? 0.0 : ((dia - 2) / 5).clamp(0.0, 1.0);
    final hinchar = f.germina == 0 && f.nombre == 'B' ? 0.0 : (dia / 2).clamp(0.0, 1.0);
    c.drawOval(Rect.fromCenter(center: semilla, width: 18 + 6 * hinchar, height: 12 + 4 * hinchar), Paint()..color = const Color(0xFF6D4C41));
    if (avance > 0) {
      final altura = frasco.height * 0.55 * avance * (f.germina == 2 ? 1.15 : 1);
      final punta = semilla - Offset(0, altura);
      final color = f.germina == 2 ? const Color(0xFFF0F4C3) : const Color(0xFF43A047);
      c.drawLine(
          semilla,
          punta,
          Paint()
            ..color = color
            ..strokeWidth = 4);
      c.drawLine(
          semilla,
          semilla + Offset(0, 14 * avance),
          Paint()
            ..color = const Color(0xFFFFF8E1)
            ..strokeWidth = 2);
      if (avance > 0.5) {
        for (final lado in [-1.0, 1.0]) {
          c.drawOval(Rect.fromCenter(center: punta + Offset(lado * 10, 2), width: 18, height: 9), Paint()..color = color);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_PintorFrasco old) => true;
}
