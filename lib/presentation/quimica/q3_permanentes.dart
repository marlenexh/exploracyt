import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';
import 'q3_comun.dart';

/// Química · Tema 3 · Misión 2: los cambios permanentes. Cambian las
/// propiedades y la composición: se forma un material diferente y ya no
/// regresa a como era.

// ===========================================================================
// Situación: el desayuno del domingo
// ===========================================================================

final escenasDesayuno = [
  EscenaCotidiana(
    titulo: 'El huevo',
    narracion: 'El domingo ayudas a preparar el desayuno. Rompes un huevo crudo en el sartén caliente. Presiona «Freír el huevo».',
    accion: '🍳 Freír el huevo',
    pregunta: '¿El huevo se ve igual que antes?',
    opciones: ['No: cambió su color, su textura y su sabor', 'Sí, está igual', 'Se volvió líquido'],
    explicacion: 'La clara transparente se volvió blanca y firme. ¡El calor cambió sus propiedades!',
    dibujar: (c, s, t, u) {
      cocina(c, s);
      estufa(c, const Offset(250, 252), 220, t);
      sarten(c, const Offset(240, 226), 210);
      huevo(c, const Offset(240, 220), 80, u);
      if (u > 0.2) {
        for (var k = 0; k < 4; k++) {
          final y = 180 - ((t * 40 + k * 18) % 70);
          c.drawCircle(Offset(200 + k * 25.0 + math.sin(t * 3 + k) * 5, y), 5, Paint()..color = const Color(0x55FFFFFF));
        }
      }
      textoEn(c, u < 0.5 ? 'Clara transparente' : 'Clara blanca y firme', const Offset(240, 150), tam: 13, color: Colors.white, fondo: const Color(0xCC5D4037));
    },
  ),
  EscenaCotidiana(
    titulo: 'Al refrigerador',
    narracion: 'Sobró un huevo frito y lo guardas en el refrigerador toda la noche. Presiona «Enfriar el huevo».',
    accion: '❄️ Enfriar el huevo',
    pregunta: 'Después de enfriarse, ¿volvió a estar crudo?',
    opciones: ['No: el cambio es permanente', 'Sí: regresó a estar crudo', 'Se volvió hielo'],
    explicacion: 'Aunque lo enfríes, nunca vuelve a estar crudo: el calor formó un material diferente. Es un cambio permanente.',
    dibujar: (c, s, t, u) {
      cocina(c, s);
      refrigerador(c, const Rect.fromLTWH(360, 30, 200, 230), t);
      final p = Offset.lerp(const Offset(140, 240), const Offset(460, 160), Curves.easeInOut.transform(math.min(1, u * 1.5)))!;
      c.drawOval(Rect.fromCenter(center: p.translate(0, 6), width: 120, height: 26), Paint()..color = Colors.white);
      huevo(c, p.translate(0, -6), 50, 1);
      termometro(c, const Offset(300, 240), 100, 25 - u * 21, min: -10, max: 40);
      if (u >= 1) textoEn(c, 'Sigue cocido', const Offset(460, 115), tam: 13, color: Colors.white, fondo: const Color(0xCCE53935));
    },
  ),
  EscenaCotidiana(
    titulo: 'El pan tostado',
    narracion: 'Pones una rebanada de pan en el tostador y se te olvida. Presiona «Tostar el pan».',
    accion: '🍞 Tostar el pan',
    pregunta: '¿Qué señales te dicen que el pan cambió para siempre?',
    opciones: ['Cambió de color y de olor, y salió humo', 'Solo cambió de lugar', 'Se derritió'],
    explicacion: 'Cambio de color, olor y humo: son señales de un cambio permanente. ¡El pan quemado no vuelve a ser pan suave!',
    dibujar: (c, s, t, u) {
      cocina(c, s);
      // Tostador
      c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(170, 170, 200, 82), const Radius.circular(22)), Paint()..color = const Color(0xFFB0BEC5));
      c.drawRect(const Rect.fromLTWH(215, 168, 110, 8), Paint()..color = const Color(0xFF37474F));
      final sube = u > 0.85 ? (u - 0.85) / 0.15 : 0.0;
      final r = Rect.fromLTWH(225, 110 - sube * 40 + (1 - sube) * 40, 90, 80);
      c.save();
      c.clipRect(Rect.fromLTWH(0, 0, s.width, 172));
      c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(14)), Paint()..color = Color.lerp(const Color(0xFFF5DEB3), const Color(0xFF3E2723), u)!);
      c.restore();
      if (u > 0.4) {
        for (var k = 0; k < 6; k++) {
          final y = 140 - ((t * 35 + k * 22) % 120);
          c.drawCircle(Offset(260 + math.sin(t * 2 + k) * 20, y), 10 + k % 3 * 4, Paint()..color = Color.fromRGBO(97, 97, 97, 0.35 * u));
        }
        textoEn(c, '👃 ¡Huele a quemado!', const Offset(450, 80), tam: 14, color: Colors.white, fondo: const Color(0xCC424242));
      }
    },
  ),
];

// ===========================================================================
// Señales de un cambio permanente (interactivas)
// ===========================================================================

class SenalCambio {
  const SenalCambio(this.emoji, this.nombre, this.ejemplo, this.accion, this.explicacion, this.color);
  final String emoji, nombre, ejemplo, accion, explicacion;
  final Color color;
}

const senalesPermanente = [
  SenalCambio('🎨', 'Cambia el color', 'Manzana cortada', 'Esperar 30 minutos', 'La manzana se pone café: el aire formó sustancias nuevas en su superficie.',
      Color(0xFF8D6E63)),
  SenalCambio('🫧', 'Se produce un gas', 'Vinagre y bicarbonato', 'Mezclar', '¡Burbujas! Se formó un gas nuevo: dióxido de carbono.', Color(0xFF26A69A)),
  SenalCambio('👃', 'Cambia el olor', 'Leche que se agria', 'Dejar fuera 2 días', 'La leche huele agria y se corta: los microbios la transformaron.',
      Color(0xFF7CB342)),
  SenalCambio(
      '🔥', 'Libera luz y calor', 'Madera que arde', 'Encender', 'Al arder da luz y calor, y quedan cenizas y humo: materiales nuevos.', Color(0xFFE65100)),
  SenalCambio('🟤', 'Aparece algo nuevo', 'Clavo que se oxida', 'Dejar en agua', 'Aparece el óxido, un material café y quebradizo que antes no estaba.',
      Color(0xFFBF360C)),
];

