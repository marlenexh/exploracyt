import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../ciencia/control_dispositivo.dart';
import 'q2_aire.dart' show particulasAire;

/// Química · Tema 2 · Misiones 3 y 4: los gases tienen masa y se expanden con
/// el calor (sin que aumente la cantidad de materia), y el reto final del
/// globo de la feria.

Widget _botonTerminar(BuildContext context, String actividad, String titulo, String mensaje, {int estrellas = 3}) => Positioned(
      left: 680,
      top: 424,
      child: BotonSiguiente(
        texto: 'Terminar',
        onTap: () => terminarPaso(context, actividad: actividad, estrellas: estrellas, titulo: titulo, mensaje: mensaje),
      ),
    );

/// Pregunta en línea con opciones (hipótesis o conclusión).
class PreguntaLinea extends StatelessWidget {
  const PreguntaLinea({super.key, required this.titulo, required this.opciones, required this.onElegir, required this.color, this.elegida});
  final String titulo;
  final List<String> opciones;
  final ValueChanged<int> onElegir;
  final Color color;
  final int? elegida;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13.5)),
        const SizedBox(height: 4),
        for (var i = 0; i < opciones.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: BotonJuego(texto: opciones[i], color: elegida == i ? ColoresJuego.correcto : color, onTap: () => onElegir(i)),
          ),
      ]);
}

// ===========================================================================
// Simulación: la balanza de platillos
// ===========================================================================

/// (nombre vacío, emoji, masa vacío, nombre lleno, masa lleno)
const paresBalanza = [
  ('Globo desinflado', '🎈', 3.0, 'Globo inflado', 4.2),
  ('Balón desinflado', '⚽', 420.0, 'Balón inflado', 431.0),
  ('Vaso vacío', '🥛', 200.0, 'Vaso con agua', 450.0),
  ('Caja vacía', '📦', 150.0, 'Caja con piedras', 900.0),
];

class SimBalanza extends StatefulWidget {
  const SimBalanza({super.key, required this.actividad, this.color = const Color(0xFF00897B)});
  final String actividad;
  final Color color;
  @override
  State<SimBalanza> createState() => SimBalanzaState();
}

class SimBalanzaState extends State<SimBalanza> {
  int? par;
  final vistos = <int>{};
  bool get listo => vistos.length == paresBalanza.length;

