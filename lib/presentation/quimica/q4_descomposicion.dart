import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../electronica/comun.dart' show ChipEle;
import 'q3_comun.dart';
import 'q4_coccion.dart' show rebanada;

/// Química · Tema 4 · Misión 2: la descomposición de los alimentos (el
/// misterio, la máquina del tiempo, la lupa, el microscopio, los factores,
/// los cambios y el almacén de conservación).

Paint _p(Color c) => Paint()..color = c;

// ===========================================================================
// Dibujos de alimentos que se descomponen (d: 0 fresco … 1 descompuesto)
// ===========================================================================

/// Manchas de moho que aparecen poco a poco.
void moho(Canvas c, Rect r, double u, {int n = 7, Color color = const Color(0xFF7CB342), Color borde = const Color(0xFFE8F5E9)}) {
  if (u <= 0) return;
  for (var k = 0; k < n; k++) {
    final inicio = k / n * 0.7;
    if (u < inicio) continue;
    final v = ((u - inicio) / (1 - inicio)).clamp(0.0, 1.0);
    final fx = ((k * 37 + 11) % 100) / 100, fy = ((k * 53 + 29) % 100) / 100;
    final cen = Offset(r.left + r.width * (0.18 + 0.64 * fx), r.top + r.height * (0.18 + 0.64 * fy));
    final rad = r.shortestSide * (0.05 + 0.12 * v) * (0.7 + (k % 3) * 0.2);
    c.drawCircle(cen, rad * 1.25, _p(borde.withValues(alpha: 0.8)));
    c.drawCircle(cen, rad, _p(color));
    for (var j = 0; j < 5; j++) {
      final a = j * 1.3 + k;
      c.drawCircle(cen + Offset(math.cos(a), math.sin(a)) * rad * 0.55, rad * 0.18, _p(oscurecer(color, 0.25)));
    }
  }
}

/// Líneas onduladas de mal olor.
void malOlor(Canvas c, Offset p, double t, double fuerza) {
  if (fuerza <= 0) return;
  final pincel = Paint()
    ..color = Color.fromRGBO(124, 179, 66, 0.8 * fuerza.clamp(0.0, 1.0))
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3
    ..strokeCap = StrokeCap.round;
  for (var k = 0; k < 3; k++) {
    final x = p.dx - 22 + k * 22.0;
    final sube = (t * 18 + k * 9) % 14;
    final camino = Path()..moveTo(x, p.dy - sube);
    for (var j = 1; j <= 4; j++) {
      camino.quadraticBezierTo(x + (j.isEven ? 7 : -7), p.dy - sube - j * 9 + 4, x, p.dy - sube - j * 9);
    }
    c.drawPath(camino, pincel);
  }
}

void manzana(Canvas c, Offset centro, double tam, double d, {bool cortada = false}) {
  final r = tam / 2;
  final cuerpo = Rect.fromCenter(center: centro, width: tam * (1 - d * 0.08), height: tam * (0.92 - d * 0.1));
  if (cortada) {
    // Media manzana: piel roja y pulpa que se oxida (se pone café)
    c.drawOval(cuerpo, _p(const Color(0xFFC62828)));
    c.drawOval(cuerpo.deflate(tam * 0.06), _p(Color.lerp(const Color(0xFFFFF9C4), const Color(0xFFA1887F), d)!));
    for (final dx in [-1.0, 1.0]) {
      c.drawOval(Rect.fromCenter(center: centro.translate(dx * tam * 0.1, 0), width: tam * 0.07, height: tam * 0.12), _p(const Color(0xFF4E342E)));
    }
    return;
  }
  c.drawOval(cuerpo, _p(Color.lerp(const Color(0xFFE53935), const Color(0xFF795548), d)!));
  c.drawOval(
      Rect.fromCenter(center: centro.translate(-r * 0.35, -r * 0.35), width: r * 0.4, height: r * 0.25), _p(Color.fromRGBO(255, 255, 255, 0.5 * (1 - d))));
  if (d > 0.15) c.drawCircle(centro.translate(r * 0.25, r * 0.15), r * 0.45 * ((d - 0.15) / 0.85), _p(const Color(0xAA5D4037)));
  if (d > 0.4) {
    final arruga = Paint()
      ..color = const Color(0x885D4037)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (var k = 0; k < 3; k++) {
      c.drawArc(Rect.fromCenter(center: centro.translate(-r * 0.3 + k * r * 0.3, r * 0.1), width: r * 0.4, height: r * 0.3), 0.3, 2.4, false, arruga);
    }
  }
  c.drawLine(
      centro.translate(0, -cuerpo.height / 2),
      centro.translate(r * 0.08, -cuerpo.height / 2 - r * 0.3),
      Paint()
        ..color = const Color(0xFF5D4037)
        ..strokeWidth = 4);
  c.drawOval(Rect.fromCenter(center: centro.translate(r * 0.3, -cuerpo.height / 2 - r * 0.2), width: r * 0.45, height: r * 0.2),
      _p(Color.lerp(const Color(0xFF66BB6A), const Color(0xFF8D6E63), d)!));
  moho(c, cuerpo, (d - 0.6) / 0.4, n: 5, color: const Color(0xFFE0E0E0), borde: const Color(0xFFBDBDBD));
}

void platano(Canvas c, Offset centro, double tam, double d) {
  final color = d < 0.5
      ? Color.lerp(const Color(0xFFFFEB3B), const Color(0xFFFFC107), d * 2)!
      : Color.lerp(const Color(0xFFFFC107), const Color(0xFF3E2723), (d - 0.5) * 2)!;
  final arco = Rect.fromCircle(center: centro.translate(0, -tam * 0.55), radius: tam * 0.62);
  c.drawArc(
      arco,
      math.pi * 0.2,
      math.pi * 0.6,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = tam * 0.26
        ..strokeCap = StrokeCap.round);
  for (final a in [math.pi * 0.2, math.pi * 0.8]) {
    c.drawCircle(arco.center + Offset(math.cos(a), math.sin(a)) * tam * 0.62, tam * 0.06, _p(const Color(0xFF4E342E)));
  }
  final manchas = (d * 14).round();
  for (var k = 0; k < manchas; k++) {
    final a = math.pi * (0.25 + 0.5 * ((k * 37 % 100) / 100));
    final off = (k % 3 - 1) * tam * 0.06;
    c.drawCircle(arco.center + Offset(math.cos(a), math.sin(a)) * (tam * 0.62 + off), tam * 0.025 + (k % 2) * tam * 0.015, _p(const Color(0xFF4E342E)));
  }
}

void panMohoso(Canvas c, Offset base, double tam, double d) {
  rebanada(c, base, tam, d * 0.25);
  final r = Rect.fromLTWH(base.dx - tam / 2, base.dy - tam, tam, tam);
  moho(c, r, (d - 0.25) / 0.75, n: 8, color: const Color(0xFF26A69A), borde: const Color(0xFFDCEDC8));
}

void fresa(Canvas c, Offset centro, double tam, double d) {
  final r = tam / 2;
  final cuerpo = Path()
    ..moveTo(centro.dx, centro.dy + r)
    ..cubicTo(centro.dx - r * 1.2, centro.dy + r * 0.2, centro.dx - r, centro.dy - r * 0.8, centro.dx, centro.dy - r * 0.6)
    ..cubicTo(centro.dx + r, centro.dy - r * 0.8, centro.dx + r * 1.2, centro.dy + r * 0.2, centro.dx, centro.dy + r);
  c.drawPath(cuerpo, _p(Color.lerp(const Color(0xFFE53935), const Color(0xFF6D4C41), d)!));
  for (var k = 0; k < 9; k++) {
    c.drawCircle(centro + Offset(((k * 37 % 100) / 100 - 0.5) * r * 1.1, ((k * 53 % 100) / 100 - 0.4) * r * 1.1), 2, _p(const Color(0xFFFFEB3B)));
  }
  for (var k = 0; k < 5; k++) {
    final a = -math.pi / 2 + (k - 2) * 0.5;
    c.drawOval(Rect.fromCenter(center: centro.translate(math.cos(a) * r * 0.35, -r * 0.62 + math.sin(a) * r * 0.1), width: r * 0.5, height: r * 0.18),
        _p(Color.lerp(const Color(0xFF43A047), const Color(0xFF8D6E63), d)!));
  }
  moho(c, Rect.fromCircle(center: centro, radius: r * 0.8), (d - 0.45) / 0.55, n: 6, color: const Color(0xFFEEEEEE), borde: const Color(0xFFBDBDBD));
}