class SenalesPermanente extends StatefulWidget {
  const SenalesPermanente({super.key, required this.actividad, this.color = const Color(0xFFE53935)});
  final String actividad;
  final Color color;
  @override
  State<SenalesPermanente> createState() => SenalesPermanenteState();
}

class SenalesPermanenteState extends State<SenalesPermanente> with SingleTickerProviderStateMixin {
  int senal = 0;
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..addListener(() => setState(() {}));
  final vistas = <int>{};
  int? respuesta;
  bool _fin = false;

  bool get todas => vistas.length == senalesPermanente.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void elegir(int i) {
    setState(() => senal = i);
    anim.value = 0;
  }

  Future<void> provocar() async {
    HapticFeedback.lightImpact();
    await anim.forward(from: 0);
    if (mounted) setState(() => vistas.add(senal));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Detective de señales!',
        mensaje: 'Cambio de color, gas, olor, luz y calor o un material nuevo: son señales de que ocurrió un cambio permanente.');
  }

  @override
  Widget build(BuildContext context) {
    final s = senalesPermanente[senal];
    return marcoQ3(
      seccion: '2. Señales',
      titulo: 'Señales de un cambio permanente',
      color: widget.color,
      zati: anim.value >= 1
          ? '${s.emoji} ${s.nombre}: ${s.explicacion}'
          : '${s.ejemplo}: presiona «${s.accion}» y busca la señal. En un cambio permanente cambian las propiedades y la composición.',
      tituloPanel: todas ? 'Piensa' : 'Señales encontradas (${vistas.length}/5)',
      icono: todas ? Icons.psychology_rounded : Icons.search_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < senalesPermanente.length; i++)
          botonAccion('${senalesPermanente[i].emoji} ${senalesPermanente[i].nombre}${vistas.contains(i) ? ' ✅' : ''}', senalesPermanente[i].color,
              anim.isAnimating ? null : () => elegir(i),
              parpadea: !vistas.contains(i) && i != senal),
        if (todas)
          PreguntaQ3(
            titulo: '¿Cuál NO es señal de un cambio permanente?',
            opciones: const ['Cambiar de lugar', 'Salir humo', 'Cambiar el olor'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorSenal(senal, Curves.easeInOut.transform(anim.value), t), size: Size.infinite)),
      abajo: Wrap(children: [botonAccion('▶ ${s.accion}', s.color, anim.isAnimating ? null : provocar, parpadea: anim.value < 1)]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorSenal extends CustomPainter {
  _PintorSenal(this.i, this.u, this.t);
  final int i;
  final double u, t;
  @override
  void paint(Canvas c, Size s) {
    final sn = senalesPermanente[i];
    c.drawRect(Offset.zero & s, Paint()..color = aclarar(sn.color, 0.85));
    c.drawRect(Rect.fromLTWH(0, 270, s.width, 80), Paint()..color = const Color(0xFFBCAAA4));
    final centro = const Offset(304, 200);
    switch (i) {
      case 0:
        for (final dx in [-70.0, 70.0]) {
          final p = centro.translate(dx, 0);
          c.drawCircle(p, 62, Paint()..color = const Color(0xFFD32F2F));
          c.drawCircle(p, 52, Paint()..color = Color.lerp(const Color(0xFFFFF8E1), const Color(0xFFA1887F), u * (0.7 + 0.3 * (dx > 0 ? 1 : 0.8)))!);
          for (var k = 0; k < 4; k++) {
            c.drawOval(Rect.fromCenter(center: p + Offset(math.cos(k * 1.57) * 14, math.sin(k * 1.57) * 14), width: 6, height: 10),
                Paint()..color = const Color(0xFF3E2723));
          }
        }
      case 1:
        final vaso = Rect.fromCenter(center: centro.translate(0, 10), width: 140, height: 160);
        c.drawRect(Rect.fromLTWH(vaso.left, vaso.bottom - 60 - u * 70, vaso.width, 60 + u * 70),
            Paint()..color = Color.lerp(const Color(0xAAFFF59D), const Color(0xDDFFFFFF), u)!);
        for (var k = 0; k < (u * 30).round(); k++) {
          final x = vaso.left + 10 + (k * 29 % 120);
          final y = vaso.bottom - ((t * 70 + k * 17) % (60 + u * 110));
          c.drawCircle(
              Offset(x, y),
              4 + k % 3 * 2.0,
              Paint()
                ..color = Colors.white
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2);
        }
        c.drawRect(
            vaso,
            Paint()
              ..color = Colors.black38
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
        final cuchara = Offset.lerp(centro.translate(150, -130), centro.translate(20, -70), math.min(1, u * 3))!;
        dibujarEmoji(c, '🥄', cuchara, 38);
        if (u > 0.3) textoEn(c, 'CO₂', centro.translate(0, -105 - u * 20), tam: 16, color: Colors.white, fondo: sn.color);
      case 2:
        final vaso = Rect.fromCenter(center: centro.translate(0, 10), width: 130, height: 150);
        c.drawRect(
            Rect.fromLTWH(vaso.left, vaso.top + 30, vaso.width, vaso.height - 30), Paint()..color = Color.lerp(Colors.white, const Color(0xFFF0F4C3), u)!);
        if (u > 0.4) {
          for (var k = 0; k < 7; k++) {
            c.drawCircle(Offset(vaso.left + 15 + k * 17.0, vaso.top + 50 + (k % 3) * 25), 6, Paint()..color = const Color(0xFFDCE775));
          }
          for (var k = 0; k < 3; k++) {
            final y = vaso.top - 10 - ((t * 25 + k * 20) % 60);
            c.drawPath(
                Path()
                  ..moveTo(vaso.left + 30 + k * 35, y + 20)
                  ..cubicTo(vaso.left + 20 + k * 35, y + 10, vaso.left + 40 + k * 35, y + 5, vaso.left + 30 + k * 35, y - 10),
                Paint()
                  ..color = const Color(0xFF7CB342).withValues(alpha: u)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 4);
          }
          dibujarEmoji(c, '🤢', centro.translate(140, -60), 40);
        }
        c.drawRect(
            vaso,
            Paint()
              ..color = Colors.black38
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
      case 3:
        // Leña: se vuelve ceniza
        for (var k = 0; k < 3; k++) {
          final r = Rect.fromCenter(center: centro.translate(-40 + k * 40.0, 60), width: 30, height: 110);
          c.save();
          c.translate(r.center.dx, r.center.dy);
          c.rotate((k - 1) * 0.5);
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: 30, height: 110 * (1 - u * 0.6)), const Radius.circular(8)),
              Paint()..color = Color.lerp(const Color(0xFF8D6E63), const Color(0xFF424242), u)!);
          c.restore();
        }
        if (u > 0.05 && u < 0.98) {
          c.drawCircle(centro.translate(0, 0), 120 * u, Paint()..color = const Color(0x33FFEB3B));
          for (var k = 0; k < 7; k++) {
            final h = 50 + 30 * math.sin(t * 9 + k);
            final x = centro.dx - 60 + k * 20;
            c.drawPath(
                Path()
                  ..moveTo(x - 14, centro.dy + 40)
                  ..quadraticBezierTo(x, centro.dy + 40 - h * 2 * math.min(1, u * 3), x + 14, centro.dy + 40)
                  ..close(),
                Paint()..color = k.isEven ? const Color(0xFFFF7043) : const Color(0xFFFFCA28));
          }
        }
        if (u > 0.9) textoEn(c, 'Cenizas y humo', centro.translate(0, 115), tam: 14, color: Colors.white, fondo: const Color(0xCC424242));
      case 4:
        final vaso = Rect.fromCenter(center: centro.translate(0, 20), width: 160, height: 150);
        c.drawRect(Rect.fromLTWH(vaso.left, vaso.top + 40, vaso.width, vaso.height - 40), Paint()..color = const Color(0x8881D4FA));
        c.save();
        c.translate(centro.dx, centro.dy + 20);
        c.rotate(0.6);
        final clavo = Paint()..color = Color.lerp(const Color(0xFF90A4AE), const Color(0xFFBF360C), u)!;
        c.drawRect(const Rect.fromLTWH(-6, -70, 12, 130), clavo);
        c.drawRect(const Rect.fromLTWH(-18, -78, 36, 10), clavo);
        if (u > 0.4) {
          for (var k = 0; k < 8; k++) {
            c.drawCircle(Offset(-6 + (k % 2) * 12, -60 + k * 15.0), 4 * u, Paint()..color = const Color(0xFF8D3A12));
          }
        }
        c.restore();
        c.drawRect(
            vaso,
            Paint()
              ..color = Colors.black38
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
    }
    textoEn(c, '${sn.emoji} ${sn.ejemplo}', const Offset(304, 26), tam: 16, color: Colors.white, fondo: oscurecer(sn.color, 0.15));
    if (u >= 1) textoEn(c, '¡Señal: ${sn.nombre.toLowerCase()}!', const Offset(304, 312), tam: 15, color: Colors.white, fondo: const Color(0xFFE53935));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Diferencias entre cambios temporales y permanentes
// ===========================================================================

const parejasDiferencia = [
  ('🧊', 'Hielo', 'hielo', '🥚', 'Huevo', 'huevo'),
  ('🍫', 'Chocolate', 'chocolate', '🍞', 'Masa de pan', 'pan'),
];

const filasDiferencia = [
  ('📐', 'Forma', 'Cambia', 'Cambia'),
  ('✋', 'Propiedades', 'Pueden cambiar', 'Cambian'),
  ('🧩', 'Composición', 'No cambia', 'Cambia: hay un material nuevo'),
  ('↩️', '¿Regresa?', 'Sí, puede regresar', 'No regresa'),
];

class DiferenciasCambios extends StatefulWidget {
  const DiferenciasCambios({super.key, required this.actividad, this.color = const Color(0xFFE53935)});
  final String actividad;
  final Color color;
  @override
  State<DiferenciasCambios> createState() => DiferenciasCambiosState();
}

class DiferenciasCambiosState extends State<DiferenciasCambios> with TickerProviderStateMixin {
  int pareja = 0;
  late final AnimationController calor = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..addListener(_r);
  late final AnimationController frio = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..addListener(_r);
  bool ciclo = false;
  final filas = <int>{};
  int? respuesta;
  bool _fin = false;

  void _r() => setState(() {});
  bool get listo => ciclo && filas.length == filasDiferencia.length;

  @override
  void dispose() {
    calor.dispose();
    frio.dispose();
    super.dispose();
  }

  void elegirPareja(int i) {
    setState(() => pareja = i);
    calor.value = 0;
    frio.value = 0;
  }

  Future<void> calentar() async {
    HapticFeedback.lightImpact();
    frio.value = 0;
    await calor.forward(from: 0);
  }

  Future<void> enfriar() async {
    HapticFeedback.lightImpact();
    await frio.forward(from: 0);
    if (mounted) setState(() => ciclo = true);
  }

  void verFila(int i) {
    HapticFeedback.selectionClick();
    setState(() => filas.add(i));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Ya distingues los cambios!',
        mensaje: 'Temporal: cambia la forma y algunas propiedades, pero no la composición, y puede regresar. Permanente: cambia la composición y no regresa.');
  }

  @override
  Widget build(BuildContext context) {
    final p = parejasDiferencia[pareja];
    final zati = !ciclo
        ? calor.value < 1
            ? 'Compara ${p.$2.toLowerCase()} y ${p.$5.toLowerCase()}. Presiona «Calentar los dos» y mira sus partículas.'
            : '¡Los dos cambiaron! Ahora presiona «Enfriar los dos». ¿Cuál regresa a como era?'
        : listo
            ? 'Temporal: mismas partículas, puede regresar. Permanente: partículas nuevas, no regresa. ¡Responde para terminar!'
            : 'Toca cada fila de la tabla para comparar los dos cambios.';
    return marcoQ3(
      seccion: '3. Diferencias',
      titulo: 'Temporal vs. permanente',
      color: widget.color,
      zati: zati,
      tituloPanel: listo ? 'Piensa' : 'Compara (${filas.length}/4)',
      icono: Icons.compare_arrows_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(children: [
          for (var i = 0; i < parejasDiferencia.length; i++)
            botonAccion(
                '${parejasDiferencia[i].$1} vs ${parejasDiferencia[i].$4}', widget.color, calor.isAnimating || frio.isAnimating ? null : () => elegirPareja(i)),
        ]),
        for (var i = 0; i < filasDiferencia.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: GestureDetector(
              onTap: ciclo ? () => verFila(i) : null,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: filas.contains(i) ? Colors.white : aclarar(widget.color, 0.85),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: widget.color.withValues(alpha: 0.5)),
                ),
                child: filas.contains(i)
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${filasDiferencia[i].$1} ${filasDiferencia[i].$2}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                        Text('🔁 ${filasDiferencia[i].$3}', style: const TextStyle(fontSize: 11.5, color: Color(0xFF00838F), fontWeight: FontWeight.w700)),
                        Text('⛔ ${filasDiferencia[i].$4}', style: const TextStyle(fontSize: 11.5, color: Color(0xFFC62828), fontWeight: FontWeight.w700)),
                      ])
                    : Text('${filasDiferencia[i].$1} ${filasDiferencia[i].$2} ${ciclo ? '(toca)' : '🔒'}',
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
              ),
            ),
          ),
        if (listo)
          PreguntaQ3(
            titulo: '¿En qué tipo de cambio se forma un material diferente?',
            opciones: const ['En el permanente', 'En el temporal', 'En ninguno'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorDiferencias(this, t), size: Size.infinite)),
      abajo: Wrap(children: [
        botonAccion('🔥 Calentar los dos', const Color(0xFFE64A19), calor.isAnimating || frio.isAnimating || calor.value >= 1 ? null : calentar,
            parpadea: calor.value < 1),
        botonAccion('❄️ Enfriar los dos', const Color(0xFF0288D1), calor.value < 1 || frio.isAnimating || frio.value >= 1 ? null : enfriar,
            parpadea: calor.value >= 1 && frio.value < 1),
      ]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorDiferencias extends CustomPainter {
  _PintorDiferencias(this.s, this.t);
  final DiferenciasCambiosState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    final p = parejasDiferencia[s.pareja];
    final h = Curves.easeInOut.transform(s.calor.value), f = Curves.easeInOut.transform(s.frio.value);
    for (final (lado, x, color, titulo) in [(0, 0.0, const Color(0xFF00ACC1), '🔁 Temporal'), (1, 304.0, const Color(0xFFE53935), '⛔ Permanente')]) {
      final caja = Rect.fromLTWH(x + 4, 4, 296, 342);
      c.drawRRect(RRect.fromRectAndRadius(caja, const Radius.circular(16)), Paint()..color = aclarar(color, 0.82));
      textoEn(c, titulo, Offset(caja.center.dx, 24), tam: 15, color: Colors.white, fondo: color);
      final u = lado == 0 ? h * (1 - f) : h;
      dibujarMaterial(c, lado == 0 ? p.$3 : p.$6, Offset(caja.center.dx, 150), 70, u);
      textoEn(c, lado == 0 ? p.$2 : p.$5, Offset(caja.center.dx, 168), tam: 12, color: Colors.white, fondo: const Color(0xCC37474F));
      // Partículas
      final r = Rect.fromLTWH(caja.left + 40, 190, 216, 140);
      c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(14)), Paint()..color = const Color(0xFF263238));
      if (lado == 0) {
        particulasMaterial(c, r, t, u, const Color(0xFF4FC3F7), n: 12);
        textoEn(c, 'Mismas partículas', Offset(r.center.dx, r.bottom - 10), tam: 11, color: Colors.white);
      } else {
        particulasMaterial(c, r, t, h * 0.5, const Color(0xFFFFCA28), n: 12, nuevas: true, colorNuevo: const Color(0xFFE53935));
        textoEn(c, h > 0.5 ? '¡Partículas nuevas!' : 'Partículas originales', Offset(r.center.dx, r.bottom - 10), tam: 11, color: Colors.white);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Laboratorio (Flame): Transforma los materiales con tus manos
// ===========================================================================

class MaterialManipulable {
  const MaterialManipulable(this.nombre, this.emoji, this.accion, this.resultado, this.regresa);
  final String nombre, emoji, accion, resultado;

  /// ¿Puede regresar a su forma original?
  final bool regresa;
}

const materialesManipulables = [
  MaterialManipulable('Liga', '⭕', 'Arrastra hacia la derecha para estirarla y suelta.', 'Temporal', true),
  MaterialManipulable('Esponja', '🧽', 'Arrastra hacia abajo para aplastarla y suelta.', 'Temporal', true),
  MaterialManipulable('Resorte', '🌀', 'Arrastra arriba o abajo para estirarlo o comprimirlo y suelta.', 'Temporal', true),
  MaterialManipulable('Papel', '📄', 'Pasa las tijeras de un lado a otro de la hoja para cortarla.', 'Permanente en su forma', false),
  MaterialManipulable('Vaso de vidrio', '🥛', 'Arrastra el vaso hacia arriba y suéltalo.', 'Permanente en su forma', false),
  MaterialManipulable('Plastilina', '🟢', 'Arrastra sobre la plastilina para moldearla. Luego haz una bolita otra vez.', 'Puede volver a moldearse', true),
];

class ModeloManipula extends ModeloJuego {
  int sel = 0;
  final hechos = <int>{};
  double tiempo = 0;

  /// La acción del material terminó y se espera la respuesta.
  bool preguntando = false;
  String? aviso;
  bool arrastrando = false;
  Offset? inicio;

  // Estado de cada material
  double liga = 0, ligaMax = 0;
  double esponja = 0, esponjaMax = 0;
  double resorte = 0, resorteVel = 0, resorteMax = 0;
  final corte = <Offset>[];
  bool cortado = false;
  double separacion = 0;
  double vasoAlto = 0, vasoY = 0, vasoVel = 0;
  bool vasoCae = false, vasoRoto = false;
  final vidrios = <(Offset, Offset, double)>[];
  final huellas = <Offset>[];
  bool moldeada = false;

  static const centro = Offset(304, 190);

  MaterialManipulable get material => materialesManipulables[sel];

  @override
  void reiniciar() {
    hechos.clear();
    elegir(0);
  }

  void _limpiar() {
    preguntando = false;
    aviso = null;
    liga = ligaMax = esponja = esponjaMax = resorte = resorteVel = resorteMax = 0;
    corte.clear();
    cortado = false;
    separacion = 0;
    vasoAlto = vasoY = vasoVel = 0;
    vasoCae = vasoRoto = false;
    vidrios.clear();
    huellas.clear();
    moldeada = false;
  }

  void elegir(int i) {
    sel = i;
    _limpiar();
    notifyListeners();
  }

  void arrastrar(Offset p) {
    if (!jugando || preguntando || hechos.contains(sel)) return;
    if (!arrastrando) {
      arrastrando = true;
      inicio = p;
    }
    switch (sel) {
      case 0:
        liga = ((p.dx - centro.dx) / 200).clamp(0, 1);
        ligaMax = math.max(ligaMax, liga);
      case 1:
        esponja = ((p.dy - (centro.dy - 60)) / 110).clamp(0, 0.75);
        esponjaMax = math.max(esponjaMax, esponja);
      case 2:
        resorte = ((p.dy - centro.dy) / 100).clamp(-1, 1);
        resorteVel = 0;
        resorteMax = math.max(resorteMax, resorte.abs());
      case 3:
        if (cortado) return;
        if (Rect.fromCenter(center: centro, width: 280, height: 210).contains(p)) corte.add(p);
        if (corte.length > 4) {
          final xs = corte.map((e) => e.dx);
          if (xs.reduce(math.max) - xs.reduce(math.min) > 230) {
            cortado = true;
            efecto(p, const Color(0xFFFFFFFF), '✂️ ¡Cortado!');
          }
        }
      case 4:
        if (vasoCae || vasoRoto) return;
        vasoAlto = ((centro.dy + 90 - p.dy) / 170).clamp(0, 1);
      case 5:
        if ((p - centro).distance < 110) {
          huellas.add(p - centro);
          if (huellas.length >= 14 && !moldeada) {
            moldeada = true;
            aviso = '¡Hiciste una figura! Ahora presiona «Hacer bolita otra vez».';
          }
        }
    }
    notifyListeners();
  }

  void soltar() {
    arrastrando = false;
    if (!jugando) return;
    if (sel == 4 && vasoAlto > 0.3 && !vasoRoto) {
      vasoCae = true;
      vasoY = vasoAlto * 170;
      vasoVel = 0;
    }
    notifyListeners();
  }

  void hacerBolita() {
    if (sel != 5 || !moldeada) return;
    huellas.clear();
    efecto(centro, const Color(0xFF66BB6A), '¡Bolita otra vez!');
    _listo();
  }

  void _listo() {
    preguntando = true;
    aviso = null;
    notifyListeners();
  }

  /// El alumno decide si el material puede regresar a como era.
  void responder(bool regresa) {
    if (!preguntando) return;
    if (regresa == material.regresa) {
      hechos.add(sel);
      puntos++;
      preguntando = false;
      aviso = '✅ ${material.nombre}: ${material.resultado}.';
      efecto(centro, const Color(0xFF66BB6A), material.resultado);
      if (hechos.length == materialesManipulables.length) return terminar(true);
    } else {
      errores++;
      aviso = '🤔 Observa otra vez: ${material.regresa ? '¿no volvió a su forma?' : '¿se puede volver a unir como antes?'}';
    }
    notifyListeners();
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (preguntando || hechos.contains(sel)) {
      if (cortado) separacion = math.min(1, separacion + dt * 2);
      return;
    }
    if (!arrastrando) {
      if (sel == 0 && liga > 0) {
        liga = math.max(0, liga - dt * 4);
        if (liga == 0 && ligaMax > 0.6) _listo();
      }
      if (sel == 1 && esponja > 0) {
        esponja = math.max(0, esponja - dt * 0.9);
        if (esponja == 0 && esponjaMax > 0.4) _listo();
      }
      if (sel == 2 && (resorte != 0 || resorteVel != 0)) {
        resorteVel += -resorte * 120 * dt;
        resorteVel *= math.pow(0.04, dt).toDouble();
        resorte += resorteVel * dt;
        if (resorte.abs() < 0.01 && resorteVel.abs() < 0.05) {
          resorte = resorteVel = 0;
          if (resorteMax > 0.5) _listo();
        }
      }
    }
    if (cortado) {
      separacion = math.min(1, separacion + dt * 2);
      if (separacion >= 1) _listo();
    }
    if (vasoCae) {
      vasoVel += 900 * dt;
      vasoY -= vasoVel * dt;
      if (vasoY <= 0) {
        vasoY = 0;
        vasoCae = false;
        vasoRoto = true;
        for (var k = 0; k < 12; k++) {
          vidrios.add((centro.translate(0, 70), Offset(azar.nextDouble() * 260 - 130, -azar.nextDouble() * 80), azar.nextDouble() * 6));
        }
        efecto(centro.translate(0, 70), const Color(0xFFB3E5FC), '¡Crash!');
        _listo();
      }
    }
  }

  @override
  int get estrellas => errores <= 1 ? 3 : (errores <= 3 ? 2 : 1);

  @override
  String get marcador => [
        '🧪 Materiales: ${hechos.length}/${materialesManipulables.length}',
        for (final k in hechos) '${materialesManipulables[k].emoji} ${materialesManipulables[k].resultado}',
      ].join('\n');

  @override
  String get mensaje {
    if (terminado) {
      return 'La liga, la esponja y el resorte regresan solos. La plastilina se puede volver a moldear. El papel cortado y el vidrio roto ya no recuperan su forma, aunque siguen siendo papel y vidrio.';
    }
    if (!jugando) return 'Usa tus manos (o el ratón) para estirar, aplastar, cortar, romper y moldear materiales. ¿Cuáles regresan a su forma?';
    if (aviso != null) return aviso!;
    if (preguntando) return '${material.emoji} ${material.nombre}: ¿puede regresar a su forma original? Elige abajo.';
    if (hechos.contains(sel)) return 'Ya probaste ${material.nombre.toLowerCase()}. Elige otro material abajo.';
    return '${material.emoji} ${material.nombre}: ${material.accion}';
  }
}

List<Component> capasManipula(ModeloManipula m) => [
      CapaJuego((c) {
        const ce = ModeloManipula.centro;
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xFFFFF3E0));
        c.drawRect(const Rect.fromLTWH(0, 290, anchoJuego, 60), Paint()..color = const Color(0xFFBCAAA4));
        switch (m.sel) {
          case 0:
            final ancho = 90 + m.liga * 240, alto = 50 - m.liga * 32;
            c.drawOval(
                Rect.fromCenter(center: ce.translate(m.liga * 120 - 30, 0), width: ancho, height: alto),
                Paint()
                  ..color = const Color(0xFFEF6C00)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 10 - m.liga * 5);
            c.drawCircle(ce.translate(-75, 0), 8, Paint()..color = const Color(0xFF5D4037));
          case 1:
            final h = 120 * (1 - m.esponja);
            final r = Rect.fromLTWH(ce.dx - 90 - m.esponja * 20, 290 - h, 180 + m.esponja * 40, h);
            c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(10)), Paint()..color = const Color(0xFFFFEE58));
            c.drawRect(Rect.fromLTWH(r.left, r.top, r.width, h * 0.3), Paint()..color = const Color(0xFF66BB6A));
            for (var k = 0; k < 12; k++) {
              c.drawCircle(Offset(r.left + 20 + (k * 47 % (r.width - 30)), r.top + h * 0.45 + (k * 23 % math.max(1, (h * 0.5).round()))), 4,
                  Paint()..color = const Color(0xFFF9A825));
            }
            if (m.esponja > 0.02) dibujarEmoji(c, '✋', Offset(r.center.dx, r.top - 20), 40);
          case 2:
            final largo = 150 * (1 + m.resorte * 0.6);
            final arriba = 290 - largo;
            c.drawRect(Rect.fromLTWH(ce.dx - 60, arriba - 14, 120, 14), Paint()..color = const Color(0xFF607D8B));
            final pr = Path()..moveTo(ce.dx, arriba);
            for (var k = 1; k <= 14; k++) {
              pr.lineTo(ce.dx + (k.isEven ? -34 : 34), arriba + largo * k / 14);
            }
            c.drawPath(
                pr,
                Paint()
                  ..color = const Color(0xFF78909C)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 6
                  ..strokeJoin = StrokeJoin.round);
          case 3:
            final sep = m.separacion * 40;
            final hoja = Rect.fromCenter(center: ce, width: 260, height: 190);
            if (!m.cortado) {
              c.drawRect(hoja, Paint()..color = Colors.white);
              for (var k = 1; k < 7; k++) {
                c.drawLine(Offset(hoja.left + 10, hoja.top + k * 26.0), Offset(hoja.right - 10, hoja.top + k * 26.0), Paint()..color = const Color(0x4442A5F5));
              }
            } else {
              c.drawRect(Rect.fromLTWH(hoja.left, hoja.top - sep, hoja.width, hoja.height / 2), Paint()..color = Colors.white);
              c.drawRect(Rect.fromLTWH(hoja.left, hoja.center.dy + sep, hoja.width, hoja.height / 2), Paint()..color = Colors.white);
            }
            if (m.corte.length > 1 && !m.cortado) {
              final p = Path()..moveTo(m.corte.first.dx, m.corte.first.dy);
              for (final q in m.corte.skip(1)) {
                p.lineTo(q.dx, q.dy);
              }
              c.drawPath(
                  p,
                  Paint()
                    ..color = Colors.black54
                    ..style = PaintingStyle.stroke
                    ..strokeWidth = 2);
              dibujarEmoji(c, '✂️', m.corte.last, 34);
            }
          case 4:
            if (!m.vasoRoto) {
              final y = m.vasoCae ? m.vasoY : m.vasoAlto * 170;
              final r = Rect.fromLTWH(ce.dx - 40, 290 - 110 - y, 80, 110);
              c.drawPath(
                  Path()
                    ..moveTo(r.left, r.top)
                    ..lineTo(r.right, r.top)
                    ..lineTo(r.right - 10, r.bottom)
                    ..lineTo(r.left + 10, r.bottom)
                    ..close(),
                  Paint()..color = const Color(0x99B3E5FC));
              c.drawRect(Rect.fromLTWH(r.left + 8, r.top + 6, 8, 80), Paint()..color = Colors.white70);
              if (m.vasoAlto > 0.05 && !m.vasoCae) dibujarEmoji(c, '✋', Offset(r.center.dx, r.top - 16), 36);
            } else {
              final k0 = math.min(1.0, m.tiempo);
              for (final (o, v, g) in m.vidrios) {
                c.save();
                c.translate(o.dx + v.dx * 0.6 * k0, 288 + math.min(0, v.dy * 0.2));
                c.rotate(g);
                c.drawPath(
                    Path()
                      ..moveTo(0, -8)
                      ..lineTo(10, 4)
                      ..lineTo(-6, 6)
                      ..close(),
                    Paint()..color = const Color(0xCCB3E5FC));
                c.restore();
              }
            }
          case 5:
            final p = Path();
            for (var k = 0; k <= 40; k++) {
              final a = k / 40 * math.pi * 2;
              var r = 80.0;
              for (final h in m.huellas) {
                final ah = math.atan2(h.dy, h.dx);
                var d = (a - ah).abs();
                if (d > math.pi) d = 2 * math.pi - d;
                r += math.cos(d * 3) * 5 * math.exp(-d * 2);
              }
              r = r.clamp(30, 140);
              final q = ce + Offset(math.cos(a) * r * 1.2, math.sin(a) * r * 0.85);
              k == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
            }
            c.drawPath(p..close(), Paint()..color = const Color(0xFF66BB6A));
            for (final h in m.huellas.take(30)) {
              c.drawCircle(ce + h * 0.7, 6, Paint()..color = const Color(0x5533691E));
            }
        }
        final mat = m.material;
        textoJuego(c, '${mat.emoji} ${mat.nombre}', const Offset(anchoJuego / 2, 22), tam: 15, fondo: const Color(0xCC5D4037));
        if (m.hechos.contains(m.sel)) textoJuego(c, '✅ ${mat.resultado}', const Offset(anchoJuego / 2, 320), tam: 14, fondo: const Color(0xCC2E7D32));
      }),
    ];

