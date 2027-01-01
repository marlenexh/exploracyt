import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show Emoji, dibujarEmoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../ciencia/control_dispositivo.dart';

/// Química · Tema 2 · Misiones 1 y 2: el aire es un gas y las propiedades de
/// los gases comparadas con sólidos y líquidos.

void _terminar(BuildContext context, String actividad, String titulo, String mensaje, {int estrellas = 3}) =>
    terminarPaso(context, actividad: actividad, estrellas: estrellas, titulo: titulo, mensaje: mensaje);

Widget _botonTerminar(BuildContext context, String actividad, String titulo, String mensaje, {int estrellas = 3}) => Positioned(
      left: 680,
      top: 424,
      child: BotonSiguiente(texto: 'Terminar', onTap: () => _terminar(context, actividad, titulo, mensaje, estrellas: estrellas)),
    );

/// Partículas de aire que se mueven dentro de [r].
void particulasAire(Canvas c, Rect r, double t, int n, {double vel = 1, Color color = const Color(0xFF90CAF9), double radio = 4}) {
  final rnd = math.Random(7);
  double reb(double x, double l) {
    if (l <= 0) return 0;
    final m = x % (2 * l);
    return m < l ? m : 2 * l - m;
  }

  for (var k = 0; k < n; k++) {
    final vx = 20 + rnd.nextDouble() * 40, vy = 20 + rnd.nextDouble() * 40;
    final p = Offset(r.left + radio + reb(rnd.nextDouble() * 400 + t * vx * vel, r.width - 2 * radio),
        r.top + radio + reb(rnd.nextDouble() * 400 + t * vy * vel, r.height - 2 * radio));
    c.drawCircle(p, radio, Paint()..color = color);
  }
}

// ===========================================================================
// Explicación por partes: características del aire
// ===========================================================================

class CaracteristicaAire {
  const CaracteristicaAire(this.titulo, this.emoji, this.pregunta, this.respuesta);
  final String titulo, emoji, pregunta, respuesta;
}

const caracteristicasAire = [
  CaracteristicaAire(
      'Color', '👀', '¿De qué color es el aire?', 'El aire es incoloro: no tiene color. Un frasco “vacío” está lleno de aire y lo vemos transparente.'),
  CaracteristicaAire('Olor', '👃', '¿A qué huele el aire?',
      'El aire limpio es inodoro: no tiene olor. Si huele a perfume o a comida es porque esas partículas se mezclan y se extienden por el aire: a eso se le llama difusión.'),
  CaracteristicaAire('Sabor', '👅', '¿A qué sabe el aire?', 'El aire es insípido: no tiene sabor. Lo respiras todo el día y nunca lo saboreas.'),
  CaracteristicaAire('¿Se comprime?', '💉', '¿Se puede apretar el aire?',
      'Sí: si tapas una jeringa con aire y empujas el émbolo, el aire se aprieta y ocupa menos espacio. Eso es comprimir.'),
  CaracteristicaAire('¿Se puede asir?', '✊', '¿Puedes agarrar el aire con la mano?',
      'No: al cerrar la mano el aire se escapa entre los dedos. Los gases no tienen forma propia, por eso no se pueden asir (agarrar).'),
  CaracteristicaAire('¿Cabe en un recipiente?', '🎈', '¿Se puede meter el aire en un recipiente?',
      'Sí: el aire se puede guardar en un globo, una llanta o una bolsa cerrada. ¡Ocupa espacio dentro de ellos!'),
];

class CaracteristicasAire extends StatefulWidget {
  const CaracteristicasAire({super.key, required this.actividad, this.color = const Color(0xFF039BE5)});
  final String actividad;
  final Color color;
  @override
  State<CaracteristicasAire> createState() => CaracteristicasAireState();
}

class CaracteristicasAireState extends State<CaracteristicasAire> with SingleTickerProviderStateMixin {
  int? sel;
  final vistos = <int>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..repeat();