  void pesar(int i) {
    HapticFeedback.mediumImpact();
    setState(() {
      par = i;
      vistos.add(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = par == null ? null : paresBalanza[par!];
    final texto = p == null
        ? 'La masa es la cantidad de materia que tiene algo, y se mide con una balanza. ¿El aire tendrá masa? Compara cada pareja.'
        : par == 0 || par == 1
            ? '¡${p.$4} pesa más que ${p.$1.toLowerCase()}! La diferencia es el aire que tiene dentro: ${(p.$5 - p.$3).toStringAsFixed(1)} g. ¡El aire tiene masa!'
            : '${p.$4} pesa más porque tiene más materia: ${(p.$5 - p.$3).round()} g de ${par == 2 ? 'agua (líquido)' : 'piedras (sólido)'}.';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'La balanza', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 260,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: p == null ? 0 : (p.$5 > p.$3 ? 1 : -1) * 0.16),
              duration: const Duration(milliseconds: 900),
              curve: Curves.elasticOut,
              builder: (_, ang, __) => CustomPaint(painter: _PintorBalanza(p, ang), size: Size.infinite),
            ),
          ),
        ),
        Positioned(
          left: 240,
          top: 328,
          width: 614,
          child: Row(children: [
            for (var i = 0; i < paresBalanza.length; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Parpadeo(
                    activo: !vistos.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () => pesar(i),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: par == i ? aclarar(widget.color, 0.7) : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: widget.color, width: 2),
                        ),
                        child: Column(children: [
                          Text(paresBalanza[i].$2, style: const TextStyle(fontSize: 22)),
                          Text('${paresBalanza[i].$1.split(' ').first} ${vistos.contains(i) ? '✅' : ''}',
                              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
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
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada pareja para pesarla (${vistos.length}/4).', color: widget.color, tam: 12.5)),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡Los gases tienen masa!',
              'Igual que los sólidos y los líquidos, los gases tienen masa: un globo o un balón inflado pesa más que desinflado.'),
      ],
    );
  }
}

class _PintorBalanza extends CustomPainter {
  _PintorBalanza(this.p, this.ang);
  final (String, String, double, String, double)? p;
  final double ang;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE0F2F1));
    final eje = Offset(w / 2, h * 0.3);
    final metal = Paint()..color = const Color(0xFF546E7A);
    c.drawRect(Rect.fromLTWH(w / 2 - 8, eje.dy, 16, h * 0.6), metal);
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(w / 2, h * 0.92), width: 160, height: 20), const Radius.circular(8)), metal);
    final brazo = 200.0;
    final izq = eje + Offset(-math.cos(ang) * brazo, -math.sin(ang) * brazo);
    final der = eje + Offset(math.cos(ang) * brazo, math.sin(ang) * brazo);
    c.drawLine(
        izq,
        der,
        Paint()
          ..color = const Color(0xFF455A64)
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round);
    c.drawCircle(eje, 10, Paint()..color = const Color(0xFFFFB300));
    final pp = p;
    for (final (punta, lleno) in [(izq, false), (der, true)]) {
      final plato = punta + const Offset(0, 80);
      c.drawLine(punta, plato + const Offset(-50, 0), Paint()..strokeWidth = 2);
      c.drawLine(punta, plato + const Offset(50, 0), Paint()..strokeWidth = 2);
      c.drawArc(Rect.fromCenter(center: plato, width: 110, height: 30), 0, math.pi, true, metal);
      if (pp != null) {
        final emoji = pp.$2;
        final masa = lleno ? pp.$5 : pp.$3;
        final tam = pp.$2 == '🎈' || pp.$2 == '⚽' ? (lleno ? 54.0 : 32.0) : 46.0;
        dibujarEmoji(c, emoji, plato + Offset(0, -tam / 2 + 2), tam);
        if (pp.$2 == '🥛' && lleno) {
          c.drawRect(Rect.fromCenter(center: plato + const Offset(0, -18), width: 24, height: 18), Paint()..color = const Color(0x8829B6F6));
        }
        if (pp.$2 == '📦' && lleno) dibujarEmoji(c, '🪨', plato + const Offset(0, -56), 22);
        textoEn(c, '${lleno ? pp.$4 : pp.$1}: ${masa < 10 ? masa.toStringAsFixed(1) : masa.round()} g', plato + const Offset(0, 34),
            tam: 12, color: Colors.white, fondo: lleno ? const Color(0xFF00897B) : const Color(0xFF78909C));
      }
    }
  }

  @override
  bool shouldRepaint(_PintorBalanza old) => old.ang != ang || old.p != p;
}

// ===========================================================================
// Laboratorio: inflar un balón sobre la báscula
// ===========================================================================

const masasBalon = [420.0, 422.8, 425.5, 428.3, 431.0];

class LabBalon extends StatefulWidget {
  const LabBalon({super.key, required this.actividad, this.color = const Color(0xFF00897B)});
  final String actividad;
  final Color color;
  @override
  State<LabBalon> createState() => LabBalonState();
}

class LabBalonState extends State<LabBalon> {
  int? hipotesis, conclusion;
  int bombeos = 0;

  static const opcionesHipotesis = ['Aumentará su masa', 'Disminuirá su masa', 'Seguirá igual'];
  static const opcionesConclusion = ['Porque el aire que entró tiene masa', 'Porque la báscula se descompuso', 'Porque el balón se hizo de otro material'];

  bool get medido => bombeos == masasBalon.length - 1;
  bool get listo => medido && conclusion == 0;

  void bombear() {
    if (medido) return;
    HapticFeedback.mediumImpact();
    setState(() => bombeos++);
  }

