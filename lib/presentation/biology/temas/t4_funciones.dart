import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 4 · Misión 3: las funciones vitales (nutrición, relación y
/// reproducción) en plantas, animales, hongos y el ser humano.

const funcionesVitales = [
  ('Nutrición', Icons.restaurant_rounded, Color(0xFFFFA726)),
  ('Relación', Icons.sensors_rounded, Color(0xFF42A5F5)),
  ('Reproducción', Icons.child_friendly_rounded, Color(0xFFEC407A)),
];

/// (ser, emoji, [texto de nutrición, relación, reproducción])
const seresFunciones = [
  (
    'Planta',
    '🌻',
    [
      'Fabrica su alimento con luz, agua y aire (fotosíntesis).',
      'Gira sus hojas y su flor hacia el Sol.',
      'Forma flores, frutos y semillas.',
    ]
  ),
  (
    'Conejo',
    '🐇',
    [
      'Come pasto y hojas: es herbívoro.',
      'Mueve sus orejas al oír un ruido y huye del peligro.',
      'Es vivíparo: sus crías nacen del vientre y toman leche.',
    ]
  ),
  (
    'Hongo',
    '🍄',
    [
      'Se alimenta de hojas y restos que se descomponen.',
      'Crece hacia donde hay humedad.',
      'Suelta esporas que vuelan y forman nuevos hongos.',
    ]
  ),
  (
    'Ser humano',
    '🧒',
    [
      'Come alimentos variados y respira oxígeno para obtener energía.',
      'Usa sus sentidos: si algo quema, retira la mano.',
      'Es vivíparo: el bebé crece en el vientre de su mamá.',
    ]
  ),
];

class SimFuncionesVitales extends StatefulWidget {
  const SimFuncionesVitales({super.key, required this.actividad, this.color = const Color(0xFF00ACC1)});
  final String actividad;
  final Color color;
  @override
  State<SimFuncionesVitales> createState() => SimFuncionesVitalesState();
}

class SimFuncionesVitalesState extends State<SimFuncionesVitales> {
  int ser = 0, funcion = 0;
  final vistos = <String>{'0-0'};

  bool get listo => vistos.length == seresFunciones.length * 3;

  void ver(int s, int f) => setState(() {
        ser = s;
        funcion = f;
        vistos.add('$s-$f');
      });

  @override
  Widget build(BuildContext context) {
    final (nombre, emoji, textos) = seresFunciones[ser];
    final (fNombre, fIcono, fColor) = funcionesVitales[funcion];
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Funciones vitales en acción', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(texto: '$nombre · $fNombre: ${textos[funcion]}', tamZati: 130, anchoGlobo: 228, altoGlobo: 170, tamLetra: 14, globoArriba: true),
        ),
        // Seres vivos
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          child: Row(children: [
            for (var s = 0; s < seresFunciones.length; s++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Rebote(
                    onTap: () => ver(s, funcion),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: s == ser ? aclarar(widget.color, 0.7) : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: widget.color, width: 2),
                      ),
                      child: Column(children: [
                        Emoji(seresFunciones[s].$2, tam: 28),
                        Text(seresFunciones[s].$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
                        Text('${[for (var f = 0; f < 3; f++) vistos.contains('$s-$f')].where((x) => x).length}/3', style: const TextStyle(fontSize: 11)),
                      ]),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        Positioned(
          left: 240,
          top: 150,
          width: 614,
          height: 210,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorFuncion(ser, funcion, t, emoji, fColor), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 366,
          width: 614,
          child: Row(children: [
            for (var f = 0; f < 3; f++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Parpadeo(
                    activo: !vistos.contains('$ser-$f'),
                    periodo: const Duration(milliseconds: 1300),
                    child: Rebote(
                      onTap: () => ver(ser, f),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                            color: f == funcion ? funcionesVitales[f].$3 : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: funcionesVitales[f].$3, width: 2)),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(funcionesVitales[f].$2, color: f == funcion ? Colors.white : funcionesVitales[f].$3),
                          const SizedBox(width: 4),
                          Text(funcionesVitales[f].$1, style: TextStyle(fontWeight: FontWeight.w900, color: f == funcion ? Colors.white : ColoresJuego.texto)),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        if (!listo)
          Positioned(
              left: 8,
              top: 432,
              child:
                  IndicacionControl(accion: AccionControl.tocar, extra: 'cada ser vivo y cada función (${vistos.length}/12).', color: widget.color, tam: 12)),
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
                titulo: '¡Todos realizan funciones vitales!',
                mensaje: 'Plantas, animales, hongos y personas se nutren, se relacionan y se reproducen: por eso son seres vivos.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorFuncion extends CustomPainter {
  _PintorFuncion(this.ser, this.funcion, this.t, this.emoji, this.color);
  final int ser, funcion;
  final double t;
  final String emoji;
  final Color color;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = aclarar(color, 0.85));
    c.drawRect(Rect.fromLTWH(0, s.height * 0.8, s.width, s.height * 0.2), Paint()..color = const Color(0xFFA5D6A7));
    final centro = Offset(s.width * 0.5, s.height * 0.5);
    switch (funcion) {
      case 0: // Nutrición
        final cosa = switch (ser) { 0 => '☀️', 1 => '🥬', 2 => '🍂', _ => '🍎' };
        final k = (t * 0.4) % 1;
        dibujarEmoji(c, cosa, Offset.lerp(Offset(s.width * 0.15, s.height * 0.3), centro, k)!, 36);
        if (ser == 0) {
          for (var i = 0; i < 4; i++) {
            final kk = (t * 0.5 + i / 4) % 1;
            c.drawCircle(Offset(centro.dx + 30 + kk * 80, centro.dy - kk * 60), 5, Paint()..color = const Color(0xFF4FC3F7).withValues(alpha: 1 - kk));
          }
          textoEn(c, 'O₂', Offset(centro.dx + 110, centro.dy - 70), tam: 12, color: const Color(0xFF0277BD));
        }
        dibujarEmoji(c, emoji, centro, 90 * (1 + 0.04 * math.sin(t * 3)));
      case 1: // Relación
        final estimulo = switch (ser) { 0 => '☀️', 1 => '🦊', 2 => '💧', _ => '🔥' };
        dibujarEmoji(c, estimulo, Offset(s.width * 0.82, s.height * 0.4), 44);
        final reaccion = ser == 1 || ser == 3 ? -math.min(1, (t % 3)) * 60 : 0.0;
        c.save();
        c.translate(centro.dx + reaccion, centro.dy);
        if (ser == 0 || ser == 2) c.rotate(0.25 * math.sin(t).abs());
        dibujarEmoji(c, emoji, Offset.zero, 90);
        c.restore();
        for (var i = 0; i < 3; i++) {
          final k = (t * 0.8 + i / 3) % 1;
          c.drawArc(
              Rect.fromCircle(center: Offset(s.width * 0.82, s.height * 0.4), radius: 30 + k * 80),
              math.pi * 0.8,
              math.pi * 0.4,
              false,
              Paint()
                ..color = color.withValues(alpha: 1 - k)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3);
        }
      default: // Reproducción
        final hijos = switch (ser) { 0 => '🌱', 1 => '🐇', 2 => '🍄', _ => '👶' };
        dibujarEmoji(c, emoji, centro - const Offset(80, 0), 90);
        final k = (t * 0.3) % 1;
        if (ser == 2) {
          for (var i = 0; i < 8; i++) {
            final kk = (k + i / 8) % 1;
            c.drawCircle(Offset(centro.dx - 60 + kk * 200, centro.dy - 40 + math.sin(kk * 8 + i) * 20), 3, Paint()..color = const Color(0xFF8D6E63));
          }
        }
        dibujarEmoji(c, hijos, centro + Offset(60 + 40 * k, 20), 30 + 30 * k);
        if (ser == 0) dibujarEmoji(c, '🌰', centro + const Offset(20, 40), 22);
    }
  }

  @override
  bool shouldRepaint(_PintorFuncion old) => true;
}

// ===========================================================================
// Laboratorio: relación con el entorno (plantas y personas)
// ===========================================================================

class LabRelacion extends StatefulWidget {
  const LabRelacion({super.key, required this.actividad, this.color = const Color(0xFF00ACC1)});
  final String actividad;
  final Color color;
  @override
  State<LabRelacion> createState() => LabRelacionState();
}

class LabRelacionState extends State<LabRelacion> {
  int experimento = 0; // 0 planta y luz · 1 pupila · 2 reflejos
  final hechos = <int>{};
  double lampara = 1, dias = 0, luz = 0.2;
  // Reflejos
  bool _esperando = false, _verde = false;
  DateTime? _inicio;
  final tiempos = <int>[];
  String? _avisoReflejo;

  void _marcar(int e) {
    if (hechos.add(e)) HapticFeedback.mediumImpact();
  }

  void moverDias(double v) => setState(() {
        dias = v;
        if (v >= 5) _marcar(0);
      });

  void moverLuz(double v) => setState(() {
        luz = v;
        if (v > 0.85) _marcar(1);
      });

  Future<void> empezarReflejo() async {
    setState(() {
      _esperando = true;
      _verde = false;
      _avisoReflejo = 'Espera a que se ponga verde…';
    });
    await Future.delayed(Duration(milliseconds: 900 + math.Random().nextInt(1500)));
    if (!mounted || !_esperando) return;
    setState(() {
      _verde = true;
      _inicio = DateTime.now();
      _avisoReflejo = '¡AHORA!';
    });
  }

  void tocarReflejo() {
    if (!_esperando) return;
    if (!_verde) {
      setState(() {
        _esperando = false;
        _avisoReflejo = '¡Muy pronto! Espera al verde.';
      });
      return;
    }
    final ms = DateTime.now().difference(_inicio!).inMilliseconds;
    setState(() {
      _esperando = false;
      _verde = false;
      tiempos.add(ms);
      _avisoReflejo = 'Reaccionaste en $ms milisegundos.';
      if (tiempos.length >= 3) _marcar(2);
    });
  }

  /// Para pruebas: registra una reacción sin esperar.
  void registrarReaccion(int ms) => setState(() {
        tiempos.add(ms);
        if (tiempos.length >= 3) _marcar(2);
      });

  @override
  Widget build(BuildContext context) {
    final textos = [
      'Experimento 1: pon la lámpara de un lado y deja pasar los días. ¿Hacia dónde crece la planta?',
      'Experimento 2: sube la luz y observa la pupila del ojo (el círculo negro). ¿Qué hace?',
      'Experimento 3: toca el botón cuando se ponga verde. Tus ojos ven, tu cerebro decide y tu mano responde.',
    ];
    final conclusion = [
      'La planta se dobló hacia la luz: las plantas también se relacionan con su entorno.',
      'Con mucha luz la pupila se hace pequeña para proteger el ojo: ¡responde sola!',
      'Tu cuerpo percibe un estímulo y responde. Eso es la función de relación.',
    ];
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Relación con el entorno', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
              texto: hechos.contains(experimento) ? conclusion[experimento] : textos[experimento],
              tamZati: 130,
              anchoGlobo: 228,
              altoGlobo: 170,
              tamLetra: 14,
              globoArriba: true),
        ),
        Positioned(
          left: 240,
          top: 58,
          width: 614,
          child: Row(children: [
            for (var e = 0; e < 3; e++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: ChoiceChip(
                    label: Text(['🌱 Planta y luz', '👁️ La pupila', '⚡ Reflejos'][e]),
                    avatar: hechos.contains(e) ? const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 18) : null,
                    selected: experimento == e,
                    onSelected: (_) => setState(() => experimento = e),
                  ),
                ),
              ),
          ]),
        ),
        Positioned(
          left: 240,
          top: 104,
          width: 614,
          height: 250,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: experimento == 2
                ? GestureDetector(
                    onTap: tocarReflejo,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      color: _verde ? const Color(0xFF43A047) : (_esperando ? const Color(0xFFE53935) : const Color(0xFF455A64)),
                      alignment: Alignment.center,
                      child: Text(_avisoReflejo ?? 'Toca “Empezar”',
                          textAlign: TextAlign.center, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white)),
                    ),
                  )
                : Reloj(builder: (_, t) => CustomPaint(painter: _PintorRelacion(experimento, lampara, dias, luz, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 360,
          width: 614,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: switch (experimento) {
              0 => Row(children: [
                  const Text('Lámpara:', style: TextStyle(fontWeight: FontWeight.w800)),
                  TextButton(onPressed: () => setState(() => lampara = -1), child: const Text('⬅ Izquierda')),
                  TextButton(onPressed: () => setState(() => lampara = 1), child: const Text('Derecha ➡')),
                  const Spacer(),
                  Text('Día ${dias.round()}', style: const TextStyle(fontWeight: FontWeight.w800)),
                  SizedBox(
                      width: 170,
                      child: Parpadeo(activo: dias < 5, child: Slider(value: dias, max: 7, divisions: 7, onChanged: moverDias, activeColor: widget.color))),
                ]),
              1 => Row(children: [
                  const Text('💡 Luz:', style: TextStyle(fontWeight: FontWeight.w800)),
                  Expanded(child: Parpadeo(activo: luz <= 0.85, child: Slider(value: luz, onChanged: moverLuz, activeColor: const Color(0xFFFFB300)))),
                ]),
              _ => Row(children: [
                  BotonJuego(texto: 'Empezar', icono: Icons.play_arrow_rounded, color: widget.color, onTap: empezarReflejo),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text('Intentos: ${tiempos.length}/3  ${tiempos.isEmpty ? '' : '· mejor: ${tiempos.reduce(math.min)} ms'}',
                          style: const TextStyle(fontWeight: FontWeight.w800))),
                ]),
            },
          ),
        ),
        if (hechos.length == 3)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Experimentos completados!',
                mensaje: 'Las plantas y las personas perciben su entorno y responden: es la función de relación.',
              ),
            ),
          ),
        if (hechos.length < 3)
          Positioned(
              left: 8,
              top: 432,
              child: Text('Experimentos: ${hechos.length}/3',
                  style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)]))),
      ],
    );
  }
}