Widget labTransformaMateriales(String actividad, {Color color = const Color(0xFFE53935)}) => PantallaMiniJuego<ModeloManipula>(
      actividad: actividad,
      titulo: 'Transforma los materiales',
      seccion: '4. Laboratorio',
      color: color,
      crearModelo: ModeloManipula.new,
      capas: capasManipula,
      aprendizaje: 'Algunos materiales regresan a su forma (liga, esponja, resorte); otros cambian su forma para siempre (papel cortado, vidrio roto).',
      alArrastrar: (m, p) => m.arrastrar(p),
      alSoltar: (m) => m.soltar(),
      control: AccionControl.arrastrar,
      meta: 'Estira, aplasta, corta, rompe y moldea.',
      controles: (context, m) => !m.jugando
          ? const SizedBox()
          : Wrap(spacing: 4, runSpacing: 4, children: [
              if (m.preguntando) ...[
                ChipEle(texto: '↩️ Sí regresa a su forma', activo: true, color: const Color(0xFF00ACC1), onTap: () => m.responder(true)),
                ChipEle(texto: '⛔ Ya no regresa', activo: true, color: const Color(0xFFE53935), onTap: () => m.responder(false)),
              ] else ...[
                for (var i = 0; i < materialesManipulables.length; i++)
                  ChipEle(
                    texto: '${materialesManipulables[i].emoji} ${materialesManipulables[i].nombre.split(' ').first}${m.hechos.contains(i) ? ' ✅' : ''}',
                    activo: m.sel == i,
                    color: const Color(0xFF8D6E63),
                    onTap: () => m.elegir(i),
                  ),
                if (m.sel == 5 && m.moldeada)
                  Parpadeo(activo: true, child: ChipEle(texto: '🟢 Hacer bolita otra vez', activo: true, color: const Color(0xFF43A047), onTap: m.hacerBolita)),
              ],
            ]),
    );

