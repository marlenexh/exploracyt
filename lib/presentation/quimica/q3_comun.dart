import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart';

/// Química · Tema 3: piezas comunes (marco de pantalla, dibujos de los
/// materiales que cambian y la historia cotidiana animada).

/// Marco de las pantallas del tema: Zati arriba a la izquierda, un panel
/// debajo, el lienzo grande a la derecha y una fila de controles abajo.
Widget marcoQ3({
  required String seccion,
  required String titulo,
  required Color color,
  required String zati,
  required String tituloPanel,
  required Widget panel,
  required Widget centro,
  IconData icono = Icons.science_rounded,
  Widget? abajo,
  VoidCallback? alTerminar,
  double altoZati = 176,
}) =>
    Escenario(
      velo: 0.08,
      colorVelo: color,
      children: [
        encabezadoEle(seccion, titulo, color),
        Positioned(left: 8, top: 60, width: 230, height: altoZati, child: GloboZatiEle(zati, tam: 12.5)),
        Positioned(
          left: 8,
          top: 66 + altoZati,
          width: 230,
          height: 408 - altoZati,
          child: PanelEle(titulo: tituloPanel, icono: icono, color: color, child: SingleChildScrollView(child: panel)),
        ),
        Positioned(left: 244, top: 60, width: 608, height: 350, child: ClipRRect(borderRadius: BorderRadius.circular(18), child: centro)),
        if (abajo != null) Positioned(left: 244, top: 416, width: alTerminar == null ? 608 : 436, height: 58, child: abajo),
        if (alTerminar != null) Positioned(left: 690, top: 420, child: BotonSiguiente(texto: 'Terminar', onTap: alTerminar)),
        const BotonVolverEscena(),
      ],
    );

/// Una línea de la tabla de resultados.
Widget filaResultado(String emoji, String texto, String resultado, Color color) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 4),
        Expanded(child: Text(texto, style: const TextStyle(fontSize: 11.5, height: 1.15, fontWeight: FontWeight.w600))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(color: aclarar(color, 0.75), borderRadius: BorderRadius.circular(8)),
          child: Text(resultado, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w900, color: oscurecer(color, 0.35))),
        ),
      ]),
    );

/// Botón pequeño de acción para las filas de controles.
Widget botonAccion(String texto, Color color, VoidCallback? onTap, {bool parpadea = false}) => Padding(
      padding: const EdgeInsets.only(right: 6, bottom: 4),
      child: Parpadeo(
        activo: parpadea && onTap != null,
        periodo: const Duration(milliseconds: 1300),
        child: Tooltip(message: texto, child: ChipEle(texto: texto, activo: onTap != null, color: color, onTap: onTap ?? () {})),
      ),
    );

// ===========================================================================
// Dibujos de los materiales
// ===========================================================================

Paint _p(Color c) => Paint()..color = c;

/// Charco de líquido (elipse con brillo).
void charco(Canvas c, Offset base, double ancho, Color color) {
  final r = Rect.fromCenter(center: base.translate(0, -ancho * 0.07), width: ancho, height: ancho * 0.22);
  c.drawOval(r, _p(color));
  c.drawOval(Rect.fromCenter(center: r.center.translate(-ancho * 0.15, -ancho * 0.03), width: ancho * 0.3, height: ancho * 0.06), _p(Colors.white38));
}

/// Un bloque que se derrite: [u] 0 = sólido, 1 = charco. [base] es el punto
/// de apoyo (centro de abajo).
void bloqueQueSeDerrite(Canvas c, Offset base, double tam, double u, Color color, {Color? brillo, bool cuadros = false, double alto = 1}) {
  final ancho = tam * (1 + u * 0.9);
  final h = tam * alto * (1 - u * 0.86);
  final r = RRect.fromRectAndRadius(Rect.fromLTWH(base.dx - ancho / 2, base.dy - h, ancho, h), Radius.circular(4 + u * h * 0.5));
  if (u > 0.05) charco(c, base, ancho * (0.9 + u * 0.4), color.withValues(alpha: 0.9));
  c.drawRRect(r, _p(color));
  if (cuadros && u < 0.6) {
    final l = Paint()
      ..color = Colors.black.withValues(alpha: 0.22 * (1 - u / 0.6))
      ..strokeWidth = 1.5;
    for (var k = 1; k < 3; k++) {
      c.drawLine(Offset(r.left + ancho * k / 3, r.top + 3), Offset(r.left + ancho * k / 3, r.bottom - 3), l);
    }
    c.drawLine(Offset(r.left + 3, r.top + h / 2), Offset(r.right - 3, r.top + h / 2), l);
  }
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(r.left + 4, r.top + 3, ancho * 0.3, math.max(2, h * 0.25)), const Radius.circular(3)),
      _p((brillo ?? Colors.white).withValues(alpha: 0.35)));
  // Gotas que escurren
  if (u > 0.2 && u < 0.95) {
    for (var k = 0; k < 2; k++) {
      final x = r.left + ancho * (0.25 + k * 0.5);
      c.drawCircle(Offset(x, r.bottom + 3 + k * 2), 3 + u * 2, _p(color));
    }
  }
}