  @override
  Widget build(BuildContext context) {
    final texto = hipotesis == null
        ? 'Pondremos un balón desinflado en una báscula y le meteremos aire con una bomba. Primero tu hipótesis: ¿qué pasará con su masa?'
        : !medido
            ? 'Bombea aire al balón y observa la báscula. Cada vez se anota la masa en la tabla.'
            : conclusion == null
                ? 'La masa pasó de 420 g a 431 g. ¿Por qué crees que aumentó?'
                : conclusion == 0
                    ? '¡Exacto! ${hipotesis == 0 ? 'Tu hipótesis era correcta.' : 'Tu hipótesis no se cumplió, ¡y así se aprende!'} El aire es materia y tiene masa.'
                    : 'Piensa otra vez: lo único que entró al balón fue aire.';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', '¿El aire tiene masa?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 340,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CustomPaint(painter: _PintorBascula(bombeos), size: Size.infinite),
          ),
        ),
        Positioned(
          left: 588,
          top: 60,
          width: 266,
          height: 360,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: SingleChildScrollView(
              child: hipotesis == null
                  ? PreguntaLinea(
                      titulo: '🧪 Hipótesis: si le meto aire al balón…',
                      opciones: opcionesHipotesis,
                      color: widget.color,
                      onElegir: (i) => setState(() => hipotesis = i))
                  : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      const Text('📋 Tabla de resultados', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13.5)),
                      Table(
                        border: TableBorder.all(color: Colors.black26),
                        children: [
                          const TableRow(children: [_Celda('Bombeos', negrita: true), _Celda('Masa', negrita: true)]),
                          for (var i = 0; i <= bombeos; i++) TableRow(children: [_Celda('${i * 5}'), _Celda('${masasBalon[i].toStringAsFixed(1)} g')]),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (!medido)
                        Parpadeo(activo: true, child: BotonJuego(texto: 'Bombear 5 veces', icono: Icons.air_rounded, color: widget.color, onTap: bombear))
                      else
                        PreguntaLinea(
                          titulo: '¿Por qué aumentó la masa?',
                          opciones: opcionesConclusion,
                          color: widget.color,
                          elegida: conclusion == 0 ? 0 : null,
                          onElegir: (i) => setState(() => conclusion = i),
                        ),
                    ]),
            ),
          ),
        ),
        if (hipotesis != null && !medido)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: '“Bombear 5 veces” ($bombeos/4).', color: widget.color, tam: 12.5)),
        if (listo)
          _botonTerminar(
              context, widget.actividad, '¡Mediste la masa del aire!', 'Al meter aire al balón su masa aumentó: los gases, como el aire, tienen masa.',
              estrellas: hipotesis == 0 ? 3 : 2),
      ],
    );
  }
}

class _Celda extends StatelessWidget {
  const _Celda(this.t, {this.negrita = false});
  final String t;
  final bool negrita;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(4),
        child: Text(t, textAlign: TextAlign.center, style: TextStyle(fontSize: 12.5, fontWeight: negrita ? FontWeight.w900 : FontWeight.w600)),
      );
}

class _PintorBascula extends CustomPainter {
  _PintorBascula(this.bombeos);
  final int bombeos;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE0F2F1));
    final base = Rect.fromCenter(center: Offset(w * 0.45, h * 0.82), width: 200, height: 50);
    c.drawRRect(RRect.fromRectAndRadius(base, const Radius.circular(10)), Paint()..color = const Color(0xFF455A64));
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.center + const Offset(0, 6), width: 110, height: 26), const Radius.circular(4)),
        Paint()..color = const Color(0xFF1B5E20));
    textoEn(c, '${masasBalon[bombeos].toStringAsFixed(1)} g', base.center + const Offset(0, 6), tam: 16, color: const Color(0xFF76FF03));
    final tam = 70.0 + bombeos * 12;
    dibujarEmoji(c, '⚽', Offset(base.center.dx, base.top - tam / 2 + 4), tam);
    // Bomba
    final bomba = Rect.fromCenter(center: Offset(w * 0.88, h * 0.6), width: 22, height: 90);
    c.drawRRect(RRect.fromRectAndRadius(bomba, const Radius.circular(6)), Paint()..color = const Color(0xFF1E88E5));
    final sube = bombeos.isOdd ? 0.0 : 16.0;
    c.drawRect(Rect.fromLTWH(bomba.center.dx - 3, bomba.top - 22 - sube, 6, 24 + sube), Paint()..color = const Color(0xFF455A64));
    c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(bomba.center.dx, bomba.top - 24 - sube), width: 46, height: 10), const Radius.circular(5)),
        Paint()..color = const Color(0xFF263238));
    c.drawRect(Rect.fromCenter(center: Offset(bomba.center.dx, bomba.bottom + 3), width: 44, height: 6), Paint()..color = const Color(0xFF263238));
    c.drawLine(
        Offset(bomba.left, bomba.bottom - 10),
        Offset(base.center.dx + tam * 0.35, base.top - tam * 0.4),
        Paint()
          ..color = const Color(0xFF263238)
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke);
    textoEn(c, 'Báscula', Offset(base.center.dx, base.bottom + 14), tam: 12, color: Colors.white, fondo: const Color(0xAA37474F));
  }

  @override
  bool shouldRepaint(_PintorBascula old) => old.bombeos != bombeos;
}