void vasoLeche(Canvas c, Offset base, double tam, double d) {
  final vaso = Rect.fromLTWH(base.dx - tam * 0.3, base.dy - tam, tam * 0.6, tam);
  c.drawRRect(RRect.fromRectAndRadius(vaso, const Radius.circular(6)), _p(const Color(0x66B3E5FC)));
  final liquido = Rect.fromLTWH(vaso.left + 4, vaso.top + tam * 0.2, vaso.width - 8, tam * 0.8 - 4);
  c.drawRRect(RRect.fromRectAndRadius(liquido, const Radius.circular(4)), _p(Color.lerp(Colors.white, const Color(0xFFFFF59D), d * 0.6)!));
  if (d > 0.4) {
    for (var k = 0; k < (d * 10).round(); k++) {
      c.drawCircle(Offset(liquido.left + 6 + (k * 23 % (liquido.width - 12)), liquido.top + 6 + (k * 31 % (liquido.height * 0.6))), 3 + (k % 3).toDouble(),
          _p(const Color(0xFFFFF8E1)));
      c.drawCircle(
          Offset(liquido.left + 6 + (k * 23 % (liquido.width - 12)), liquido.top + 6 + (k * 31 % (liquido.height * 0.6))), 2, _p(const Color(0xFFE0D8B0)));
    }
  }
  c.drawRRect(
      RRect.fromRectAndRadius(vaso, const Radius.circular(6)),
      Paint()
        ..color = const Color(0xFF90A4AE)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5);
}

void lechuga(Canvas c, Offset base, double tam, double d) {
  final color = Color.lerp(const Color(0xFF7CB342), const Color(0xFFBCAA6E), d)!;
  for (var k = 0; k < 5; k++) {
    final ang = (k - 2) * 0.45 * (1 + d * 1.4);
    c.save();
    c.translate(base.dx, base.dy);
    c.rotate(ang);
    c.drawOval(Rect.fromCenter(center: Offset(0, -tam * 0.35 * (1 - d * 0.25)), width: tam * 0.4, height: tam * 0.7 * (1 - d * 0.25)),
        _p(k.isEven ? color : oscurecer(color, 0.1)));
    c.drawLine(
        Offset.zero,
        Offset(0, -tam * 0.55 * (1 - d * 0.25)),
        Paint()
          ..color = aclarar(color, 0.5)
          ..strokeWidth = 2);
    c.restore();
  }
}

/// Dibuja un alimento por su clave.
void alimentoDescompuesto(Canvas c, String clave, Offset centro, double tam, double d) {
  switch (clave) {
    case 'manzana':
      manzana(c, centro, tam, d);
    case 'manzana_cortada':
      manzana(c, centro, tam, d, cortada: true);
    case 'platano':
      platano(c, centro, tam, d);
    case 'pan':
      panMohoso(c, centro.translate(0, tam / 2), tam, d);
    case 'fresa':
      fresa(c, centro, tam, d);
    case 'leche':
      vasoLeche(c, centro.translate(0, tam / 2), tam, d);
    case 'lechuga':
      lechuga(c, centro.translate(0, tam * 0.3), tam, d);
  }
}

// ===========================================================================
// Paso 1: El misterio de los alimentos descompuestos
// ===========================================================================

const etapasDias = [0, 3, 7, 14];

class SospechosoMisterio {
  const SospechosoMisterio(this.clave, this.nombre, this.emoji, this.pistas);
  final String clave, nombre, emoji;
  final List<String> pistas;
}

const sospechososMisterio = [
  SospechosoMisterio('manzana', 'Manzana', '🍎', [
    'Día 0: roja, firme y brillante.',
    'Día 3: le salió una mancha café.',
    'Día 7: está blanda y arrugada.',
    'Día 14: tiene manchas blancas (moho) y huele mal.',
  ]),
  SospechosoMisterio('platano', 'Plátano', '🍌', [
    'Día 0: amarillo y firme.',
    'Día 3: le salieron puntitos cafés.',
    'Día 7: está muy blando y casi café.',
    'Día 14: está negro, aguado y huele muy fuerte.',
  ]),
  SospechosoMisterio('pan', 'Pan', '🍞', [
    'Día 0: suave y esponjoso.',
    'Día 3: se ve igual, pero un poco duro.',
    'Día 7: aparecieron manchas verdes.',
    'Día 14: el moho verde lo cubre casi todo.',
  ]),
];

const cartaMisterio =
    '¡Explorador, necesito tu ayuda! Hace unos días guardé algunas frutas y un pedazo de pan, pero hoy descubrí que tienen manchas y han cambiado de apariencia. ¿Qué les habrá sucedido? ¿Será el calor, la humedad o algún organismo diminuto? ¡Investiguemos juntos este misterio!';