/// Huevo: [u] 0 = crudo (en el cascarón abierto), 1 = cocido (estrellado).
void huevo(Canvas c, Offset centro, double tam, double u) {
  final clara = Color.lerp(const Color(0x88FFFFFF), Colors.white, u)!;
  final path = Path();
  for (var k = 0; k <= 24; k++) {
    final a = k / 24 * math.pi * 2;
    final rr = tam * (0.55 + 0.08 * math.sin(a * 3) + 0.05 * math.cos(a * 5));
    final p = centro + Offset(math.cos(a) * rr, math.sin(a) * rr * 0.62);
    k == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
  }
  path.close();
  c.drawPath(path, _p(clara));
  if (u > 0.5) {
    c.drawPath(
        path,
        Paint()
          ..color = const Color(0xFFD7A15A).withValues(alpha: (u - 0.5) * 1.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3);
  }
  c.drawCircle(centro.translate(-tam * 0.05, -tam * 0.05), tam * 0.2, _p(Color.lerp(const Color(0xFFFFC107), const Color(0xFFFFA000), u)!));
  c.drawCircle(centro.translate(-tam * 0.11, -tam * 0.11), tam * 0.06, _p(Colors.white70));
}

/// Masa de pan (u = 0) que se vuelve pan horneado (u = 1).
void pan(Canvas c, Offset base, double tam, double u) {
  final ancho = tam * (1 + u * 0.35), alto = tam * (0.45 + u * 0.3);
  final r = Rect.fromLTWH(base.dx - ancho / 2, base.dy - alto, ancho, alto);
  final color = Color.lerp(const Color(0xFFF3E5C8), const Color(0xFFC77B30), u)!;
  c.drawRRect(RRect.fromRectAndCorners(r, topLeft: Radius.circular(alto), topRight: Radius.circular(alto)), _p(color));
  if (u > 0.4) {
    final l = Paint()
      ..color = const Color(0xFFF5D9A8).withValues(alpha: (u - 0.4) * 1.6)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var k = 0; k < 3; k++) {
      final x = r.left + ancho * (0.28 + k * 0.22);
      c.drawLine(Offset(x - 6, r.top + alto * 0.25), Offset(x + 6, r.top + alto * 0.45), l);
    }
  }
}

/// Vela de cera que se derrite.
void cera(Canvas c, Offset base, double tam, double u, {bool mecha = true}) {
  bloqueQueSeDerrite(c, base, tam * 0.6, u, const Color(0xFFFFF59D), alto: 1.6);
  if (mecha && u < 0.5) {
    final top = base.dy - tam * 0.6 * 1.6 * (1 - u * 0.86);
    c.drawLine(
        Offset(base.dx, top),
        Offset(base.dx, top - 8),
        Paint()
          ..color = const Color(0xFF424242)
          ..strokeWidth = 2);
  }
}

/// Dibuja el material de [clave] con transformación [u].
void dibujarMaterial(Canvas c, String clave, Offset base, double tam, double u) {
  switch (clave) {
    case 'hielo':
      bloqueQueSeDerrite(c, base, tam, u, Color.lerp(const Color(0xFFB3E5FC), const Color(0xFF4FC3F7), u)!.withValues(alpha: 0.92));
    case 'cera':
      cera(c, base, tam, u);
    case 'chocolate':
      bloqueQueSeDerrite(c, base, tam, u, const Color(0xFF6D4C41), cuadros: true, alto: 0.55, brillo: const Color(0xFFBCAAA4));
    case 'huevo':
      huevo(c, base.translate(0, -tam * 0.25), tam, u);
    case 'pan':
      pan(c, base, tam, u);
  }
}