// ===========================================================================
// Simulación: la botella con globo (expansión del gas)
// ===========================================================================

const particulasBotella = 24;

class SimExpansion extends StatefulWidget {
  const SimExpansion({super.key, required this.actividad, this.color = const Color(0xFFEF6C00)});
  final String actividad;
  final Color color;
  @override
  State<SimExpansion> createState() => SimExpansionState();
}

class SimExpansionState extends State<SimExpansion> {
  /// 0 = agua con hielo (5 °C) · 1 = agua muy caliente (80 °C).
  double temp = 0.3;
  bool caliente = false, frio = false;

  int get grados => (5 + temp * 75).round();
  bool get listo => caliente && frio;

  void cambiar(double v) => setState(() {
        temp = v;
        if (v > 0.85) caliente = true;
        if (v < 0.12 && caliente) frio = true;
      });

  @override
  Widget build(BuildContext context) {
    final texto = !caliente
        ? 'Una botella con un globo en la boca está en un recipiente con agua. Sube la temperatura del agua. ¿Qué le pasa al globo?'
        : !frio
            ? '¡El globo se infló! Las partículas del aire se mueven más rápido y se separan: el gas se EXPANDE. Fíjate: siguen siendo $particulasBotella partículas. Ahora enfríalo.'
            : 'Al enfriar, el aire se contrae y el globo se desinfla. ¡La cantidad de aire nunca cambió! Solo cambió el espacio que ocupa.';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'La botella y el globo', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 330,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorBotella(temp, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 330,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('🌡️ Agua: $grados °C', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
              Parpadeo(
                  activo: !listo,
                  child: Slider(value: temp, onChanged: cambiar, activeColor: Color.lerp(const Color(0xFF29B6F6), const Color(0xFFE53935), temp))),
              const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text('🧊 frío', style: TextStyle(fontSize: 11)), Text('🔥 caliente', style: TextStyle(fontSize: 11))]),
              const Divider(),
              _dato('🎈 Tamaño del globo', '${(4 + temp * 14).round()} cm'),
              _dato('🔵 Partículas de aire', '$particulasBotella'),
              _dato('⚖️ Masa (botella + aire)', '352.0 g'),
              const SizedBox(height: 6),
              const Text('Las partículas y la masa NO cambian: el aire solo ocupa más o menos espacio.',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFFBF360C))),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(
                  accion: AccionControl.arrastrar,
                  extra: caliente ? 'la temperatura hasta el frío.' : 'la temperatura hasta lo más caliente.',
                  color: widget.color,
                  tam: 12.5)),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡El gas se expande!',
              'Con el calor el aire se expande y con el frío se contrae. No entra ni sale aire: la cantidad de materia es la misma.'),
      ],
    );
  }

  Widget _dato(String a, String b) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(children: [
          Expanded(child: Text(a, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
          Text(b, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
        ]),
      );
}

class _PintorBotella extends CustomPainter {
  _PintorBotella(this.temp, this.t);
  final double temp, t;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF3E0));
    // Recipiente con agua
    final rec = Rect.fromLTWH(w * 0.15, h * 0.55, w * 0.7, h * 0.4);
    c.drawRect(rec, Paint()..color = Color.lerp(const Color(0xFFB3E5FC), const Color(0xFFFFAB91), temp)!);
    if (temp < 0.25) {
      for (final x in [0.25, 0.7, 0.8]) {
        dibujarEmoji(c, '🧊', Offset(w * x, h * 0.62), 24);
      }
    }
    if (temp > 0.7) {
      for (var i = 0; i < 4; i++) {
        final f = (t * 0.5 + i / 4) % 1;
        c.drawLine(
            Offset(w * (0.22 + i * 0.17), rec.top - f * 30),
            Offset(w * (0.22 + i * 0.17) + 6, rec.top - f * 30 - 14),
            Paint()
              ..color = Colors.white.withValues(alpha: 1 - f)
              ..strokeWidth = 3);
      }
    }
    // Botella
    final cuerpo = Rect.fromLTWH(w * 0.38, h * 0.48, w * 0.24, h * 0.44);
    final cuello = Rect.fromLTWH(w * 0.46, h * 0.38, w * 0.08, h * 0.1);
    // Globo
    final r = 14 + temp * 46;
    final g = Offset(w / 2, cuello.top - r * 0.9);
    c.drawOval(Rect.fromCenter(center: g, width: r * 1.7, height: r * 1.9), Paint()..color = const Color(0xFFEF5350));
    // Partículas: siempre las mismas, repartidas entre botella y globo
    final enGlobo = (particulasBotella * temp * 0.45).round();
    final vel = 0.5 + temp * 2.5;
    particulasAire(c, cuerpo.deflate(6), t * 3 * vel, particulasBotella - enGlobo, color: const Color(0xFF1565C0), radio: 4);
    if (enGlobo > 0) particulasAire(c, Rect.fromCenter(center: g, width: r * 1.1, height: r * 1.2), t * 3 * vel, enGlobo, color: Colors.white, radio: 3.5);
    final vidrio = Paint()
      ..color = const Color(0xFF78909C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    c.drawRRect(RRect.fromRectAndRadius(cuerpo, const Radius.circular(14)), vidrio);
    c.drawRect(cuello, vidrio);
    textoEn(c, '${(5 + temp * 75).round()} °C', Offset(w * 0.85, h * 0.5),
        tam: 14, color: Colors.white, fondo: Color.lerp(const Color(0xFF0288D1), const Color(0xFFD84315), temp));
  }

  @override
  bool shouldRepaint(_PintorBotella old) => true;
}