  bool get listo => vistos.length == caracteristicasAire.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void ver(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      vistos.add(i);
    });
    anim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final c = sel == null ? null : caracteristicasAire[sel!];
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('1. El aire', '¿Cómo es el aire?', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: c == null
                ? 'No lo vemos, pero el aire nos rodea: es un gas. Usa tus sentidos y descubre cómo es. Toca cada tarjeta.'
                : '${c.pregunta} ${c.respuesta}',
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 186,
            tamLetra: 13.5,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 190,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AnimatedBuilder(animation: anim, builder: (_, __) => CustomPaint(painter: _PintorAire(sel, anim.value), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 258,
          width: 614,
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < caracteristicasAire.length; i++)
              Parpadeo(
                activo: !vistos.contains(i),
                periodo: const Duration(milliseconds: 1400),
                child: Rebote(
                  onTap: () => ver(i),
                  child: Container(
                    width: 196,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: sel == i ? aclarar(widget.color, 0.7) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: widget.color, width: sel == i ? 3 : 2),
                    ),
                    child: Row(children: [
                      Emoji(caracteristicasAire[i].emoji, tam: 28),
                      const SizedBox(width: 6),
                      Expanded(child: Text(caracteristicasAire[i].titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14.5))),
                      if (vistos.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 18),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada tarjeta (${vistos.length}/6).', color: widget.color, tam: 12.5)),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡El aire es un gas!',
              'El aire es incoloro, inodoro e insípido; se puede comprimir y guardar en un recipiente, pero no se puede asir.'),
      ],
    );
  }
}