/// Sol con rayos que giran.
void sol(Canvas c, Offset p, double r, double t, {double fuerza = 1}) {
  c.drawCircle(p, r * (1.5 + 0.1 * math.sin(t * 3)), _p(const Color(0xFFFFEB3B).withValues(alpha: 0.25 * fuerza)));
  final rayo = Paint()
    ..color = const Color(0xFFFFC107)
    ..strokeWidth = 3
    ..strokeCap = StrokeCap.round;
  for (var k = 0; k < 10; k++) {
    final a = k / 10 * math.pi * 2 + t * 0.6;
    c.drawLine(p + Offset(math.cos(a), math.sin(a)) * r * 1.15, p + Offset(math.cos(a), math.sin(a)) * r * (1.45 + 0.15 * fuerza), rayo);
  }
  c.drawCircle(p, r, _p(const Color(0xFFFFD54F)));
}

/// Termómetro con la temperatura en °C (rango −20 a 110).
void termometro(Canvas c, Offset abajo, double alto, double grados, {double min = -20, double max = 110}) {
  final f = ((grados - min) / (max - min)).clamp(0.0, 1.0);
  final tubo = RRect.fromRectAndRadius(Rect.fromLTWH(abajo.dx - 6, abajo.dy - alto, 12, alto), const Radius.circular(6));
  c.drawRRect(tubo, _p(Colors.white));
  final color = Color.lerp(const Color(0xFF29B6F6), const Color(0xFFE53935), f)!;
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(abajo.dx - 3, abajo.dy - alto * f, 6, alto * f), const Radius.circular(3)), _p(color));
  c.drawCircle(abajo.translate(0, 6), 10, _p(color));
  c.drawRRect(
      tubo,
      Paint()
        ..color = Colors.black26
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5);
  textoEn(c, '${grados.round()} °C', abajo.translate(0, -alto - 12), tam: 12, color: Colors.white, fondo: color);
}

/// Partículas iguales (misma composición) ordenadas ([u] = 0) o sueltas ([u] = 1).
void particulasMaterial(Canvas c, Rect r, double t, double u, Color color, {int n = 16, bool nuevas = false, Color? colorNuevo}) {
  for (var i = 0; i < n; i++) {
    final ix = i % 4, iy = i ~/ 4;
    final ordenada = Offset(r.left + r.width * (0.2 + ix * 0.2), r.bottom - r.height * (0.15 + iy * 0.17));
    final ang = t * (0.8 + (i % 5) * 0.2) + i;
    final suelta = Offset(r.left + r.width * (0.15 + ((i * 37) % 70) / 100), r.bottom - r.height * (0.12 + ((i * 53) % 30) / 100)) +
        Offset(math.cos(ang), math.sin(ang)) * 6;
    final vib = Offset(math.sin(t * 20 + i), math.cos(t * 18 + i)) * 1.2;
    final p = Offset.lerp(ordenada + vib, suelta, u)!;
    final col = nuevas && colorNuevo != null && i.isEven ? Color.lerp(color, colorNuevo, u)! : color;
    c.drawCircle(p, 7, _p(col));
    c.drawCircle(p.translate(-2, -2), 2.2, _p(Colors.white60));
    if (nuevas && i.isEven && u > 0.5) c.drawCircle(p.translate(7, 0), 4, _p(colorNuevo ?? color));
  }
}

// ===========================================================================
// Historia cotidiana animada (inicio de las misiones 1 y 2)
// ===========================================================================

typedef DibujoEscena = void Function(Canvas c, Size s, double t, double u);

class EscenaCotidiana {
  const EscenaCotidiana({
    required this.titulo,
    required this.narracion,
    required this.accion,
    required this.dibujar,
    this.pregunta,
    this.opciones = const [],
    this.correcta = 0,
    this.explicacion = '',
  });
  final String titulo, narracion, accion, explicacion;
  final DibujoEscena dibujar;
  final String? pregunta;
  final List<String> opciones;
  final int correcta;
}

class HistoriaCotidiana extends StatefulWidget {
  const HistoriaCotidiana({
    super.key,
    required this.actividad,
    required this.titulo,
    required this.color,
    required this.escenas,
    required this.mensajeFinal,
  });
  final String actividad, titulo, mensajeFinal;
  final Color color;
  final List<EscenaCotidiana> escenas;
  @override
  State<HistoriaCotidiana> createState() => HistoriaCotidianaState();
}