class MisterioDescomposicion extends StatefulWidget {
  const MisterioDescomposicion({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<MisterioDescomposicion> createState() => MisterioDescomposicionState();
}

class MisterioDescomposicionState extends State<MisterioDescomposicion> {
  bool carta = true;
  int sel = 0, etapa = 0;
  final vistos = <String>{};
  int? respuesta;
  bool _fin = false;

  bool get investigado => vistos.length == sospechososMisterio.length * etapasDias.length;

  void empezar() => setState(() {
        carta = false;
        vistos.add('0:0');
      });

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      etapa = 0;
      vistos.add('$i:0');
    });
  }

  void verEtapa(int e) {
    HapticFeedback.selectionClick();
    setState(() {
      etapa = e;
      vistos.add('$sel:$e');
    });
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Misterio resuelto!',
        mensaje: 'Los alimentos se estaban descomponiendo: con el paso de los días cambian su color, textura y olor, y les sale moho.');
  }

  @override
  Widget build(BuildContext context) {
    final s = sospechososMisterio[sel];
    return marcoQ3(
      seccion: '1. El misterio',
      titulo: 'El misterio de los alimentos descompuestos',
      color: widget.color,
      zati: carta
          ? 'Lee la carta y presiona «¡Investiguemos!».'
          : investigado
              ? '¡Ya revisaste todo! ¿Qué crees que les pasó? Responde en tu libreta.'
              : '${s.emoji} ${s.pistas[etapa]} Revisa cada alimento en todos los días.',
      tituloPanel: 'Libreta de pistas (${vistos.length}/12)',
      icono: Icons.search_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < sospechososMisterio.length; i++)
          filaResultado(sospechososMisterio[i].emoji, sospechososMisterio[i].nombre,
              '${List.generate(4, (e) => vistos.contains('$i:$e')).where((v) => v).length}/4 días', widget.color),
        if (investigado)
          PreguntaQ3(
            titulo: '¿Qué les pasó a los alimentos?',
            opciones: const ['Se están descomponiendo', 'Alguien los pintó', 'Se cocinaron solos'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Stack(children: [
        Positioned.fill(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMisterio(sel, etapa, t, carta)))),
        if (carta)
          Center(
            child: Container(
              width: 430,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFDE7),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFBCAAA4), width: 3),
                boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('✉️ Una carta para ti', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 20, color: Color(0xFF5D4037))),
                const SizedBox(height: 6),
                const Text(cartaMisterio, style: TextStyle(fontSize: 14, height: 1.3, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                BotonJuego(texto: '¡Investiguemos!', icono: Icons.search_rounded, color: const Color(0xFF2DB84C), onTap: empezar),
              ]),
            ),
          ),
      ]),
      abajo: carta
          ? null
          : Wrap(children: [
              for (var i = 0; i < sospechososMisterio.length; i++)
                botonAccion(
                    '${sospechososMisterio[i].emoji} ${sospechososMisterio[i].nombre}', i == sel ? widget.color : const Color(0xFF8D6E63), () => elegir(i)),
              for (var e = 0; e < etapasDias.length; e++)
                botonAccion('📅 Día ${etapasDias[e]}', e == etapa ? const Color(0xFF5E35B1) : const Color(0xFF9575CD), () => verEtapa(e),
                    parpadea: !vistos.contains('$sel:$e')),
            ]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorMisterio extends CustomPainter {
  _PintorMisterio(this.sel, this.etapa, this.t, this.carta);
  final int sel, etapa;
  final double t;
  final bool carta;
  @override
  void paint(Canvas c, Size s) {
    cocina(c, s);
    final d = etapasDias[etapa] / 14;
    // Plato
    c.drawOval(Rect.fromCenter(center: const Offset(250, 262), width: 300, height: 60), _p(const Color(0xFFECEFF1)));
    c.drawOval(Rect.fromCenter(center: const Offset(250, 258), width: 240, height: 40), _p(Colors.white));
    if (!carta) {
      final clave = sospechososMisterio[sel].clave;
      alimentoDescompuesto(c, clave, Offset(250, clave == 'platano' ? 220 : 180), 150, d);
      malOlor(c, const Offset(250, 90), t, (d - 0.4) * 2);
      // Calendario
      final cal = const Rect.fromLTWH(460, 40, 110, 110);
      c.drawRRect(RRect.fromRectAndRadius(cal, const Radius.circular(10)), _p(Colors.white));
      c.drawRRect(
          RRect.fromRectAndCorners(Rect.fromLTWH(cal.left, cal.top, cal.width, 30), topLeft: const Radius.circular(10), topRight: const Radius.circular(10)),
          _p(const Color(0xFFE53935)));
      textoEn(c, 'DÍA', Offset(cal.center.dx, cal.top + 15), tam: 14, color: Colors.white);
      textoEn(c, '${etapasDias[etapa]}', Offset(cal.center.dx, cal.top + 70), tam: 38, color: const Color(0xFF37474F));
      // Lupa decorativa
      dibujarEmoji(c, '🔎', const Offset(520, 230), 46);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 2: ¿Qué es la descomposición? La máquina del tiempo
// ===========================================================================

const alimentosTiempo = [('manzana', 'Manzana', '🍎'), ('platano', 'Plátano', '🍌'), ('pan', 'Pan', '🍞'), ('fresa', 'Fresa', '🍓')];

class MaquinaTiempo extends StatefulWidget {
  const MaquinaTiempo({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<MaquinaTiempo> createState() => MaquinaTiempoState();
}

class MaquinaTiempoState extends State<MaquinaTiempo> with SingleTickerProviderStateMixin {
  int sel = 0;
  late final AnimationController dias = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..addListener(_cambio);
  final completos = <int>{};
  bool _fin = false;

  double get dia => dias.value * 14;
  bool get listo => completos.length >= 2;

  void _cambio() {
    if (dias.value >= 0.999) completos.add(sel);
    setState(() {});
  }

  @override
  void dispose() {
    dias.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (dias.isAnimating) return;
    setState(() => sel = i);
    dias.value = 0;
  }

  Future<void> adelantar(int n) async {
    HapticFeedback.lightImpact();
    final meta = math.min(14, (dia.round() + n)).toDouble();
    await dias.animateTo(meta / 14, duration: Duration(milliseconds: 250 * n.clamp(1, 7) + 300));
  }

  void regresar() => dias.animateTo(0, duration: const Duration(milliseconds: 700));

  String get explicacion {
    final d = dia;
    if (d < 1) return 'Este alimento está fresco. Usa la máquina del tiempo para adelantar los días.';
    if (d < 5) return 'Día ${d.round()}: los cambios empiezan despacio. El color comienza a cambiar.';
    if (d < 9) return 'Día ${d.round()}: el alimento se ablanda y empieza a oler distinto. Se está descomponiendo.';
    return 'Día ${d.round()}: tiene moho y huele mal. La DESCOMPOSICIÓN es el proceso en el que un alimento cambia y se echa a perder. ¡Ya no se debe comer!';
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Viajaste en el tiempo!',
        mensaje:
            'La descomposición es el proceso en el que un alimento cambia poco a poco y se echa a perder: cambian su color, su textura y su olor, y pueden aparecer mohos.');
  }

  @override
  Widget build(BuildContext context) {
    final d = dia;
    return marcoQ3(
      seccion: '2. ¿Qué es?',
      titulo: '¿Qué es la descomposición?',
      color: widget.color,
      zati: listo ? 'La descomposición es un cambio permanente: el alimento ya no regresa a como era. ¡Presiona Terminar!' : explicacion,
      tituloPanel: 'Cambios observados',
      icono: Icons.visibility_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        filaResultado('🎨', 'Color', d >= 3 ? 'Cambia' : '—', widget.color),
        filaResultado('✋', 'Textura', d >= 6 ? 'Blanda' : '—', widget.color),
        filaResultado('👃', 'Olor', d >= 8 ? 'Feo' : '—', widget.color),
        filaResultado('🍄', 'Moho', d >= 10 ? 'Aparece' : '—', widget.color),
        const Divider(),
        Text('Alimentos que llegaron al día 14: ${completos.length}/2', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMaquina(alimentosTiempo[sel].$1, d / 14, dias.isAnimating, t), size: Size.infinite)),
      abajo: Wrap(children: [
        for (var i = 0; i < alimentosTiempo.length; i++)
          botonAccion('${alimentosTiempo[i].$3}${completos.contains(i) ? '✅' : ''}', i == sel ? widget.color : const Color(0xFF8D6E63), () => elegir(i)),
        botonAccion('⏩ +1 día', const Color(0xFF5E35B1), dias.isAnimating || d >= 13.99 ? null : () => adelantar(1), parpadea: d < 1),
        botonAccion('⏩ +7 días', const Color(0xFF5E35B1), dias.isAnimating || d >= 13.99 ? null : () => adelantar(7)),
        botonAccion('⏪ Día 0', const Color(0xFF00897B), dias.isAnimating || d < 0.5 ? null : regresar),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorMaquina extends CustomPainter {
  _PintorMaquina(this.clave, this.u, this.girando, this.t);
  final String clave;
  final double u, t;
  final bool girando;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, _p(const Color(0xFF1A237E)));
    for (var k = 0; k < 30; k++) {
      c.drawCircle(Offset((k * 97 % 608).toDouble(), (k * 53 % 350).toDouble()), 1.5, _p(const Color(0x88FFFFFF)));
    }
    // Base de la máquina
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(110, 270, 280, 60), const Radius.circular(14)), _p(const Color(0xFF546E7A)));
    for (var k = 0; k < 5; k++) {
      c.drawCircle(Offset(140 + k * 55.0, 300), 7, _p(girando && (t * 6 + k).floor().isEven ? const Color(0xFFFFEB3B) : const Color(0xFF263238)));
    }
    // Cápsula de vidrio
    const domo = Rect.fromLTWH(140, 40, 220, 236);
    c.drawRRect(RRect.fromRectAndCorners(domo, topLeft: const Radius.circular(110), topRight: const Radius.circular(110)), _p(const Color(0x334FC3F7)));
    if (girando) {
      for (var k = 0; k < 6; k++) {
        final a = t * 5 + k;
        c.drawCircle(domo.center + Offset(math.cos(a) * 90, math.sin(a) * 90), 4, _p(const Color(0xAA80DEEA)));
      }
    }
    alimentoDescompuesto(c, clave, Offset(250, clave == 'platano' ? 230 : 190), 130, u);
    malOlor(c, const Offset(250, 95), t, (u - 0.55) * 2);
    c.drawRRect(
        RRect.fromRectAndCorners(domo, topLeft: const Radius.circular(110), topRight: const Radius.circular(110)),
        Paint()
          ..color = const Color(0xFF80DEEA)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    // Reloj de la máquina
    const centro = Offset(495, 120);
    c.drawCircle(centro, 72, _p(const Color(0xFFFFF8E1)));
    c.drawCircle(
        centro,
        72,
        Paint()
          ..color = const Color(0xFFFFB300)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8);
    for (var k = 0; k < 12; k++) {
      final a = k * math.pi / 6;
      c.drawLine(
          centro + Offset(math.cos(a), math.sin(a)) * 58,
          centro + Offset(math.cos(a), math.sin(a)) * 66,
          Paint()
            ..color = const Color(0xFF5D4037)
            ..strokeWidth = 3);
    }
    final ah = -math.pi / 2 + u * 14 * math.pi * 2;
    c.drawLine(
        centro,
        centro + Offset(math.cos(ah), math.sin(ah)) * 50,
        Paint()
          ..color = const Color(0xFFE53935)
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round);
    c.drawLine(
        centro,
        centro + Offset(math.cos(ah / 14), math.sin(ah / 14)) * 34,
        Paint()
          ..color = const Color(0xFF37474F)
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round);
    textoEn(c, 'Día ${(u * 14).round()}', const Offset(495, 225), tam: 24, color: Colors.white, fondo: const Color(0xFF5E35B1));
    // Engranes
    for (final (p, r, dir) in const [(Offset(440, 300), 26.0, 1.0), (Offset(486, 290), 18.0, -1.0)]) {
      c.save();
      c.translate(p.dx, p.dy);
      c.rotate((girando ? t * 3 : 0) * dir);
      for (var k = 0; k < 8; k++) {
        c.save();
        c.rotate(k * math.pi / 4);
        c.drawRect(Rect.fromCenter(center: Offset(r, 0), width: 10, height: 8), _p(const Color(0xFF90A4AE)));
        c.restore();
      }
      c.drawCircle(Offset.zero, r, _p(const Color(0xFF90A4AE)));
      c.drawCircle(Offset.zero, r * 0.35, _p(const Color(0xFF37474F)));
      c.restore();
    }
    textoEn(c, '⏳ Máquina del tiempo', const Offset(250, 20), tam: 15, color: Colors.white, fondo: const Color(0xFF5E35B1));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 3: ¿Por qué se descomponen? La lupa científica
// ===========================================================================

class ProcesoAlimento {
  const ProcesoAlimento(this.clave, this.nombre, this.proceso, this.emoji, this.explicacion, this.pos);
  final String clave, nombre, proceso, emoji, explicacion;
  final Offset pos;
}

const procesosAlimentos = [
  ProcesoAlimento('manzana_cortada', 'Manzana cortada', 'Oxidación', '💨',
      'El oxígeno del aire reacciona con la manzana cortada y la pone café. Es una reacción química.', Offset(90, 250)),
  ProcesoAlimento('platano', 'Plátano', 'Enzimas', '✂️',
      'El plátano tiene sustancias propias llamadas enzimas que siguen trabajando: lo ablandan y lo ponen negro.', Offset(230, 250)),
  ProcesoAlimento('pan', 'Pan húmedo', 'Humedad y mohos', '💧', 'Con la humedad, las esporas de moho que flotan en el aire germinan y crecen sobre el pan.',
      Offset(370, 250)),
  ProcesoAlimento('leche', 'Leche fuera del refri', 'Bacterias', '🦠', 'Con el calor, las bacterias se multiplican muy rápido: la leche se agria y se corta.',
      Offset(510, 250)),
];

class LupaProcesos extends StatefulWidget {
  const LupaProcesos({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<LupaProcesos> createState() => LupaProcesosState();
}

class LupaProcesosState extends State<LupaProcesos> {
  Offset lupa = const Offset(300, 110);
  int? viendo;
  final descubiertos = <int>{};
  bool _fin = false;

  bool get listo => descubiertos.length == procesosAlimentos.length;

  void mover(Offset p) {
    final q = Offset(p.dx.clamp(40.0, 568.0), p.dy.clamp(40.0, 310.0));
    int? cerca;
    for (var i = 0; i < procesosAlimentos.length; i++) {
      if ((q - procesosAlimentos[i].pos.translate(0, -30)).distance < 48) cerca = i;
    }
    if (cerca != null && !descubiertos.contains(cerca)) HapticFeedback.mediumImpact();
    setState(() {
      lupa = q;
      viendo = cerca;
      if (cerca != null) descubiertos.add(cerca);
    });
  }

  void examinar(int i) => mover(procesosAlimentos[i].pos.translate(0, -30));

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Descubriste las causas!',
        mensaje:
            'Los alimentos se descomponen por los microorganismos (bacterias y mohos), por el oxígeno del aire (oxidación) y por sus propias enzimas. El calor y la humedad lo aceleran.');
  }

  @override
  Widget build(BuildContext context) {
    final v = viendo;
    return marcoQ3(
      seccion: '3. ¿Por qué?',
      titulo: '¿Por qué se descomponen los alimentos?',
      color: widget.color,
      zati: v != null
          ? '${procesosAlimentos[v].emoji} ${procesosAlimentos[v].proceso}: ${procesosAlimentos[v].explicacion}'
          : listo
              ? '¡Encontraste los 4 procesos! Microorganismos, oxígeno y enzimas descomponen los alimentos.'
              : 'Arrastra la lupa científica sobre cada alimento para descubrir qué está pasando dentro.',
      tituloPanel: 'Procesos (${descubiertos.length}/4)',
      icono: Icons.search_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < procesosAlimentos.length; i++)
          GestureDetector(
            onTap: () => examinar(i),
            child: filaResultado(descubiertos.contains(i) ? procesosAlimentos[i].emoji : '❔', procesosAlimentos[i].nombre,
                descubiertos.contains(i) ? procesosAlimentos[i].proceso : '?', widget.color),
          ),
      ]),
      centro: GestureDetector(
        onPanStart: (d) => mover(d.localPosition),
        onPanUpdate: (d) => mover(d.localPosition),
        onTapUp: (d) => mover(d.localPosition),
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorLupa(this, t), size: Size.infinite)),
      ),
      alTerminar: listo ? terminar : null,
    );
  }
}

void _dibujarProceso(Canvas c, String clave, Offset centro, double r, double t) {
  switch (clave) {
    case 'manzana_cortada':
      c.drawCircle(centro, r, _p(const Color(0xFFD7CCC8)));
      c.drawRect(Rect.fromLTWH(centro.dx - r, centro.dy + r * 0.3, r * 2, r), _p(const Color(0xFF8D6E63)));
      for (var k = 0; k < 6; k++) {
        final y = centro.dy - r * 0.8 + ((t * 40 + k * 23) % (r * 1.1));
        final x = centro.dx - r * 0.7 + k * r * 0.28;
        c.drawCircle(Offset(x - 5, y), 6, _p(const Color(0xFFE53935)));
        c.drawCircle(Offset(x + 5, y), 6, _p(const Color(0xFFE53935)));
      }
      textoEn(c, 'O₂', centro.translate(0, -r * 0.55), tam: 14, color: Colors.white, fondo: const Color(0xFFC62828));
    case 'platano':
      c.drawCircle(centro, r, _p(const Color(0xFFFFF59D)));
      for (var k = 0; k < 4; k++) {
        final y = centro.dy - r * 0.5 + k * r * 0.33;
        for (var j = 0; j < 6; j++) {
          final x = centro.dx - r * 0.75 + j * r * 0.3;
          final cortado = (j + k + (t * 2).floor()) % 4 == 0;
          if (!cortado) c.drawCircle(Offset(x, y), 6, _p(const Color(0xFFFFB300)));
        }
      }
      for (var k = 0; k < 2; k++) {
        final a = t * 2 + k * math.pi;
        final p = centro + Offset(math.cos(a) * r * 0.5, math.sin(a) * r * 0.4);
        c.drawArc(Rect.fromCircle(center: p, radius: 11), 0.5 + math.sin(t * 10).abs() * 0.3, 5.3, true, _p(const Color(0xFF7E57C2)));
      }
    case 'pan':
      c.drawCircle(centro, r, _p(const Color(0xFFFFE0B2)));
      for (var k = 0; k < 5; k++) {
        c.drawCircle(centro + Offset(math.cos(k * 1.3) * r * 0.6, math.sin(k * 1.9) * r * 0.5), 5, _p(const Color(0xFF4FC3F7)));
      }
      final g = (t * 0.3) % 1;
      final hifa = Paint()
        ..color = const Color(0xFF26A69A)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;
      for (var k = 0; k < 7; k++) {
        final a = k * 0.9;
        final fin = centro + Offset(math.cos(a), math.sin(a)) * r * 0.85 * g;
        c.drawLine(centro, fin, hifa);
        if (g > 0.6) c.drawCircle(fin, 5, _p(const Color(0xFF004D40)));
      }
    case 'leche':
      c.drawCircle(centro, r, _p(const Color(0xFFFFFDE7)));
      final n = 2 << ((t * 0.8) % 4).floor();
      for (var k = 0; k < n; k++) {
        final p = centro + Offset(((k * 37 % 100) / 100 - 0.5) * r * 1.4, ((k * 61 % 100) / 100 - 0.5) * r * 1.4);
        c.save();
        c.translate(p.dx, p.dy);
        c.rotate(k * 0.7 + t * 0.5);
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: 18, height: 8), const Radius.circular(4)), _p(const Color(0xFF8BC34A)));
        c.restore();
      }
  }
}