// ===========================================================================
// Laboratorio: tres temperaturas
// ===========================================================================

/// (baño, emoji, °C, diámetro del globo en cm)
const baniosExpansion = [('Agua con hielo', '🧊', 5, 4), ('Agua al tiempo', '💧', 25, 7), ('Agua caliente', '♨️', 70, 15)];

class LabExpansion extends StatefulWidget {
  const LabExpansion({super.key, required this.actividad, this.color = const Color(0xFFEF6C00)});
  final String actividad;
  final Color color;
  @override
  State<LabExpansion> createState() => LabExpansionState();
}

class LabExpansionState extends State<LabExpansion> {
  int? hipotesis, conclusion;
  int? actual;
  final medidos = <int>{};

  static const opcionesHipotesis = ['El aire se expande con el calor', 'Entra más aire a la botella', 'El agua entra al globo'];
  static const opcionesConclusion = ['No: es la misma cantidad, solo se expandió', 'Sí: entró aire nuevo', 'Sí: el calor crea aire'];

  bool get todo => medidos.length == baniosExpansion.length;
  bool get listo => todo && conclusion == 0;

  void medir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      actual = i;
      medidos.add(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final texto = hipotesis == null
        ? 'Pondremos la misma botella con globo en tres baños de agua. Antes, tu hipótesis: si el globo se infla con el calor, ¿por qué será?'
        : !todo
            ? 'Mete la botella en cada baño y mide el globo y la masa. Se anota todo en la tabla.'
            : conclusion == null
                ? 'Mira la tabla: el globo cambió de tamaño, pero la masa y las partículas no. ¿Aumentó la cantidad de aire?'
                : conclusion == 0
                    ? '¡Correcto! La masa siempre fue 352 g: el aire no aumentó, solo se expandió al calentarse.'
                    : 'Revisa la columna de la masa: ¿cambió?';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Frío, tibio y caliente', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 300,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(
              builder: (_, t) => CustomPaint(painter: _PintorBotella(actual == null ? 0.25 : (baniosExpansion[actual!].$3 - 5) / 75, t), size: Size.infinite),
            ),
          ),
        ),
        Positioned(
          left: 548,
          top: 60,
          width: 306,
          height: 360,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: SingleChildScrollView(
              child: hipotesis == null
                  ? PreguntaLinea(
                      titulo: '🧪 Hipótesis: el globo se infla porque…',
                      opciones: opcionesHipotesis,
                      color: widget.color,
                      onElegir: (i) => setState(() => hipotesis = i))
                  : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Row(children: [
                        for (var i = 0; i < baniosExpansion.length; i++)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Parpadeo(
                                activo: !medidos.contains(i),
                                child:
                                    BotonJuego(texto: baniosExpansion[i].$2, color: actual == i ? ColoresJuego.correcto : widget.color, onTap: () => medir(i)),
                              ),
                            ),
                          ),
                      ]),
                      const SizedBox(height: 4),
                      Table(
                        border: TableBorder.all(color: Colors.black26),
                        children: [
                          const TableRow(children: [
                            _Celda('Baño', negrita: true),
                            _Celda('Globo', negrita: true),
                            _Celda('Masa', negrita: true),
                            _Celda('Partículas', negrita: true)
                          ]),
                          for (final i in medidos.toList()..sort())
                            TableRow(children: [
                              _Celda('${baniosExpansion[i].$2} ${baniosExpansion[i].$3} °C'),
                              _Celda('${baniosExpansion[i].$4} cm'),
                              const _Celda('352 g'),
                              const _Celda('$particulasBotella'),
                            ]),
                        ],
                      ),
                      if (todo) ...[
                        const SizedBox(height: 6),
                        PreguntaLinea(
                          titulo: '¿Aumentó la cantidad de aire?',
                          opciones: opcionesConclusion,
                          color: widget.color,
                          elegida: conclusion == 0 ? 0 : null,
                          onElegir: (i) => setState(() => conclusion = i),
                        ),
                      ],
                    ]),
            ),
          ),
        ),
        if (hipotesis != null && !todo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada baño (${medidos.length}/3).', color: widget.color, tam: 12.5)),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡Comprobaste la expansión!',
              'El volumen del gas cambia con la temperatura por la expansión de sus partículas, no porque aumente la cantidad de materia.',
              estrellas: hipotesis == 0 ? 3 : 2),
      ],
    );
  }
}