class HistoriaCotidianaState extends State<HistoriaCotidiana> with SingleTickerProviderStateMixin {
  int i = 0;
  int? elegida;
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))..addListener(() => setState(() {}));
  bool _fin = false;

  EscenaCotidiana get escena => widget.escenas[i];
  bool get animada => anim.value >= 1;
  bool get resuelta => animada && (escena.pregunta == null || elegida == escena.correcta);
  bool get ultima => i == widget.escenas.length - 1;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void actuar() {
    HapticFeedback.lightImpact();
    anim.forward(from: 0);
  }

  void responder(int k) {
    HapticFeedback.selectionClick();
    setState(() => elegida = k);
  }

  void siguiente() {
    if (ultima) return terminar();
    setState(() {
      i++;
      elegida = null;
    });
    anim.value = 0;
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context, actividad: widget.actividad, estrellas: 3, titulo: '¡${widget.titulo}!', mensaje: widget.mensajeFinal);
  }

  @override
  Widget build(BuildContext context) {
    final e = escena;
    final zati = !animada
        ? e.narracion
        : e.pregunta == null
            ? e.explicacion
            : elegida == null
                ? e.pregunta!
                : elegida == e.correcta
                    ? '✅ ${e.explicacion}'
                    : '🤔 Mira otra vez la escena. ${e.pregunta}';
    return marcoQ3(
      seccion: 'Situación',
      titulo: widget.titulo,
      color: widget.color,
      zati: zati,
      tituloPanel: 'Escena ${i + 1} de ${widget.escenas.length}: ${e.titulo}',
      icono: Icons.auto_stories_rounded,
      panel: animada && e.pregunta != null
          ? PreguntaQ3(
              titulo: e.pregunta!,
              opciones: e.opciones,
              color: widget.color,
              elegida: elegida == e.correcta ? elegida : null,
              onElegir: resuelta ? (_) {} : responder,
            )
          : Text(animada ? e.explicacion : 'Presiona el botón de abajo para ver qué pasa.', style: const TextStyle(fontSize: 13, height: 1.25)),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorEscena(e.dibujar, t, Curves.easeInOut.transform(anim.value)), size: Size.infinite)),
      abajo: Wrap(children: [
        if (!animada) botonAccion(e.accion, widget.color, anim.isAnimating ? null : actuar, parpadea: true),
        if (resuelta) botonAccion(ultima ? '¡Listo!' : 'Siguiente escena ▶', ColoresJuego.correcto, siguiente, parpadea: true),
      ]),
    );
  }
}

class _PintorEscena extends CustomPainter {
  _PintorEscena(this.dibujo, this.t, this.u);
  final DibujoEscena dibujo;
  final double t, u;
  @override
  void paint(Canvas c, Size s) => dibujo(c, s, t, u);
  @override
  bool shouldRepaint(covariant _PintorEscena o) => true;
}

// ---------------------------------------------------------------------------
// Fondos de escenas
// ---------------------------------------------------------------------------

void cieloYSuelo(Canvas c, Size s, {Color cielo = const Color(0xFF81D4FA), Color suelo = const Color(0xFF9CCC65), double horizonte = 0.72}) {
  c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [cielo, aclarar(cielo, 0.6)]).createShader(Offset.zero & s));
  c.drawRect(Rect.fromLTWH(0, s.height * horizonte, s.width, s.height * (1 - horizonte)), _p(suelo));
}

/// Cocina: pared, azulejos y barra.
void cocina(Canvas c, Size s) {
  c.drawRect(Offset.zero & s, _p(const Color(0xFFFFF3E0)));
  final az = Paint()
    ..color = const Color(0x22FF8A65)
    ..style = PaintingStyle.stroke;
  for (var x = 0.0; x < s.width; x += 34) {
    for (var y = 0.0; y < s.height * 0.7; y += 34) {
      c.drawRect(Rect.fromLTWH(x, y, 34, 34), az);
    }
  }
  c.drawRect(Rect.fromLTWH(0, s.height * 0.7, s.width, s.height * 0.3), _p(const Color(0xFF8D6E63)));
  c.drawRect(Rect.fromLTWH(0, s.height * 0.7, s.width, 10), _p(const Color(0xFFBCAAA4)));
}