class _PintorRelacion extends CustomPainter {
  _PintorRelacion(this.exp, this.lampara, this.dias, this.luz, this.t);
  final int exp;
  final double lampara, dias, luz, t;
  @override
  void paint(Canvas c, Size s) {
    if (exp == 0) {
      c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF37474F));
      final lx = lampara < 0 ? s.width * 0.12 : s.width * 0.88;
      c.drawCircle(Offset(lx, s.height * 0.3), 60, Paint()..color = const Color(0x55FFF59D));
      dibujarEmoji(c, '💡', Offset(lx, s.height * 0.3), 44);
      final base = Offset(s.width / 2, s.height * 0.85);
      c.drawRect(Rect.fromCenter(center: base + const Offset(0, 14), width: 70, height: 40), Paint()..color = const Color(0xFF8D6E63));
      final doblez = (dias / 7) * lampara;
      final punta = base + Offset(doblez * 90, -s.height * (0.3 + 0.3 * dias / 7));
      final tallo = Path()
        ..moveTo(base.dx, base.dy)
        ..quadraticBezierTo(base.dx, base.dy - s.height * 0.3, punta.dx, punta.dy);
      c.drawPath(
          tallo,
          Paint()
            ..color = const Color(0xFF66BB6A)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 6);
      for (final lado in [-1.0, 1.0]) {
        c.drawOval(Rect.fromCenter(center: punta + Offset(lado * 14 + doblez * 6, 4), width: 26, height: 12), Paint()..color = const Color(0xFF43A047));
      }
    } else {
      c.drawRect(Offset.zero & s, Paint()..color = Color.lerp(const Color(0xFF263238), const Color(0xFFFFFDE7), luz)!);
      final ojo = Offset(s.width / 2, s.height / 2);
      c.drawOval(Rect.fromCenter(center: ojo, width: 260, height: 150), Paint()..color = Colors.white);
      c.drawCircle(ojo, 60, Paint()..color = const Color(0xFF6D4C41));
      final pupila = 48 - 36 * luz;
      c.drawCircle(ojo, pupila, Paint()..color = Colors.black);
      c.drawCircle(ojo + const Offset(-18, -18), 8, Paint()..color = Colors.white70);
      textoEn(c, 'Pupila: ${pupila < 20 ? 'pequeña' : (pupila < 35 ? 'mediana' : 'grande')}', Offset(s.width / 2, s.height * 0.9),
          tam: 14, color: Colors.white, fondo: const Color(0xAA000000));
    }
  }

  @override
  bool shouldRepaint(_PintorRelacion old) => true;
}