// ===========================================================================
// Reto final: el globo de la feria
// ===========================================================================

class PreguntaGlobo {
  const PreguntaGlobo(this.pregunta, this.opciones, this.correcta, this.explicacion);
  final String pregunta;
  final List<String> opciones;
  final int correcta;
  final String explicacion;
}

const preguntasGlobo = [
  PreguntaGlobo('🚩 Bandera 1: ¿Cómo es el aire?', ['Incoloro, inodoro e insípido', 'Azul y con olor a flores', 'Sólido y duro'], 0,
      'El aire no tiene color, olor ni sabor, pero ocupa espacio.'),
  PreguntaGlobo('🚩 Bandera 2: ¿Qué estado de la materia se puede comprimir y ocupa todo el recipiente?', ['El gas', 'El sólido', 'El líquido'], 0,
      'Los gases tienen compresibilidad y fluidez.'),
  PreguntaGlobo('🚩 Bandera 3: ¿Cómo sabemos que el aire tiene masa?', ['Un balón inflado pesa más en la balanza', 'Porque se ve', 'No tiene masa'], 0,
      'Al meter aire, la masa del balón aumenta.'),
  PreguntaGlobo('🎡 Llegada: ¿Por qué el globo se infla cuando calientas el aire?', ['El aire se expande', 'Aparece más aire', 'El fuego mete humo'], 0,
      'El calor separa las partículas: el aire se expande y el globo se vuelve más ligero que el aire de afuera.'),
];

class RetoGloboFeria extends StatefulWidget {
  const RetoGloboFeria({super.key, required this.actividad, this.color = const Color(0xFF0277BD)});
  final String actividad;
  final Color color;
  @override
  State<RetoGloboFeria> createState() => RetoGloboFeriaState();
}

class RetoGloboFeriaState extends State<RetoGloboFeria> with SingleTickerProviderStateMixin {
  static const meta = 4000.0;
  static const banderas = [900.0, 1900.0, 2900.0, meta];

  /// Altura máxima: el globo no sale del cielo visible.
  static const techo = 0.78;
  static const avisoMontana = '¡Cuidado! Calienta el aire para subir sobre las montañas.';

  late final AnimationController _reloj = AnimationController(vsync: this, duration: const Duration(days: 1));
  Duration _ultimo = Duration.zero;
  final _foco = FocusNode();

  bool empezado = false, calentando = false, terminado = false;

  /// Distancia recorrida, altura (0 suelo · 1 cielo), velocidad vertical y temperatura del aire (0..1).
  double distancia = 0, altura = 0.45, vy = 0, temperatura = 0.45;
  int siguiente = 0, aciertos = 0, choques = 0;
  PreguntaGlobo? pregunta;
  String? retro;

  @override
  void initState() {
    super.initState();
    _reloj.addListener(_tic);
  }

  @override
  void dispose() {
    _reloj.dispose();
    _foco.dispose();
    super.dispose();
  }