// ===========================================================================
// Juego (Flame): La banda de los cambios
// ===========================================================================

class CambioEnBanda {
  CambioEnBanda(this.antes, this.despues, this.nombre, this.permanente, this.senal, this.x);
  final String antes, despues, nombre, senal;
  final bool permanente;
  double x;
  bool sellado = false, contado = false;
  bool get transformado => x >= ModeloBanda.xMaquina;
}

const _cambiosBanda = [
  ('🥚', '🍳', 'Huevo frito', true, 'Cambió su color y textura'),
  ('📄', '🔥', 'Papel quemado', true, 'Salió humo y quedó ceniza'),
  ('🔩', '🟤', 'Clavo oxidado', true, 'Apareció óxido'),
  ('🥛', '🤢', 'Leche agria', true, 'Cambió su olor'),
  ('🧪', '🫧', 'Vinagre con bicarbonato', true, 'Se formó un gas'),
  ('🪵', '🔥', 'Madera que arde', true, 'Libera luz y calor'),
  ('🌽', '🍿', 'Maíz que revienta', true, 'Ya no regresa a ser grano'),
  ('🧊', '💧', 'Hielo derretido', false, 'Puede volver a congelarse'),
  ('🍫', '🫕', 'Chocolate fundido', false, 'Se vuelve a endurecer'),
  ('🟢', '🟩', 'Plastilina aplastada', false, 'Se puede volver a moldear'),
  ('👕', '🧺', 'Camisa doblada', false, 'Se puede desdoblar'),
  ('🎈', '💨', 'Globo desinflado', false, 'Se puede volver a inflar'),
];