class _PintorLupa extends CustomPainter {
  _PintorLupa(this.s, this.t);
  final LupaProcesosState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    cocina(c, z);
    for (var i = 0; i < procesosAlimentos.length; i++) {
      final p = procesosAlimentos[i];
      c.drawOval(Rect.fromCenter(center: p.pos.translate(0, 18), width: 110, height: 24), _p(const Color(0xFFECEFF1)));
      alimentoDescompuesto(c, p.clave, p.pos.translate(0, p.clave == 'platano' ? 8 : -30), 80, p.clave == 'manzana_cortada' ? 0.6 : 0.5);
      textoEn(c, s.descubiertos.contains(i) ? '${p.emoji} ${p.proceso}' : p.nombre, p.pos.translate(0, 42),
          tam: 11.5, color: Colors.white, fondo: s.descubiertos.contains(i) ? const Color(0xFF558B2F) : const Color(0xCC5D4037));
    }
    // Lupa
    final l = s.lupa;
    final v = s.viendo;
    c.drawLine(
        l + const Offset(40, 40),
        l + const Offset(78, 78),
        Paint()
          ..color = const Color(0xFF5D4037)
          ..strokeWidth = 14
          ..strokeCap = StrokeCap.round);
    c.drawCircle(l, 56, _p(Colors.white));
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: l, radius: 52)));
    if (v != null) {
      _dibujarProceso(c, procesosAlimentos[v].clave, l, 52, t);
    } else {
      c.drawCircle(l, 52, _p(const Color(0x334FC3F7)));
    }
    c.restore();
    c.drawCircle(
        l,
        56,
        Paint()
          ..color = const Color(0xFF5E35B1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7);
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 4: Los microorganismos (microscopio virtual)
// ===========================================================================

class MuestraMicro {
  const MuestraMicro(this.clave, this.muestra, this.emoji, this.organismo, this.explicacion);
  final String clave, muestra, emoji, organismo, explicacion;
}

const muestrasMicro = [
  MuestraMicro('pan', 'Pan con moho', '🍞', 'Mohos',
      'Los MOHOS son hongos: crecen como hilitos (hifas) y forman bolitas llenas de esporas. Por eso vemos manchas verdes o negras.'),
  MuestraMicro('leche', 'Leche agria', '🥛', 'Bacterias',
      'Las BACTERIAS son seres de una sola célula. Se dividen en dos una y otra vez: ¡en pocas horas pueden ser millones!'),
  MuestraMicro('jugo', 'Jugo fermentado', '🧃', 'Levaduras',
      'Las LEVADURAS son hongos de una sola célula. Crecen formando "brotes" y producen burbujas de gas: el jugo se fermenta.'),
];

class MicroscopioVirtual extends StatefulWidget {
  const MicroscopioVirtual({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<MicroscopioVirtual> createState() => MicroscopioVirtualState();
}

class MicroscopioVirtualState extends State<MicroscopioVirtual> {
  int sel = 0;
  double zoom = 0;
  final vistos = <int>{};
  bool _fin = false;

  bool get listo => vistos.length == muestrasMicro.length;
  String get aumento => zoom < 0.34 ? 'x10' : (zoom < 0.95 ? 'x100' : 'x400');

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      zoom = 0;
    });
  }

  void acercar(double v) => setState(() {
        zoom = v;
        if (v >= 0.95) vistos.add(sel);
      });

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Viste a los microorganismos!',
        mensaje:
            'Bacterias, mohos y levaduras son seres tan pequeños que solo se ven con microscopio. Se alimentan de la comida y la descomponen. ¡Pero no todos son malos: las levaduras hacen el pan y algunas bacterias hacen el yogur!');
  }

  @override
  Widget build(BuildContext context) {
    final m = muestrasMicro[sel];
    return marcoQ3(
      seccion: '4. Microorganismos',
      titulo: 'Los microorganismos y su participación',
      color: widget.color,
      zati: zoom >= 0.95
          ? m.explicacion
          : listo
              ? '¡No todos los microorganismos son malos! Las levaduras inflan el pan y algunas bacterias hacen el yogur.'
              : '${m.emoji} ${m.muestra}: mueve la perilla del microscopio hasta x400 para ver qué vive ahí.',
      tituloPanel: 'Microorganismos (${vistos.length}/3)',
      icono: Icons.biotech_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < muestrasMicro.length; i++)
          GestureDetector(
            onTap: () => elegir(i),
            child: filaResultado(muestrasMicro[i].emoji, '${muestrasMicro[i].muestra}${i == sel ? ' 👈' : ''}',
                vistos.contains(i) ? muestrasMicro[i].organismo : '?', widget.color),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMicro(m.clave, zoom, t), size: Size.infinite)),
      abajo: Row(children: [
        for (var i = 0; i < muestrasMicro.length; i++) botonAccion(muestrasMicro[i].emoji, i == sel ? widget.color : const Color(0xFF8D6E63), () => elegir(i)),
        Text('🔬 $aumento', style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
        Expanded(child: Slider(key: const ValueKey('perilla_zoom'), value: zoom, activeColor: const Color(0xFF5E35B1), onChanged: acercar)),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorMicro extends CustomPainter {
  _PintorMicro(this.clave, this.zoom, this.t);
  final String clave;
  final double zoom, t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, _p(const Color(0xFFE8EAF6)));
    // Microscopio
    final metal = _p(const Color(0xFF455A64));
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(40, 300, 150, 24), const Radius.circular(8)), metal);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(140, 120, 26, 184), const Radius.circular(8)), metal);
    c.drawRect(const Rect.fromLTWH(60, 230, 110, 10), metal);
    c.save();
    c.translate(110, 150);
    c.rotate(-0.35);
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(-18, -110, 36, 140), const Radius.circular(8)), _p(const Color(0xFF607D8B)));
    c.drawRect(const Rect.fromLTWH(-10, 30, 20, 30 - 0.0), _p(const Color(0xFF263238)));
    c.restore();
    c.drawCircle(const Offset(160, 220), 14 + zoom * 4, _p(const Color(0xFF7E57C2)));
    // Portaobjetos con la muestra
    c.drawRect(const Rect.fromLTWH(70, 222, 90, 8), _p(const Color(0xAAB3E5FC)));
    // Vista
    const centro = Offset(420, 175);
    const r = 150.0;
    c.drawCircle(centro, r + 8, _p(const Color(0xFF263238)));
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: centro, radius: r)));
    final fondo = switch (clave) { 'pan' => const Color(0xFFFFE0B2), 'leche' => const Color(0xFFFFFDE7), _ => const Color(0xFFFFE082) };
    c.drawCircle(centro, r, _p(fondo));
    if (zoom < 0.34) {
      // Superficie del alimento
      if (clave == 'pan') moho(c, Rect.fromCircle(center: centro, radius: r), 0.8, n: 6, color: const Color(0xFF26A69A));
      if (clave == 'leche') {
        for (var k = 0; k < 12; k++) {
          c.drawCircle(centro + Offset(((k * 37 % 100) / 100 - 0.5) * 200, ((k * 61 % 100) / 100 - 0.5) * 200), 10, _p(const Color(0xFFFFF59D)));
        }
      }
      if (clave == 'jugo') {
        for (var k = 0; k < 10; k++) {
          c.drawCircle(centro + Offset(((k * 37 % 100) / 100 - 0.5) * 220, 120 - ((t * 40 + k * 30) % 240)), 6, _p(const Color(0x88FFFFFF)));
        }
      }
    } else {
      final nitido = ((zoom - 0.34) / 0.61).clamp(0.0, 1.0);
      final g = (t * 0.18) % 1;
      final escala = 0.4 + nitido * 0.6;
      c.save();
      c.translate(centro.dx, centro.dy);
      c.scale(escala);
      _organismos(c, clave, r / escala, g, t, nitido);
      c.restore();
      if (nitido >= 1) textoEn(c, '🌱 Creciendo…', centro.translate(0, r - 24), tam: 12, color: Colors.white, fondo: const Color(0xCC2E7D32));
    }
    c.restore();
    textoEn(c, '🔬 $_aumento', centro.translate(-r + 30, -r + 14), tam: 14, color: Colors.white, fondo: const Color(0xFF5E35B1));
  }

  String get _aumento => zoom < 0.34 ? 'x10' : (zoom < 0.95 ? 'x100' : 'x400');

  void _organismos(Canvas c, String clave, double r, double g, double t, double nitido) {
    final a = (0.35 + 0.65 * nitido);
    switch (clave) {
      case 'leche':
        final n = math.min(64, 4 * math.pow(2, (g * 4).floor()).toInt());
        for (var k = 0; k < n; k++) {
          final p = Offset(((k * 37 % 100) / 100 - 0.5) * r * 1.7, ((k * 61 % 100) / 100 - 0.5) * r * 1.7);
          c.save();
          c.translate(p.dx + math.sin(t + k) * 3, p.dy + math.cos(t * 1.2 + k) * 3);
          c.rotate(k * 0.9);
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: 30, height: 12), const Radius.circular(6)),
              _p(Color.fromRGBO(124, 179, 66, a)));
          c.drawLine(
              const Offset(0, -6),
              const Offset(0, 6),
              Paint()
                ..color = Color.fromRGBO(51, 105, 30, a * ((t * 2 + k) % 2 > 1 ? 1 : 0))
                ..strokeWidth = 2);
          c.restore();
        }
      case 'pan':
        final hifa = Paint()
          ..color = Color.fromRGBO(38, 166, 154, a)
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        for (var k = 0; k < 9; k++) {
          final ang = k * 0.7;
          final largo = r * 0.95 * (0.2 + 0.8 * g);
          final fin = Offset(math.cos(ang), math.sin(ang)) * largo;
          c.drawPath(
              Path()
                ..moveTo(0, 0)
                ..quadraticBezierTo(fin.dx * 0.5 + math.sin(ang) * 20, fin.dy * 0.5 - math.cos(ang) * 20, fin.dx, fin.dy),
              hifa);
          c.drawLine(fin * 0.6, fin * 0.6 + Offset(math.cos(ang + 0.8), math.sin(ang + 0.8)) * largo * 0.3, hifa);
          if (g > 0.5) {
            c.drawCircle(fin, 10 * ((g - 0.5) * 2), _p(Color.fromRGBO(0, 77, 64, a)));
            for (var j = 0; j < 4; j++) {
              c.drawCircle(fin + Offset(math.cos(j * 1.6 + t), math.sin(j * 1.6 + t)) * 16 * g, 2.5, _p(Color.fromRGBO(0, 77, 64, a * 0.7)));
            }
          }
        }
      case 'jugo':
        final n = 5 + (g * 12).floor();
        for (var k = 0; k < n; k++) {
          final p = Offset(((k * 37 % 100) / 100 - 0.5) * r * 1.5, ((k * 61 % 100) / 100 - 0.5) * r * 1.5);
          c.drawOval(Rect.fromCenter(center: p, width: 30, height: 24), _p(Color.fromRGBO(255, 248, 225, a)));
          c.drawOval(
              Rect.fromCenter(center: p, width: 30, height: 24),
              Paint()
                ..color = Color.fromRGBO(161, 136, 127, a)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2);
          final brote = ((g * 12) - k).clamp(0.0, 1.0);
          if (brote > 0) c.drawOval(Rect.fromCenter(center: p.translate(17, -9), width: 14 * brote, height: 11 * brote), _p(Color.fromRGBO(255, 236, 179, a)));
        }
        for (var k = 0; k < 10; k++) {
          c.drawCircle(
              Offset(((k * 41 % 100) / 100 - 0.5) * r * 1.6, r - ((t * 60 + k * 37) % (r * 2))),
              5,
              Paint()
                ..color = Color.fromRGBO(255, 255, 255, a * 0.9)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2);
        }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 5: Factores que influyen en la descomposición