  void empezar() {
    setState(() => empezado = true);
    _ultimo = Duration.zero;
    _reloj.forward(from: 0);
    _foco.requestFocus();
  }

  void _tic() {
    final ahora = _reloj.lastElapsedDuration ?? Duration.zero;
    final dt = ((ahora - _ultimo).inMicroseconds / 1e6).clamp(0.0, 0.05);
    _ultimo = ahora;
    if (dt > 0) paso(dt);
  }

  /// Altura del terreno (montañas) en la posición [x].
  static double terreno(double x) => 0.12 + 0.22 * math.max(0, math.sin(x / 260)) * (0.6 + 0.4 * math.sin(x / 97));

  void paso(double dt) {
    if (!empezado || terminado || pregunta != null) return;
    setState(() {
      // Calentar sube la temperatura del aire del globo; sin fuego se enfría.
      temperatura = (temperatura + (calentando ? 0.55 : -0.35) * dt).clamp(0.0, 1.0);
      // El aire caliente se expande, sale un poco por abajo y el globo es más ligero: sube.
      vy += ((temperatura - 0.45) * 0.9 - vy * 0.8) * dt;
      altura = (altura + vy * dt).clamp(0.0, techo);
      if (altura >= techo) vy = math.min(vy, 0);
      distancia += 260 * dt;
      final suelo = terreno(distancia + 120);
      if (altura < suelo) {
        altura = suelo;
        vy = math.max(vy, 0.05);
        choques++;
        retro = avisoMontana;
      } else if (retro == avisoMontana && altura > suelo + 0.08) {
        retro = null;
      }
      if (siguiente < banderas.length && distancia >= banderas[siguiente]) {
        pregunta = preguntasGlobo[siguiente];
        calentando = false;
      }
    });
  }

  void responder(int i) {
    final p = pregunta;
    if (p == null) return;
    setState(() {
      final bien = i == p.correcta;
      if (bien) aciertos++;
      retro = '${bien ? '¡Correcto!' : 'Casi.'} ${p.explicacion}';
      pregunta = null;
      siguiente++;
      if (siguiente >= banderas.length) terminado = true;
    });
  }

  KeyEventResult _tecla(FocusNode _, KeyEvent e) {
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.space || k == LogicalKeyboardKey.arrowUp) {
      setState(() => calentando = e is! KeyUpEvent);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final p = pregunta;
    final texto = !empezado
        ? 'La feria necesita que su globo aerostático llegue. Mantén presionado el fuego para calentar el aire: se expande y el globo sube. Contesta en cada bandera.'
        : terminado
            ? '¡Llegaste a la feria! Acertaste $aciertos de ${preguntasGlobo.length}. El aire caliente se expande, es más ligero y hace subir el globo.'
            : retro ?? 'Mantén presionado 🔥 para subir; suéltalo para bajar.';
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Reto final', 'El globo de la feria', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 120, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 300,
          child: Focus(
            focusNode: _foco,
            onKeyEvent: _tecla,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CustomPaint(painter: _PintorVuelo(distancia, altura, temperatura, calentando, siguiente), size: Size.infinite),
            ),
          ),
        ),
        if (p != null)
          Positioned(
            left: 300,
            top: 90,
            width: 500,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
              child: PreguntaLinea(titulo: p.pregunta, opciones: p.opciones, color: widget.color, onElegir: responder),
            ),
          ),
        Positioned(
          left: 240,
          top: 368,
          width: 614,
          child: Row(children: [
            SizedBox(
              width: 200,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('🌡️ Aire del globo: ${(20 + temperatura * 100).round()} °C',
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5, color: Colors.white, shadows: [Shadow(blurRadius: 3)])),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                      value: temperatura, minHeight: 10, color: Color.lerp(Colors.blue, Colors.red, temperatura), backgroundColor: Colors.white),
                ),
                const SizedBox(height: 4),
                Text('🏁 ${(math.min(1, distancia / meta) * 100).round()}%   ✅ $aciertos',
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5, color: Colors.white, shadows: [Shadow(blurRadius: 3)])),
              ]),
            ),
            const Spacer(),
            if (!empezado)
              Parpadeo(activo: true, child: BotonJuego(texto: '¡Despegar!', icono: Icons.play_arrow_rounded, color: widget.color, onTap: empezar))
            else if (!terminado)
              Listener(
                onPointerDown: (_) => setState(() => calentando = true),
                onPointerUp: (_) => setState(() => calentando = false),
                onPointerCancel: (_) => setState(() => calentando = false),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: 150,
                  height: 50,
                  decoration: BoxDecoration(
                    color: calentando ? const Color(0xFFFF7043) : const Color(0xFFE64A19),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [BoxShadow(blurRadius: 6, color: Colors.black26)],
                  ),
                  child: const Center(child: Text('🔥 Calentar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17))),
                ),
              ),
          ]),
        ),
        if (empezado && !terminado && p == null)
          Positioned(
            left: 250,
            top: 432,
            child: IndicacionControl(
                accion: AccionControl.tocar,
                extra: esTactil() ? 'y mantén 🔥 para calentar.' : '🔥 sin soltar (o la barra espaciadora) para subir.',
                color: widget.color,
                tam: 12),
          ),
        if (terminado)
          _botonTerminar(context, widget.actividad, '¡El globo llegó a la feria!',
              'Acertaste $aciertos de ${preguntasGlobo.length}. Al calentar el aire se expande: el globo se vuelve más ligero que el aire de afuera y sube.',
              estrellas: aciertos >= 4 ? 3 : (aciertos >= 2 ? 2 : 1)),
      ],
    );
  }
}