class ModeloBanda extends ModeloJuego {
  static const meta = 12;
  static const xMaquina = 260.0, yBanda = 220.0;
  final banda = <CambioEnBanda>[];
  double tiempo = 0, _aparecer = 0;
  int _siguiente = 0;
  String? ultimo;

  double get velocidad => 55 + math.min(45, puntos * 4.0);

  @override
  void reiniciar() {
    banda.clear();
    tiempo = 0;
    _aparecer = 0;
    _siguiente = azar.nextInt(_cambiosBanda.length);
    ultimo = null;
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    _aparecer -= dt;
    if (_aparecer <= 0) {
      final d = _cambiosBanda[_siguiente % _cambiosBanda.length];
      _siguiente += 5;
      banda.add(CambioEnBanda(d.$1, d.$2, d.$3, d.$4, d.$5, -30));
      _aparecer = 2.6 - math.min(1.0, puntos * 0.08);
    }
    for (final o in [...banda]) {
      o.x += velocidad * dt;
      if (o.x > anchoJuego + 30) {
        banda.remove(o);
        if (!o.sellado && !o.contado) {
          if (o.permanente) {
            errores++;
            ultimo = '😮 Se te pasó: «${o.nombre}» era permanente (${o.senal.toLowerCase()}).';
          } else {
            puntos++;
            ultimo = '✅ «${o.nombre}» era temporal: ${o.senal.toLowerCase()}.';
          }
          notifyListeners();
          if (puntos >= meta) return terminar(true);
        }
      }
    }
  }