class _PintorAire extends CustomPainter {
  _PintorAire(this.sel, this.k);
  final int? sel;
  final double k;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE1F5FE));
    final w = s.width, h = s.height;
    final centro = Offset(w / 2, h / 2);
    switch (sel) {
      case null:
        particulasAire(c, Offset.zero & s, k * 6, 40, radio: 5);
        textoEn(c, '💨 El aire está en todas partes', centro, tam: 18, color: Colors.white, fondo: const Color(0xAA0277BD));
      case 0:
        // Frasco con aire (transparente) y frasco con jugo
        final f1 = Rect.fromCenter(center: Offset(w * 0.3, h * 0.5), width: 90, height: 120);
        final f2 = Rect.fromCenter(center: Offset(w * 0.7, h * 0.5), width: 90, height: 120);
        final borde = Paint()
          ..color = const Color(0xFF78909C)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3;
        particulasAire(c, f1.deflate(6), k * 6, 10, color: const Color(0x3390A4AE));
        c.drawRRect(RRect.fromRectAndRadius(f1, const Radius.circular(12)), borde);
        c.drawRRect(RRect.fromRectAndRadius(f2, const Radius.circular(12)), Paint()..color = const Color(0xFFFFA726));
        c.drawRRect(RRect.fromRectAndRadius(f2, const Radius.circular(12)), borde);
        textoEn(c, 'Aire: incoloro', Offset(w * 0.3, h * 0.9), tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
        textoEn(c, 'Jugo: naranja', Offset(w * 0.7, h * 0.9), tam: 13, color: Colors.white, fondo: const Color(0xFFEF6C00));
      case 1:
        dibujarEmoji(c, '👃', Offset(w * 0.25, h * 0.5), 60);
        particulasAire(c, Rect.fromLTWH(w * 0.35, h * 0.2, w * 0.25, h * 0.6), k * 6, 10);
        dibujarEmoji(c, '🌸', Offset(w * 0.82, h * 0.5), 46);
        for (var i = 0; i < 6; i++) {
          final f = (k + i / 6) % 1;
          c.drawCircle(
              Offset(w * 0.78 - f * w * 0.15, h * 0.5 + math.sin(i + f * 6) * 20), 4, Paint()..color = Color.fromARGB((220 * (1 - f)).round(), 236, 64, 122));
        }
        textoEn(c, 'Aire limpio: inodoro', Offset(w * 0.47, h * 0.9), tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
        textoEn(c, 'el aroma viaja en el aire', Offset(w * 0.8, h * 0.12), tam: 11, color: Colors.white, fondo: const Color(0xFFAD1457));
      case 2:
        dibujarEmoji(c, '😮', Offset(w * 0.35, h * 0.5), 70);
        particulasAire(c, Rect.fromLTWH(w * 0.45, h * 0.25, w * 0.3, h * 0.5), k * 6, 12);
        textoEn(c, 'Aire: insípido (sin sabor)', Offset(w * 0.6, h * 0.9), tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
      case 3:
        final emp = (math.sin(k * math.pi * 2) * 0.5 + 0.5);
        final tubo = Rect.fromLTWH(w * 0.2, h * 0.35, w * 0.55, h * 0.3);
        final largo = tubo.width * (1 - 0.5 * emp);
        final gas = Rect.fromLTWH(tubo.right - largo, tubo.top, largo, tubo.height);
        c.drawRRect(RRect.fromRectAndRadius(tubo, const Radius.circular(8)), Paint()..color = Colors.white);
        particulasAire(c, gas.deflate(3), k * 8, 14, vel: 1 + emp);
        c.drawRect(Rect.fromLTWH(gas.left - 8, tubo.top - 6, 8, tubo.height + 12), Paint()..color = const Color(0xFF546E7A));
        c.drawRect(Rect.fromLTWH(w * 0.08, h * 0.47, gas.left - w * 0.08 - 8, 10), Paint()..color = const Color(0xFF546E7A));
        c.drawRect(Rect.fromLTWH(tubo.right, h * 0.44, 18, 22), Paint()..color = const Color(0xFFE53935));
        c.drawRRect(
            RRect.fromRectAndRadius(tubo, const Radius.circular(8)),
            Paint()
              ..color = const Color(0xFF78909C)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3);
        textoEn(c, 'punta tapada', Offset(tubo.right + 10, h * 0.3), tam: 11, color: Colors.white, fondo: const Color(0xFFE53935));
        textoEn(c, emp > 0.5 ? 'El aire se comprime' : 'Aire', Offset(w * 0.5, h * 0.88), tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
      case 4:
        final cerrado = k > 0.3 && k < 0.8;
        dibujarEmoji(c, cerrado ? '✊' : '🖐️', centro, 80);
        for (var i = 0; i < 10; i++) {
          final f = cerrado ? ((k - 0.3) * 2 + i / 10) % 1 : 0.0;
          final a = i * 0.63;
          c.drawCircle(centro + Offset(math.cos(a), math.sin(a)) * (30 + f * 70), 4, Paint()..color = const Color(0xFF90CAF9));
        }
        textoEn(c, cerrado ? '¡El aire se escapa entre los dedos!' : 'Intenta agarrar el aire…', Offset(w / 2, h * 0.9),
            tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
      case 5:
        final double r = 25 + 45 * math.min(1.0, k * 1.4);
        final g = Offset(w * 0.5, h * 0.45);
        c.drawOval(Rect.fromCenter(center: g, width: r * 1.7, height: r * 2), Paint()..color = const Color(0xFFEF5350));
        particulasAire(c, Rect.fromCenter(center: g, width: r * 1.1, height: r * 1.3), k * 6, 12, color: const Color(0xCCFFFFFF), radio: 3);
        c.drawLine(g + Offset(0, r), g + Offset(0, r + 40), Paint()..strokeWidth = 2);
        dibujarEmoji(c, '🛞', Offset(w * 0.15, h * 0.5), 46);
        dibujarEmoji(c, '⚽', Offset(w * 0.85, h * 0.5), 46);
        textoEn(c, 'El aire ocupa espacio dentro del globo', Offset(w / 2, h * 0.92), tam: 13, color: Colors.white, fondo: const Color(0xFF0277BD));
    }
  }

  @override
  bool shouldRepaint(_PintorAire old) => true;
}

// ===========================================================================
// Simulación: el vaso en el agua (el aire ocupa espacio)
// ===========================================================================

class SimVasoAgua extends StatefulWidget {
  const SimVasoAgua({super.key, required this.actividad, this.color = const Color(0xFF039BE5)});
  final String actividad;
  final Color color;
  @override
  State<SimVasoAgua> createState() => SimVasoAguaState();
}

class SimVasoAguaState extends State<SimVasoAgua> {
  /// 0 = arriba del agua · 1 = hasta el fondo.
  double hundir = 0;
  bool inclinado = false;
  bool hundidoSeco = false, papelMojado = false;

  bool get listo => hundidoSeco && papelMojado;

  void mover(double v) => setState(() {
        hundir = v;
        if (v > 0.85 && !inclinado) hundidoSeco = true;
      });

  void inclinar() => setState(() {
        inclinado = !inclinado;
        if (inclinado && hundir > 0.4) papelMojado = true;
      });

  @override
  Widget build(BuildContext context) {
    final texto = papelMojado
        ? '¡Al inclinar el vaso salieron burbujas de aire y el agua entró! El papel se mojó. Esto demuestra que el aire ocupa un lugar.'
        : hundidoSeco
            ? '¡El papel sigue seco! El aire dentro del vaso no deja entrar el agua. Ahora inclina el vaso bajo el agua.'
            : 'Pegamos un papel en el fondo de un vaso. Hunde el vaso boca abajo en el agua. ¿Se mojará el papel?';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'El vaso que no se moja', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 450,
          height: 330,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorVaso(hundir, inclinado, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 700,
          top: 60,
          width: 154,
          height: 330,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(children: [
              const Text('Hundir el vaso', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
              Expanded(
                child: RotatedBox(
                  quarterTurns: 1,
                  child: Parpadeo(activo: !hundidoSeco, child: Slider(value: hundir, onChanged: mover, activeColor: widget.color)),
                ),
              ),
              Parpadeo(
                activo: hundidoSeco && !papelMojado,
                child: BotonJuego(texto: inclinado ? 'Enderezar' : 'Inclinar', color: const Color(0xFF00897B), onTap: inclinar),
              ),
            ]),
          ),
        ),
        _chequeo(250, 398, '📄 Papel seco bajo el agua', hundidoSeco),
        _chequeo(480, 398, '🫧 Burbujas al inclinar', papelMojado),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡El aire ocupa espacio!',
              'El aire es un gas: aunque no lo vemos, ocupa un lugar dentro de los recipientes y no deja entrar el agua.'),
      ],
    );
  }

  Widget _chequeo(double x, double y, String t, bool ok) => Positioned(
        left: x,
        top: y,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: ok ? ColoresJuego.correcto : Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Text('${ok ? '✅' : '⬜'} $t', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5, color: ok ? Colors.white : Colors.black87)),
        ),
      );
}