class _PintorVuelo extends CustomPainter {
  _PintorVuelo(this.d, this.altura, this.temp, this.fuego, this.siguiente);
  final double d, altura, temp;
  final bool fuego;
  final int siguiente;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF4FC3F7), Color(0xFFE1F5FE)])
              .createShader(Offset.zero & s));
    // Nubes (parallax)
    for (var i = 0; i < 5; i++) {
      final x = (i * 190 - d * 0.3) % (w + 120) - 60;
      dibujarEmoji(c, '☁️', Offset(x, h * (0.12 + (i % 3) * 0.1)), 40);
    }
    double y(double alt) => h * (1 - alt);
    // Montañas
    final p = Path()..moveTo(0, h);
    for (var x = 0.0; x <= w; x += 6) {
      p.lineTo(x, y(RetoGloboFeriaState.terreno(d + x)));
    }
    p
      ..lineTo(w, h)
      ..close();
    c.drawPath(p, Paint()..color = const Color(0xFF66BB6A));
    // Banderas y feria
    for (var i = 0; i < RetoGloboFeriaState.banderas.length; i++) {
      final x = RetoGloboFeriaState.banderas[i] - d + 120;
      if (x < -40 || x > w + 40) continue;
      final suelo = y(RetoGloboFeriaState.terreno(RetoGloboFeriaState.banderas[i]));
      dibujarEmoji(c, i == RetoGloboFeriaState.banderas.length - 1 ? '🎡' : (i < siguiente ? '✅' : '🚩'), Offset(x, suelo - 22), i == 3 ? 60 : 36);
    }
    // Globo (más grande cuanto más caliente: el aire se expande)
    final g = Offset(120, y(altura) - 40);
    final r = 26 + temp * 8;
    c.drawOval(
        Rect.fromCenter(center: g, width: r * 1.8, height: r * 2.1), Paint()..color = Color.lerp(const Color(0xFF7E57C2), const Color(0xFFEF5350), temp)!);
    c.drawLine(g + Offset(-r * 0.6, r * 0.8), g + Offset(-10, r + 22), Paint()..strokeWidth = 2);
    c.drawLine(g + Offset(r * 0.6, r * 0.8), g + Offset(10, r + 22), Paint()..strokeWidth = 2);
    c.drawRect(Rect.fromCenter(center: g + Offset(0, r + 30), width: 24, height: 16), Paint()..color = const Color(0xFF8D6E63));
    if (fuego) dibujarEmoji(c, '🔥', g + Offset(0, r + 8), 20);
    // Partículas dentro: más separadas con el calor
    final rnd = math.Random(3);
    for (var i = 0; i < 10; i++) {
      final a = rnd.nextDouble() * math.pi * 2, dd = rnd.nextDouble() * r * (0.4 + temp * 0.45);
      c.drawCircle(g + Offset(math.cos(a + d * 0.002 * (1 + temp * 4)), math.sin(a)) * dd, 2.5, Paint()..color = Colors.white70);
    }
  }

  @override
  bool shouldRepaint(_PintorVuelo old) => true;
}