// ===========================================================================

class AlimentoCarrera {
  const AlimentoCarrera(this.emoji, this.nombre, this.rapidez);
  final String emoji, nombre;

  /// Cuánto se descompone por día a temperatura ambiente con humedad.
  final double rapidez;
}

const alimentosCarrera = [
  AlimentoCarrera('🐟', 'Pescado', 0.14),
  AlimentoCarrera('🥛', 'Leche', 0.11),
  AlimentoCarrera('🍓', 'Fresa', 0.08),
  AlimentoCarrera('🍞', 'Pan', 0.06),
  AlimentoCarrera('🍎', 'Manzana', 0.03),
  AlimentoCarrera('🍚', 'Arroz seco', 0.005),
];

class FactoresDescomposicion extends StatefulWidget {
  const FactoresDescomposicion({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<FactoresDescomposicion> createState() => FactoresDescomposicionState();
}

class FactoresDescomposicionState extends State<FactoresDescomposicion> with SingleTickerProviderStateMixin {
  /// 0 = refrigerador, 1 = ambiente, 2 = calor.
  int temperatura = 1;
  bool humedo = true;
  late final AnimationController dias = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..addListener(() => setState(() {}));
  final probadas = <int>{};
  int? respuesta;
  bool _fin = false;

  static const nombresTemp = ['❄️ Refri (4 °C)', '🏠 Ambiente (22 °C)', '☀️ Calor (35 °C)'];

  bool get listo => probadas.containsAll(const [0, 1, 2]) && respuesta == 0;

  double get factor => [0.15, 1.0, 1.8][temperatura] * (humedo ? 1.0 : 0.55);

  /// Frescura de 1 (fresco) a 0 (echado a perder).
  double frescura(int i, [double? diasTranscurridos]) => (1 - alimentosCarrera[i].rapidez * factor * (diasTranscurridos ?? dias.value * 10)).clamp(0.0, 1.0);

  Future<void> pasarDias() async {
    HapticFeedback.lightImpact();
    await dias.forward(from: 0);
    if (mounted) setState(() => probadas.add(temperatura));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡No todos se descomponen igual!',
        mensaje:
            'Los alimentos con mucha agua y nutrientes (pescado, leche, fresas) se descomponen rápido; los secos (arroz, frijol) duran mucho. El calor y la humedad aceleran la descomposición y el frío la hace más lenta.');
  }

  @override
  Widget build(BuildContext context) {
    final corriendo = dias.isAnimating;
    final zati = corriendo
        ? 'Pasan los días… ¡observa qué alimento se echa a perder primero!'
        : probadas.isEmpty
            ? 'Elige la temperatura y la humedad, y presiona «Pasar 10 días». ¿Todos los alimentos se echarán a perder al mismo tiempo?'
            : respuesta != 0
                ? 'Mira las barras: no todos se descompusieron igual. Responde la pregunta.'
                : !probadas.containsAll(const [0, 1, 2])
                    ? 'Ahora prueba con las otras temperaturas: ${[
                        for (var k = 0; k < 3; k++)
                          if (!probadas.contains(k)) nombresTemp[k]
                      ].join(' y ')}.'
                    : '¡Muy bien! El calor y la humedad aceleran la descomposición; el frío la frena.';
    return marcoQ3(
      seccion: '5. Factores',
      titulo: 'Factores que influyen en la descomposición',
      color: widget.color,
      zati: zati,
      tituloPanel: 'Condiciones',
      icono: Icons.tune_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(spacing: 4, runSpacing: 4, children: [
          for (var k = 0; k < 3; k++)
            ChipEle(
                texto: '${nombresTemp[k]}${probadas.contains(k) ? ' ✅' : ''}',
                activo: temperatura == k,
                color: [const Color(0xFF0288D1), const Color(0xFF7CB342), const Color(0xFFE64A19)][k],
                onTap: () {
                  if (!corriendo) setState(() => temperatura = k);
                }),
          ChipEle(texto: humedo ? '💧 Húmedo' : '🌵 Seco', activo: humedo, color: const Color(0xFF00897B), onTap: () => setState(() => humedo = !humedo)),
        ]),
        const SizedBox(height: 6),
        if (probadas.isNotEmpty && !corriendo)
          PreguntaQ3(
            titulo: '¿Cuál se echa a perder primero?',
            opciones: const ['Pescado', 'Arroz seco', 'Manzana'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCarrera(this, t), size: Size.infinite)),
      abajo: Wrap(children: [botonAccion('⏩ Pasar 10 días', const Color(0xFF5E35B1), corriendo ? null : pasarDias, parpadea: probadas.isEmpty)]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorCarrera extends CustomPainter {
  _PintorCarrera(this.s, this.t);
  final FactoresDescomposicionState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    c.drawRect(Offset.zero & z, _p(const Color(0xFFF1F8E9)));
    textoEn(c, 'Día ${(s.dias.value * 10).round()} de 10 · ${FactoresDescomposicionState.nombresTemp[s.temperatura]} · ${s.humedo ? '💧 Húmedo' : '🌵 Seco'}',
        const Offset(304, 22),
        tam: 14, color: Colors.white, fondo: const Color(0xFF558B2F));
    for (var i = 0; i < alimentosCarrera.length; i++) {
      final a = alimentosCarrera[i];
      final y = 62.0 + i * 47;
      final f = s.frescura(i);
      dibujarEmoji(c, a.emoji, Offset(36, y), 28);
      textoEn(c, a.nombre, Offset(100, y), tam: 12, color: const Color(0xFF33691E));
      final barra = Rect.fromLTWH(150, y - 12, 380, 24);
      c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(12)), _p(const Color(0xFFE0E0E0)));
      final color = f > 0.6 ? const Color(0xFF66BB6A) : (f > 0.25 ? const Color(0xFFFFCA28) : const Color(0xFF8D6E63));
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(barra.left, barra.top, barra.width * f, barra.height), const Radius.circular(12)), _p(color));
      dibujarEmoji(c, f <= 0 ? '🤢' : (f < 0.5 ? '😐' : '😀'), Offset(560, y), 24);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 6: Cambios físicos y químicos durante la descomposición
// ===========================================================================

class AntesDespues {
  const AntesDespues(this.clave, this.nombre, this.despues, this.propiedades, this.recuperable, this.explicacion, {this.maduracion = false});
  final String clave, nombre, despues, explicacion;
  final Set<String> propiedades;
  final bool recuperable, maduracion;
}

const propiedadesCambio = [('color', '🎨 Color'), ('olor', '👃 Olor'), ('textura', '✋ Textura'), ('sabor', '👅 Sabor')];

const antesDespues = [
  AntesDespues(
      'lechuga', 'Lechuga', 'Marchita', {'textura'}, true, 'Solo perdió agua: si la pones en agua fría recupera su firmeza. Es un cambio FÍSICO (temporal).'),
  AntesDespues('manzana_cortada', 'Manzana cortada', 'Café', {'color'}, false,
      'El oxígeno formó sustancias cafés nuevas: es un cambio QUÍMICO (permanente). No regresa a su color.'),
  AntesDespues(
      'pan', 'Pan', 'Con moho', {'color', 'olor', 'textura'}, false, 'El moho transformó el pan en otras sustancias: cambio QUÍMICO. ¡Ya no se puede comer!'),
  AntesDespues(
      'leche', 'Leche', 'Agria', {'olor', 'sabor', 'textura'}, false, 'Las bacterias produjeron ácido y la leche se cortó: cambio QUÍMICO, no regresa.'),
  AntesDespues('platano', 'Plátano', 'Maduro', {'color', 'sabor', 'textura'}, false,
      'Madurar también es un cambio químico, pero el plátano se vuelve más dulce y suave: ¡sigue siendo bueno para comer! Eso es MADURACIÓN, no descomposición.',
      maduracion: true),
];

class CambiosDescomposicion extends StatefulWidget {
  const CambiosDescomposicion({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<CambiosDescomposicion> createState() => CambiosDescomposicionState();
}

class CambiosDescomposicionState extends State<CambiosDescomposicion> {
  int actual = 0;

  /// 0 = marcar propiedades, 1 = ¿se puede recuperar?, 2 = resuelto.
  int fase = 0;
  final marcadas = <String>{};
  final resueltos = <int>{};
  String? pista;
  int? respuesta;
  bool _fin = false;

  bool get todos => resueltos.length == antesDespues.length;
  AntesDespues get ad => antesDespues[actual];

  void marcar(String p) {
    if (fase != 0) return;
    HapticFeedback.selectionClick();
    setState(() {
      marcadas.contains(p) ? marcadas.remove(p) : marcadas.add(p);
      pista = null;
    });
  }

  void comprobar() {
    if (marcadas.length == ad.propiedades.length && marcadas.containsAll(ad.propiedades)) {
      HapticFeedback.mediumImpact();
      setState(() {
        fase = 1;
        pista = null;
      });
    } else {
      final faltan = ad.propiedades.difference(marcadas).length;
      final sobran = marcadas.difference(ad.propiedades).length;
      setState(() => pista =
          '🤔 Compara el antes y el después. ${faltan > 0 ? 'Te falta${faltan > 1 ? 'n' : ''} $faltan. ' : ''}${sobran > 0 ? 'Marcaste $sobran que no cambió.' : ''}');
    }
  }

  void recuperar(bool si) {
    if (fase != 1) return;
    if (si == ad.recuperable) {
      setState(() {
        fase = 2;
        resueltos.add(actual);
        pista = null;
      });
    } else {
      setState(() =>
          pista = si ? '🤔 ¿Puedes quitarle el moho o el color café y dejarlo como nuevo?' : '🤔 Piensa: la lechuga solo perdió agua… ¿y si se la devuelves?');
    }
  }

  void siguiente() {
    final sig = List.generate(antesDespues.length, (i) => i).where((i) => !resueltos.contains(i));
    if (sig.isEmpty) return;
    setState(() {
      actual = sig.first;
      fase = 0;
      marcadas.clear();
      pista = null;
    });
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Antes y después!',
        mensaje:
            'Cuando un alimento solo pierde agua es un cambio físico y puede recuperarse. La descomposición es un cambio químico: se forman sustancias nuevas y no regresa. Madurar no es lo mismo que descomponerse.');
  }

  @override
  Widget build(BuildContext context) {
    final zati = pista ??
        (todos
            ? 'La maduración cambia la fruta pero sigue siendo comestible; la descomposición la echa a perder. Responde la pregunta final.'
            : switch (fase) {
                0 => '${ad.nombre}: compara el antes y el después. ¿Qué propiedades cambiaron? Márcalas y presiona «Comprobar».',
                1 => '¡Bien! Ahora piensa: ¿se puede recuperar como era antes?',
                _ => '✅ ${ad.explicacion}',
              });
    return marcoQ3(
      seccion: '6. Cambios',
      titulo: 'Cambios físicos y químicos al descomponerse',
      color: widget.color,
      zati: zati,
      altoZati: 196,
      tituloPanel: 'Alimentos (${resueltos.length}/5)',
      icono: Icons.compare_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < antesDespues.length; i++)
          filaResultado(i == actual ? '👉' : (resueltos.contains(i) ? '✅' : '⬜'), antesDespues[i].nombre,
              resueltos.contains(i) ? (antesDespues[i].recuperable ? 'Físico' : (antesDespues[i].maduracion ? 'Maduración' : 'Químico')) : '?', widget.color),
        if (todos)
          PreguntaQ3(
            titulo: '¿Madurar es lo mismo que descomponerse?',
            opciones: const ['No: madura y sigue comestible', 'Sí, es lo mismo', 'No, madurar es físico'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorAntesDespues(ad, t), size: Size.infinite)),
      abajo: Wrap(children: [
        if (fase == 0) ...[
          for (final (id, texto) in propiedadesCambio)
            botonAccion('${marcadas.contains(id) ? '☑️' : '⬜'} $texto', marcadas.contains(id) ? widget.color : const Color(0xFF8D6E63), () => marcar(id)),
          botonAccion('✔️ Comprobar', const Color(0xFF2E7D32), marcadas.isEmpty ? null : comprobar),
        ],
        if (fase == 1) ...[
          botonAccion('↩️ Sí, se recupera', const Color(0xFF00ACC1), () => recuperar(true)),
          botonAccion('🚫 No se recupera', const Color(0xFFE53935), () => recuperar(false)),
        ],
        if (fase == 2 && !todos) botonAccion('➡️ Siguiente alimento', widget.color, siguiente, parpadea: true),
      ]),
      alTerminar: todos && respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorAntesDespues extends CustomPainter {
  _PintorAntesDespues(this.ad, this.t);
  final AntesDespues ad;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, _p(const Color(0xFFF1F8E9)));
    for (final (x, titulo, d, color) in [(152.0, 'ANTES', 0.0, const Color(0xFF43A047)), (456.0, 'DESPUÉS: ${ad.despues}', 1.0, const Color(0xFF8D6E63))]) {
      final marco = Rect.fromCenter(center: Offset(x, 185), width: 270, height: 260);
      c.drawRRect(RRect.fromRectAndRadius(marco, const Radius.circular(18)), _p(Colors.white));
      c.drawRRect(
          RRect.fromRectAndRadius(marco, const Radius.circular(18)),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4);
      textoEn(c, titulo, Offset(x, 40), tam: 15, color: Colors.white, fondo: color);
      final dd = ad.maduracion ? d * 0.55 : (ad.clave == 'manzana_cortada' ? d * 0.8 : d * 0.85);
      alimentoDescompuesto(c, ad.clave, Offset(x, ad.clave == 'platano' ? 225 : 190), 140, dd);
      if (d > 0 && !ad.maduracion && ad.clave != 'lechuga' && ad.clave != 'manzana_cortada') malOlor(c, Offset(x, 110), t, 1);
    }
    dibujarEmoji(c, '➡️', const Offset(304, 185), 34);
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 7: Métodos de conservación (almacén científico explorable)
// ===========================================================================

class MaquinaConservacion {
  const MaquinaConservacion(this.id, this.nombre, this.emoji, this.ejemplo, this.como, this.porque, this.color);
  final String id, nombre, emoji, ejemplo, como, porque;
  final Color color;
}

const maquinasConservacion = [
  MaquinaConservacion('refri', 'Refrigeración', '🧊', 'Leche, carne, verduras', 'Guarda los alimentos a unos 4 °C.',
      'El frío hace que los microorganismos crezcan muy despacio.', Color(0xFF29B6F6)),
  MaquinaConservacion('congelador', 'Congelación', '❄️', 'Carne, helado, verduras', 'Guarda los alimentos a −18 °C.',
      'El agua se vuelve hielo y los microorganismos casi no pueden crecer.', Color(0xFF3949AB)),
  MaquinaConservacion('deshidratador', 'Deshidratación', '🌞', 'Pasas, chile seco, cecina', 'Quita el agua con aire caliente o al sol.',
      'Sin agua, los microorganismos no pueden vivir.', Color(0xFFFFA000)),
  MaquinaConservacion('termico', 'Tratamiento térmico', '🔥', 'Leche pasteurizada, enlatados', 'Calienta los alimentos (pasteurizar o esterilizar).',
      'El calor elimina a la mayoría de los microorganismos.', Color(0xFFE53935)),
  MaquinaConservacion('vacio', 'Envasado al vacío', '📦', 'Jamón, café, quesos', 'Saca el aire del empaque y lo sella.',
      'Sin oxígeno, muchos microorganismos no crecen y no hay oxidación.', Color(0xFF6D4C41)),
  MaquinaConservacion('sal', 'Salado y azucarado', '🧂', 'Mermelada, pescado salado', 'Cubre el alimento con mucha sal o azúcar.',
      'La sal y el azúcar le quitan el agua a los microorganismos.', Color(0xFF8E24AA)),
];

class AlmacenConservacion extends StatefulWidget {
  const AlmacenConservacion({super.key, required this.actividad, this.color = const Color(0xFF7CB342)});
  final String actividad;
  final Color color;
  @override
  State<AlmacenConservacion> createState() => AlmacenConservacionState();
}

class AlmacenConservacionState extends State<AlmacenConservacion> with TickerProviderStateMixin {
  static const anchoMundo = 1420.0;
  static double xMaquina(int i) => 190 + i * 210.0;

  double robot = 60;
  late final AnimationController mover = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..addListener(_paso);
  late final AnimationController uso = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..addListener(() => setState(() {}));
  double _desde = 60, _hasta = 60;
  final usadas = <int>{};
  bool _fin = false;

  bool get listo => usadas.length == maquinasConservacion.length;
  double get camara => (robot - 304).clamp(0.0, anchoMundo - 608);

  int? get frente {
    for (var i = 0; i < maquinasConservacion.length; i++) {
      if ((robot - xMaquina(i)).abs() < 40) return i;
    }
    return null;
  }

  void _paso() => setState(() => robot = _desde + (_hasta - _desde) * Curves.easeInOut.transform(mover.value));

  @override
  void dispose() {
    mover.dispose();
    uso.dispose();
    super.dispose();
  }

  void irA(double x) {
    if (uso.isAnimating) return;
    _desde = robot;
    _hasta = x.clamp(40.0, anchoMundo - 40);
    mover.duration = Duration(milliseconds: (300 + (_hasta - _desde).abs() * 1.6).round());
    mover.forward(from: 0);
  }

  void irAMaquina(int i) => irA(xMaquina(i));

  void avanzar(int dir) {
    final f = frente;
    final sig = f == null ? (dir > 0 ? 0 : maquinasConservacion.length - 1) : (f + dir).clamp(0, maquinasConservacion.length - 1);
    if (f == null) {
      // la máquina más cercana en esa dirección
      for (var i = 0; i < maquinasConservacion.length; i++) {
        final k = dir > 0 ? i : maquinasConservacion.length - 1 - i;
        if ((xMaquina(k) - robot) * dir > 0) return irAMaquina(k);
      }
    }
    irAMaquina(sig);
  }

  Future<void> usar() async {
    final f = frente;
    if (f == null || uso.isAnimating) return;
    HapticFeedback.mediumImpact();
    await uso.forward(from: 0);
    if (mounted) setState(() => usadas.add(f));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Recorriste el almacén!',
        mensaje:
            'Para conservar los alimentos les quitamos lo que necesitan los microorganismos: calor (refrigerar, congelar), agua (deshidratar, salar, azucarar) o aire (al vacío), o los eliminamos con calor (pasteurizar, enlatar).');
  }

  @override
  Widget build(BuildContext context) {
    final f = mover.isAnimating ? null : frente;
    final m = f == null ? null : maquinasConservacion[f];
    return marcoQ3(
      seccion: '3. Métodos físicos',
      titulo: 'El almacén científico de conservación',
      color: widget.color,
      zati: m == null
          ? (listo
              ? '¡Usaste todas las máquinas! Cada una frena la descomposición de una forma distinta.'
              : 'Explora el almacén: toca el piso o usa las flechas para mover el carrito hasta una máquina.')
          : uso.value >= 1 || usadas.contains(f)
              ? '${m.emoji} ${m.nombre}: ${m.como} ${m.porque}'
              : '${m.emoji} ${m.nombre}. Ejemplos: ${m.ejemplo}. Presiona «Usar la máquina» y observa.',
      tituloPanel: 'Máquinas (${usadas.length}/6)',
      icono: Icons.warehouse_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < maquinasConservacion.length; i++)
          GestureDetector(
            onTap: () => irAMaquina(i),
            child: filaResultado(maquinasConservacion[i].emoji, maquinasConservacion[i].nombre, usadas.contains(i) ? '✅' : '?', maquinasConservacion[i].color),
          ),
      ]),
      centro: GestureDetector(
        onTapUp: (d) => irA(d.localPosition.dx + camara),
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorAlmacen(this, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        botonAccion('◀ Izquierda', const Color(0xFF546E7A), () => avanzar(-1)),
        botonAccion('Derecha ▶', const Color(0xFF546E7A), () => avanzar(1), parpadea: usadas.isEmpty && f == null),
        if (f != null) botonAccion('⚙️ Usar la máquina', maquinasConservacion[f].color, uso.isAnimating ? null : usar, parpadea: !usadas.contains(f)),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorAlmacen extends CustomPainter {
  _PintorAlmacen(this.s, this.t);
  final AlmacenConservacionState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    final cam = s.camara;
    c.drawRect(Offset.zero & z, _p(const Color(0xFFCFD8DC)));
    c.save();
    c.translate(-cam, 0);
    // Pared con estantes y piso
    for (var x = 0.0; x < AlmacenConservacionState.anchoMundo; x += 120) {
      c.drawRect(Rect.fromLTWH(x, 0, 116, 270), _p(const Color(0xFFB0BEC5)));
    }
    c.drawRect(const Rect.fromLTWH(0, 270, AlmacenConservacionState.anchoMundo, 80), _p(const Color(0xFF78909C)));
    for (var x = 0.0; x < AlmacenConservacionState.anchoMundo; x += 60) {
      c.drawLine(
          Offset(x, 270),
          Offset(x - 30, 350),
          Paint()
            ..color = const Color(0x33000000)
            ..strokeWidth = 2);
    }
    for (var i = 0; i < maquinasConservacion.length; i++) {
      _maquina(c, i, AlmacenConservacionState.xMaquina(i));
    }
    // Carrito robot
    final r = Offset(s.robot, 290);
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: r, width: 70, height: 34), const Radius.circular(10)), _p(const Color(0xFFFFB300)));
    for (final dx in [-22.0, 22.0]) {
      c.drawCircle(r.translate(dx, 18), 9, _p(const Color(0xFF263238)));
    }
    dibujarEmoji(c, '🧺', r.translate(0, -24), 30);
    c.restore();
    textoEn(c, '🏭 Almacén de conservación', const Offset(304, 18), tam: 14, color: Colors.white, fondo: const Color(0xFF455A64));
  }