  void tocar(Offset p) {
    if (!jugando) return;
    for (final o in banda) {
      if ((Offset(o.x, yBanda - 30) - p).distance < 42 && !o.sellado) {
        if (!o.transformado) {
          ultimo = '⏳ Espera a que pase por la máquina para ver el cambio.';
          notifyListeners();
          return;
        }
        o.sellado = true;
        o.contado = true;
        if (o.permanente) {
          puntos++;
          ultimo = '⛔ ¡Bien! «${o.nombre}»: ${o.senal.toLowerCase()}.';
          efecto(Offset(o.x, yBanda - 60), const Color(0xFFE53935), '⛔ Permanente');
        } else {
          errores++;
          ultimo = '🤔 «${o.nombre}» es temporal: ${o.senal.toLowerCase()}. No lo selles.';
          efecto(Offset(o.x, yBanda - 60), const Color(0xFF9E9E9E), 'Era temporal');
        }
        notifyListeners();
        if (puntos >= meta) terminar(true);
        return;
      }
    }
  }

  @override
  int get estrellas => errores <= 2 ? 3 : (errores <= 5 ? 2 : 1);

  @override
  String get marcador => '⛔ Cambios revisados: $puntos/$meta\n❌ Errores: $errores';

  @override
  String get mensaje {
    if (terminado) return '¡Inspector experto! Los cambios permanentes forman materiales nuevos: hay señales como humo, gas, color u olor nuevos.';
    if (!jugando) return 'Los objetos pasan por la máquina y cambian. Toca y sella ⛔ solo los que tuvieron un cambio permanente. Deja pasar los temporales.';
    return ultimo ?? 'Busca las señales: humo, gas, cambio de color u olor… ¡Sella los permanentes!';
  }
}