class _PintorVaso extends CustomPainter {
  _PintorVaso(this.hundir, this.inclinado, this.t);
  final double hundir, t;
  final bool inclinado;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF8E1));
    final pecera = Rect.fromLTWH(w * 0.12, h * 0.3, w * 0.76, h * 0.66);
    final nivel = pecera.top + 20;
    c.drawRect(Rect.fromLTRB(pecera.left, nivel, pecera.right, pecera.bottom), Paint()..color = const Color(0xAA4FC3F7));
    c.drawRect(
        pecera,
        Paint()
          ..color = const Color(0xFF78909C)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    // Vaso boca abajo
    final ancho = 90.0, alto = 120.0;
    final top = h * 0.05 + hundir * (pecera.bottom - alto - 6 - h * 0.05);
    final vaso = Rect.fromLTWH(w / 2 - ancho / 2, top, ancho, alto);
    c.save();
    if (inclinado) {
      c.translate(vaso.center.dx, vaso.center.dy);
      c.rotate(0.45);
      c.translate(-vaso.center.dx, -vaso.center.dy);
    }
    // Agua que entra al vaso si está inclinado y sumergido
    final sumergido = ((vaso.bottom - nivel) / alto).clamp(0.0, 1.0);
    final entra = inclinado ? sumergido : sumergido * 0.08;
    if (entra > 0) c.drawRect(Rect.fromLTWH(vaso.left, vaso.bottom - alto * entra, ancho, alto * entra), Paint()..color = const Color(0xFF4FC3F7));
    particulasAire(c, Rect.fromLTWH(vaso.left, vaso.top, ancho, alto * (1 - entra)).deflate(4), t * 4, 12, color: const Color(0x8890A4AE), radio: 3.5);
    // Papel
    final mojado = inclinado && sumergido > 0.4;
    c.drawRect(Rect.fromLTWH(vaso.left + 10, vaso.top + 4, ancho - 20, 18), Paint()..color = mojado ? const Color(0xFF90A4AE) : Colors.white);
    textoEn(c, mojado ? 'mojado' : 'seco', Offset(vaso.center.dx, vaso.top + 13), tam: 10, color: mojado ? Colors.white : Colors.black54);
    final p = Path()
      ..moveTo(vaso.left, vaso.bottom)
      ..lineTo(vaso.left, vaso.top)
      ..lineTo(vaso.right, vaso.top)
      ..lineTo(vaso.right, vaso.bottom);
    c.drawPath(
        p,
        Paint()
          ..color = const Color(0xFF546E7A)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    c.restore();
    // Burbujas que suben si está inclinado
    if (inclinado && sumergido > 0.1) {
      for (var i = 0; i < 6; i++) {
        final f = (t * 0.8 + i / 6) % 1;
        final y = vaso.bottom - f * (vaso.bottom - nivel);
        c.drawCircle(
            Offset(vaso.right + 8 + math.sin(t * 4 + i) * 6, y),
            5 + i % 3 * 2,
            Paint()
              ..color = Colors.white
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2);
      }
    }
  }

  @override
  bool shouldRepaint(_PintorVaso old) => true;
}