  void _maquina(Canvas c, int i, double x) {
    final m = maquinasConservacion[i];
    final activa = s.frente == i && (s.uso.isAnimating || s.uso.value >= 1);
    final u = activa ? s.uso.value : (s.usadas.contains(i) ? 1.0 : 0.0);
    final caja = Rect.fromCenter(center: Offset(x, 170), width: 150, height: 180);
    c.drawRRect(RRect.fromRectAndRadius(caja, const Radius.circular(14)), _p(aclarar(m.color, 0.55)));
    c.drawRRect(
        RRect.fromRectAndRadius(caja, const Radius.circular(14)),
        Paint()
          ..color = m.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5);
    final ventana = Rect.fromLTWH(caja.left + 18, caja.top + 34, caja.width - 36, 90);
    c.drawRRect(RRect.fromRectAndRadius(ventana, const Radius.circular(10)), _p(const Color(0xFF263238)));
    textoEn(c, '${m.emoji} ${m.nombre}', Offset(x, caja.top - 14), tam: 12, color: Colors.white, fondo: m.color);
    // Animación del proceso dentro de la ventana
    c.save();
    c.clipRRect(RRect.fromRectAndRadius(ventana, const Radius.circular(10)));
    final centro = ventana.center;
    switch (m.id) {
      case 'refri':
      case 'congelador':
        c.drawRect(ventana, _p(Color.fromRGBO(129, 212, 250, 0.3 + 0.5 * u)));
        dibujarEmoji(c, m.id == 'refri' ? '🥛' : '🍗', centro, 34);
        for (var k = 0; k < (u * 10).round(); k++) {
          dibujarEmoji(c, '❄️', Offset(ventana.left + (k * 29 % ventana.width), ventana.top + ((t * 25 + k * 17) % ventana.height)), 12);
        }
      case 'deshidratador':
        c.drawRect(ventana, _p(Color.fromRGBO(255, 183, 77, 0.3 + 0.4 * u)));
        for (var k = 0; k < 3; k++) {
          c.drawCircle(centro.translate(-30 + k * 30.0, 0), 13 - u * 5, _p(Color.lerp(const Color(0xFF7CB342), const Color(0xFF4A148C), u)!));
        }
        for (var k = 0; k < (u * 6).round(); k++) {
          c.drawCircle(Offset(ventana.left + 10 + k * 16.0, ventana.top + 10 + ((t * 30 + k * 9) % 30)), 3, _p(const Color(0xFF4FC3F7)));
        }
      case 'termico':
        c.drawRect(ventana, _p(Color.fromRGBO(239, 83, 80, 0.2 + 0.4 * u)));
        dibujarEmoji(c, '🥫', centro, 34);
        final vivos = ((1 - u) * 8).round();
        for (var k = 0; k < vivos; k++) {
          dibujarEmoji(c, '🦠', Offset(ventana.left + 12 + (k * 23 % (ventana.width - 24)), ventana.top + 14 + (k * 31 % 60)), 13);
        }
      case 'vacio':
        final ancho = 70 - 18 * u;
        c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: centro, width: ancho, height: 56 - 10 * u), const Radius.circular(10)),
            _p(const Color(0x88E1F5FE)));
        dibujarEmoji(c, '🧀', centro, 28);
        for (var k = 0; k < ((1 - u) * 6).round(); k++) {
          textoEn(c, 'O₂', Offset(ventana.left + 14 + k * 18.0, ventana.top + 12 + (k % 2) * 60), tam: 9, color: Colors.white, fondo: const Color(0xFFE53935));
        }
      case 'sal':
        dibujarEmoji(c, '🐟', centro, 34);
        for (var k = 0; k < (u * 24).round(); k++) {
          c.drawRect(
              Rect.fromCenter(
                  center: Offset(ventana.left + 8 + (k * 13 % (ventana.width - 16)), ventana.top + 6 + ((k * 7 + t * 20) % ventana.height)),
                  width: 4,
                  height: 4),
              _p(Colors.white));
        }
    }
    c.restore();
    // Botón y luces
    c.drawCircle(
        Offset(x - 40, caja.bottom - 26), 9, _p(activa && s.uso.isAnimating && (t * 4).floor().isEven ? const Color(0xFF76FF03) : const Color(0xFF33691E)));
    if (s.usadas.contains(i)) textoEn(c, '✅', Offset(x + 50, caja.bottom - 26), tam: 18);
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}