/// Estufa con parrilla y flama.
void estufa(Canvas c, Offset base, double ancho, double t, {bool encendida = true}) {
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(base.dx - ancho / 2, base.dy - 14, ancho, 14), const Radius.circular(4)), _p(const Color(0xFF455A64)));
  if (encendida) {
    for (var k = 0; k < 5; k++) {
      final x = base.dx - ancho * 0.3 + k * ancho * 0.15;
      final h = 10 + 5 * math.sin(t * 12 + k);
      c.drawPath(
          Path()
            ..moveTo(x - 5, base.dy - 14)
            ..quadraticBezierTo(x, base.dy - 14 - h * 2, x + 5, base.dy - 14)
            ..close(),
          _p(k.isEven ? const Color(0xFF42A5F5) : const Color(0xFFFF7043)));
    }
  }
}

/// Sartén.
void sarten(Canvas c, Offset centro, double ancho) {
  c.drawOval(Rect.fromCenter(center: centro, width: ancho, height: ancho * 0.3), _p(const Color(0xFF37474F)));
  c.drawOval(Rect.fromCenter(center: centro.translate(0, -2), width: ancho * 0.88, height: ancho * 0.24), _p(const Color(0xFF263238)));
  c.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(centro.dx + ancho / 2 - 4, centro.dy - 4, ancho * 0.45, 8), const Radius.circular(4)), _p(const Color(0xFF5D4037)));
}

/// Refrigerador abierto con escarcha.
void refrigerador(Canvas c, Rect r, double t) {
  c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(12)), _p(const Color(0xFFECEFF1)));
  final dentro = r.deflate(10);
  c.drawRRect(RRect.fromRectAndRadius(dentro, const Radius.circular(8)), _p(const Color(0xFFB3E5FC)));
  for (var k = 1; k < 3; k++) {
    c.drawRect(Rect.fromLTWH(dentro.left, dentro.top + dentro.height * k / 3, dentro.width, 4), _p(Colors.white));
  }
  for (var k = 0; k < 8; k++) {
    final p = Offset(dentro.left + (k * 41 % dentro.width), dentro.top + ((t * 30 + k * 23) % dentro.height));
    dibujarEmoji(c, '❄️', p, 10);
  }
}

/// Niña o niño sencillo (cabeza, cuerpo y mochila).
void estudiante(Canvas c, Offset pies, double t, {bool caminando = false}) {
  final paso = caminando ? math.sin(t * 8) * 6 : 0.0;
  final linea = Paint()
    ..color = const Color(0xFF37474F)
    ..strokeWidth = 5
    ..strokeCap = StrokeCap.round;
  c.drawLine(pies.translate(-6, -30), pies.translate(-6 + paso, 0), linea);
  c.drawLine(pies.translate(6, -30), pies.translate(6 - paso, 0), linea);
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(pies.dx - 14, pies.dy - 66, 28, 38), const Radius.circular(9)), _p(const Color(0xFF26A69A)));
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(pies.dx - 24, pies.dy - 62, 12, 28), const Radius.circular(5)), _p(const Color(0xFFEF5350)));
  c.drawCircle(pies.translate(0, -80), 15, _p(const Color(0xFFFFCC80)));
  c.drawArc(Rect.fromCircle(center: pies.translate(0, -84), radius: 16), math.pi, math.pi, true, _p(const Color(0xFF5D4037)));
  c.drawCircle(pies.translate(-5, -80), 2, _p(Colors.black87));
  c.drawCircle(pies.translate(5, -80), 2, _p(Colors.black87));
}

/// Pregunta con opciones compactas (cabe en el panel lateral).
class PreguntaQ3 extends StatelessWidget {
  const PreguntaQ3({super.key, required this.titulo, required this.opciones, required this.onElegir, required this.color, this.elegida});
  final String titulo;
  final List<String> opciones;
  final ValueChanged<int> onElegir;
  final Color color;
  final int? elegida;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5, height: 1.15)),
        const SizedBox(height: 4),
        for (var i = 0; i < opciones.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Tooltip(
              message: opciones[i],
              child: Rebote(
                onTap: () => onElegir(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: elegida == i ? ColoresJuego.correcto : aclarar(color, 0.82),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: elegida == i ? ColoresJuego.correcto : color, width: 2),
                  ),
                  child: Text('${'ABC'[i % 3]}. ${opciones[i]}',
                      style: TextStyle(fontSize: 12, height: 1.15, fontWeight: FontWeight.w800, color: elegida == i ? Colors.white : oscurecer(color, 0.45))),
                ),
              ),
            ),
          ),
      ]);
}