// ===========================================================================
// Simulación: sólido, líquido y gas (volumen, compresibilidad y fluidez)
// ===========================================================================

class SimTresEstados extends StatefulWidget {
  const SimTresEstados({super.key, required this.actividad, this.color = const Color(0xFF7E57C2)});
  final String actividad;
  final Color color;
  @override
  State<SimTresEstados> createState() => SimTresEstadosState();
}

class SimTresEstadosState extends State<SimTresEstados> {
  double empuje = 0;
  bool recipienteNuevo = false;
  bool comprimido = false, cambiado = false;

  bool get listo => comprimido && cambiado;

  void empujar(double v) => setState(() {
        empuje = v;
        if (v > 0.85) comprimido = true;
      });

  void cambiarRecipiente() => setState(() {
        recipienteNuevo = !recipienteNuevo;
        empuje = 0;
        if (recipienteNuevo) cambiado = true;
      });

  @override
  Widget build(BuildContext context) {
    final texto = recipienteNuevo
        ? 'En un recipiente grande: el sólido conserva su forma, el líquido toma la forma del fondo y el gas fluye y ocupa TODO el espacio. Esa es la fluidez.'
        : empuje > 0.5
            ? 'El sólido y el líquido casi no cambian su volumen. ¡Solo el gas se comprime! Sus partículas están separadas y se pueden juntar.'
            : 'Tres jeringas tapadas: una con un sólido, otra con agua y otra con aire. Empuja los émbolos. ¿Cuál se comprime?';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Sólido, líquido y gas', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 270,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorTresEstados(empuje, recipienteNuevo, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 338,
          width: 614,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Text('💪 Empujar', style: TextStyle(fontWeight: FontWeight.w900)),
              Expanded(
                child: Parpadeo(
                  activo: !comprimido,
                  child: Slider(value: empuje, onChanged: recipienteNuevo ? null : empujar, activeColor: widget.color),
                ),
              ),
              Parpadeo(
                activo: comprimido && !cambiado,
                child: BotonJuego(
                    texto: recipienteNuevo ? 'Volver a las jeringas' : 'Cambiar de recipiente', color: const Color(0xFF00897B), onTap: cambiarRecipiente),
              ),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
            left: 250,
            top: 428,
            child: IndicacionControl(
                accion: comprimido ? AccionControl.tocar : AccionControl.arrastrar,
                extra: comprimido ? '“Cambiar de recipiente”.' : 'el control para empujar los émbolos.',
                color: widget.color,
                tam: 12.5),
          ),
        if (listo)
          _botonTerminar(context, widget.actividad, '¡Comparaste los tres estados!',
              'Los sólidos y líquidos tienen volumen fijo. Los gases se comprimen (reducen su volumen) y tienen fluidez: ocupan todo el recipiente.'),
      ],
    );
  }
}