List<Component> capasBanda(ModeloBanda m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xFF37474F));
        // Banda
        c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(0, ModeloBanda.yBanda, anchoJuego, 26), const Radius.circular(13)),
            Paint()..color = const Color(0xFF212121));
        for (var k = 0; k < 20; k++) {
          final x = (k * 36 + m.tiempo * m.velocidad) % (anchoJuego + 36) - 18;
          c.drawLine(
              Offset(x, ModeloBanda.yBanda + 4),
              Offset(x, ModeloBanda.yBanda + 22),
              Paint()
                ..color = const Color(0xFF616161)
                ..strokeWidth = 3);
        }
        for (var k = 0; k < 9; k++) {
          c.drawCircle(Offset(30 + k * 70.0, ModeloBanda.yBanda + 13), 9, Paint()..color = const Color(0xFF757575));
        }
        // Máquina
        const xm = ModeloBanda.xMaquina;
        c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(xm - 60, 60, 120, 120), const Radius.circular(14)), Paint()..color = const Color(0xFF7E57C2));
        c.drawRect(const Rect.fromLTWH(xm - 60, 170, 120, 50), Paint()..color = const Color(0x557E57C2));
        textoJuego(c, '⚙️ Máquina de cambios', const Offset(xm, 80), tam: 12, fondo: const Color(0xFF512DA8));
        for (var k = 0; k < 3; k++) {
          c.drawCircle(Offset(xm - 30 + k * 30.0, 130), 10 + 2 * math.sin(m.tiempo * 6 + k),
              Paint()..color = [const Color(0xFFFF7043), const Color(0xFFFFCA28), const Color(0xFF4FC3F7)][k]);
        }
        textoJuego(c, 'Toca para sellar ⛔ los permanentes', const Offset(anchoJuego / 2 + 90, 320), tam: 12, fondo: const Color(0x99000000));
      }),
      CapaJuego((c) {
        for (final o in m.banda) {
          final p = Offset(o.x, ModeloBanda.yBanda - 30);
          dibujarEmoji(c, o.transformado ? o.despues : o.antes, p, 40);
          if (o.transformado) {
            textoJuego(c, o.nombre, p.translate(0, -36), tam: 10, fondo: const Color(0xAA000000));
            if (o.permanente && !o.sellado) {
              for (var k = 0; k < 3; k++) {
                c.drawCircle(p.translate(-10 + k * 10.0, -50 - ((m.tiempo * 30 + k * 8) % 20)), 3, Paint()..color = Colors.white54);
              }
            }
          }
          if (o.sellado) {
            c.drawCircle(
                p,
                26,
                Paint()
                  ..color = o.permanente ? const Color(0xFFE53935) : const Color(0xFF9E9E9E)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 5);
          }
        }
      }, priority: 5),
    ];

Widget juegoBandaCambios(String actividad, {Color color = const Color(0xFFE53935)}) => PantallaMiniJuego<ModeloBanda>(
      actividad: actividad,
      titulo: 'La banda de los cambios',
      seccion: '6. Juego',
      color: color,
      crearModelo: ModeloBanda.new,
      capas: capasBanda,
      aprendizaje: 'Un cambio permanente forma un material nuevo: hay señales como humo, gas, cambio de color u olor. No regresa.',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'Sella solo los cambios permanentes.',
    );