class _PintorTresEstados extends CustomPainter {
  _PintorTresEstados(this.empuje, this.nuevo, this.t);
  final double empuje, t;
  final bool nuevo;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFF3E5F5));
    const nombres = ['Sólido', 'Líquido', 'Gas'];
    const colores = [Color(0xFF8D6E63), Color(0xFF29B6F6), Color(0xFF90CAF9)];
    final borde = Paint()
      ..color = const Color(0xFF546E7A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    for (var i = 0; i < 3; i++) {
      final cx = w * (0.18 + i * 0.32);
      textoEn(c, nombres[i], Offset(cx, h * 0.08),
          tam: 15, color: Colors.white, fondo: colores[i] == const Color(0xFF90CAF9) ? const Color(0xFF1976D2) : colores[i]);
      if (!nuevo) {
        // Jeringa vertical, punta tapada abajo
        final tubo = Rect.fromLTWH(cx - 34, h * 0.22, 68, h * 0.62);
        final llenoAlto = tubo.height * (i == 2 ? 1 - 0.55 * empuje : 1 - 0.03 * empuje);
        final contenido = Rect.fromLTWH(tubo.left, tubo.bottom - llenoAlto, tubo.width, llenoAlto);
        switch (i) {
          case 0:
            for (var y = contenido.top + 6; y < contenido.bottom - 6; y += 14) {
              for (var x = contenido.left + 7; x < contenido.right - 4; x += 14) {
                c.drawCircle(Offset(x, y), 6, Paint()..color = colores[0]);
              }
            }
          case 1:
            c.drawRect(contenido, Paint()..color = colores[1]);
            particulasAire(c, contenido.deflate(4), t * 2, 18, color: const Color(0xFF0277BD), radio: 4);
          default:
            particulasAire(c, contenido.deflate(3), t * 5 * (1 + empuje), 12, color: const Color(0xFF1976D2), radio: 4);
        }
        c.drawRect(Rect.fromLTWH(tubo.left - 4, contenido.top - 8, tubo.width + 8, 8), Paint()..color = const Color(0xFF455A64));
        c.drawRect(Rect.fromLTWH(cx - 4, h * 0.02 + 20, 8, contenido.top - h * 0.02 - 28), Paint()..color = const Color(0xFF455A64));
        c.drawRect(tubo, borde);
        c.drawRect(Rect.fromLTWH(cx - 8, tubo.bottom, 16, 10), Paint()..color = const Color(0xFFE53935));
        final cambio = i == 2 ? '${(100 - 55 * empuje).round()}%' : '${(100 - 3 * empuje).round()}%';
        textoEn(c, 'volumen $cambio', Offset(cx, h * 0.95), tam: 12, color: Colors.white, fondo: const Color(0xAA37474F));
      } else {
        // Recipiente ancho
        final r = Rect.fromLTWH(cx - 80, h * 0.3, 160, h * 0.55);
        switch (i) {
          case 0:
            c.drawRect(Rect.fromLTWH(r.center.dx - 30, r.bottom - 70, 60, 70), Paint()..color = colores[0]);
          case 1:
            c.drawRect(Rect.fromLTWH(r.left, r.bottom - 28, r.width, 28), Paint()..color = colores[1]);
          default:
            particulasAire(c, r.deflate(3), t * 5, 12, color: const Color(0xFF1976D2), radio: 4);
        }
        c.drawRect(r, borde);
        const notas = ['conserva su forma', 'toma la forma del fondo', 'ocupa todo el espacio'];
        textoEn(c, notas[i], Offset(cx, h * 0.95), tam: 12, color: Colors.white, fondo: const Color(0xAA37474F));
      }
    }
  }

  @override
  bool shouldRepaint(_PintorTresEstados old) => true;
}
