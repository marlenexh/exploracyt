import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'mis_descubrimientos_screen.dart' show LogrosVocacion, FondoPodio;
import 'profesiones_datos.dart';
import 'test_intereses_screen.dart' show BotonRegresar, areasIntereses, colorInteres;

/// Tamaño del diploma (se escala para caber en la pantalla y en la hoja).
const anchoDiploma = 1100.0, altoDiploma = 720.0;

/// Fecha corta del diploma (dd-mm-aaaa).
String fechaDiploma(DateTime d) => '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

/// El «Diploma estelar» (diseño B · Noche de estrellas).
class DiplomaEstelar extends StatelessWidget {
  const DiplomaEstelar({super.key, required this.nombre, required this.areas, required this.profesiones, required this.fecha});
  final String nombre;
  final List<String> areas;
  final List<ProfesionInfo> profesiones;
  final DateTime fecha;

  @override
  Widget build(BuildContext context) {
    final a = areas.take(2).toList();
    return SizedBox(
      width: anchoDiploma,
      height: altoDiploma,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: const Color(0xFFFFD54F), width: 12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(children: [
            const Positioned.fill(child: CustomPaint(painter: _PintorNoche())),
            Positioned(
              right: 26,
              bottom: 0,
              height: 220,
              child: Container(
                decoration: const BoxDecoration(boxShadow: [BoxShadow(color: Color(0x557E57C2), blurRadius: 40, spreadRadius: 10)]),
                child: Image.asset('assets/zati.png'),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(150, 36, 150, 30),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topCenter,
                  child: SizedBox(
                    width: anchoDiploma - 300,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text('DIPLOMA ESTELAR',
                          style: TextStyle(
                            fontFamily: 'LilitaOne',
                            fontSize: 76,
                            letterSpacing: 3,
                            foreground: Paint()
                              ..shader = const LinearGradient(colors: [Color(0xFFFFF176), Color(0xFFFFB300)]).createShader(const Rect.fromLTWH(0, 0, 700, 80)),
                            shadows: const [Shadow(color: Color(0xFFFF8F00), blurRadius: 18), Shadow(color: Color(0xFF8D5A00), offset: Offset(0, 4))],
                          )),
                      const Text('Una nueva estrella de la ciencia y la tecnología:',
                          style: TextStyle(color: Color(0xFFE1D5FF), fontSize: 24, fontWeight: FontWeight.w800, fontFamily: 'Fredoka')),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 120,
                        child: Stack(alignment: Alignment.center, children: [
                          const Positioned.fill(child: CustomPaint(painter: _PintorEstrellasNombre())),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 80),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(nombre,
                                  style: const TextStyle(
                                      fontFamily: 'LilitaOne',
                                      fontSize: 78,
                                      color: Colors.white,
                                      shadows: [Shadow(color: Color(0xFFB388FF), blurRadius: 24), Shadow(color: Color(0xFF7C4DFF), blurRadius: 8)])),
                            ),
                          ),
                        ]),
                      ),
                      const SizedBox(height: 14),
                      Text.rich(
                        TextSpan(children: [
                          const TextSpan(text: 'Recorriste el camino al futuro'),
                          if (a.isNotEmpty) ...[
                            const TextSpan(text: ' y tu constelación brilla en '),
                            for (var i = 0; i < a.length; i++) ...[
                              if (i > 0) const TextSpan(text: ' y '),
                              WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Icon(areasIntereses[a[i]]?.$3 ?? Icons.star_rounded, color: colorInteres(a[i]), size: 26)),
                              TextSpan(text: ' ${a[i]}', style: TextStyle(color: Color.lerp(colorInteres(a[i]), Colors.white, 0.35))),
                            ],
                          ],
                          const TextSpan(text: '. ¡Puedes llegar a ser…'),
                        ]),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, fontFamily: 'Fredoka', height: 1.35),
                      ),
                      const SizedBox(height: 20),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        for (final p in profesiones)
                          Container(
                            width: 220,
                            height: 150,
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0x553F2B8C),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: Color.lerp(p.color, Colors.white, 0.35)!, width: 4),
                              boxShadow: [BoxShadow(color: p.color.withValues(alpha: 0.35), blurRadius: 14)],
                            ),
                            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Text(p.emoji, style: const TextStyle(fontSize: 54)),
                              const SizedBox(height: 6),
                              Text(p.nombre,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19, height: 1.05, fontFamily: 'Fredoka')),
                            ]),
                          ),
                      ]),
                      const SizedBox(height: 30),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        _firma('Zati', 'Guía de exploración'),
                        const SizedBox(width: 90),
                        _firma(fechaDiploma(fecha), 'Fecha'),
                      ]),
                    ]),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _firma(String arriba, String abajo) => SizedBox(
        width: 230,
        child: Column(children: [
          Text(arriba, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 32, color: Colors.white)),
          Container(height: 3, color: const Color(0xFFFFD54F)),
          const SizedBox(height: 4),
          Text(abajo, style: const TextStyle(color: Color(0xFFE1D5FF), fontWeight: FontWeight.w800, fontSize: 18, fontFamily: 'Fredoka')),
        ]),
      );
}

/// Cielo de noche con planetas, cohete y estrellas.
class _PintorNoche extends CustomPainter {
  const _PintorNoche();
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height;
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader =
              const RadialGradient(center: Alignment(0, -0.3), radius: 1.1, colors: [Color(0xFF3D2A8C), Color(0xFF1E1458)]).createShader(Offset.zero & s));
    final r = math.Random(11);
    for (var i = 0; i < 60; i++) {
      c.drawCircle(Offset(r.nextDouble() * w, r.nextDouble() * h), 0.8 + r.nextDouble() * 1.6,
          Paint()..color = Colors.white.withValues(alpha: 0.4 + r.nextDouble() * 0.5));
    }
    // planeta con anillo (arriba a la izquierda)
    final pc = Offset(w * 0.11, h * 0.24);
    c.drawCircle(
        pc, 66, Paint()..shader = const LinearGradient(colors: [Color(0xFFFFAB91), Color(0xFFFF7043)]).createShader(Rect.fromCircle(center: pc, radius: 66)));
    c.save();
    c.translate(pc.dx, pc.dy);
    c.rotate(-0.3);
    c.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 230, height: 60),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 9
          ..color = const Color(0xFFFFE0B2));
    c.restore();
    c.drawArc(Rect.fromCircle(center: pc, radius: 66), math.pi * 1.05, math.pi * 0.9, true,
        Paint()..shader = const LinearGradient(colors: [Color(0xFFFFAB91), Color(0xFFFF7043)]).createShader(Rect.fromCircle(center: pc, radius: 66)));
    // planeta morado y Tierra (derecha)
    c.drawCircle(Offset(w * 0.9, h * 0.22), 30, Paint()..color = const Color(0xFFCE93D8));
    final t = Offset(w * 0.91, h * 0.46);
    c.drawCircle(t, 52, Paint()..color = const Color(0xFF4FC3F7));
    c.drawPath(
        Path()
          ..moveTo(t.dx - 26, t.dy - 6)
          ..quadraticBezierTo(t.dx, t.dy - 40, t.dx + 22, t.dy - 6)
          ..quadraticBezierTo(t.dx + 4, t.dy + 10, t.dx - 26, t.dy - 6),
        Paint()..color = const Color(0xFF43A047));
    // cohete (abajo a la izquierda)
    c.save();
    c.translate(w * 0.12, h * 0.7);
    c.rotate(0.55);
    final cuerpo = Path()
      ..moveTo(0, -70)
      ..quadraticBezierTo(32, -30, 26, 40)
      ..lineTo(-26, 40)
      ..quadraticBezierTo(-32, -30, 0, -70)
      ..close();
    c.drawPath(cuerpo, Paint()..color = Colors.white);
    c.drawCircle(const Offset(0, -12), 13, Paint()..color = const Color(0xFF29B6F6));
    c.drawCircle(
        const Offset(0, -12),
        13,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = const Color(0xFF455A64));
    for (final d in [-1.0, 1.0]) {
      c.drawPath(
          Path()
            ..moveTo(d * 24, 10)
            ..lineTo(d * 46, 50)
            ..lineTo(d * 22, 40)
            ..close(),
          Paint()..color = const Color(0xFFE53935));
    }
    c.drawPath(
        Path()
          ..moveTo(-16, 42)
          ..lineTo(0, 92)
          ..lineTo(16, 42)
          ..close(),
        Paint()..color = const Color(0xFFFFB300));
    c.restore();
  }

  @override
  bool shouldRepaint(_PintorNoche old) => false;
}

/// Cuatro estrellas unidas con puntos alrededor del nombre.
class _PintorEstrellasNombre extends CustomPainter {
  const _PintorEstrellasNombre();
  @override
  void paint(Canvas c, Size s) {
    final pts = [
      Offset(s.width * 0.1, s.height * 0.1),
      Offset(s.width * 0.07, s.height * 0.9),
      Offset(s.width * 0.9, s.height * 0.1),
      Offset(s.width * 0.93, s.height * 0.9)
    ];
    final punto = Paint()..color = Colors.white60;
    for (final (a, b) in [(pts[0], pts[1]), (pts[2], pts[3])]) {
      for (var k = 1; k < 10; k += 2) {
        c.drawCircle(Offset.lerp(a, b, k / 10)!, 1.8, punto);
      }
    }
    for (final p in pts) {
      final path = Path();
      for (var i = 0; i < 10; i++) {
        final an = -math.pi / 2 + i * math.pi / 5;
        final rr = i.isEven ? 16.0 : 7.0;
        final q = p + Offset(math.cos(an), math.sin(an)) * rr;
        i == 0 ? path.moveTo(q.dx, q.dy) : path.lineTo(q.dx, q.dy);
      }
      c.drawPath(path..close(), Paint()..color = const Color(0xFFFFD54F));
    }
  }

  @override
  bool shouldRepaint(_PintorEstrellasNombre old) => false;
}

/// Pantalla del diploma con los botones de descargar e imprimir.
class DiplomaScreen extends StatefulWidget {
  const DiplomaScreen({super.key, required this.logros, required this.nombre, this.fecha});
  final LogrosVocacion logros;
  final String nombre;
  final DateTime? fecha;
  @override
  State<DiplomaScreen> createState() => DiplomaScreenState();
}

class DiplomaScreenState extends State<DiplomaScreen> {
  final _clave = GlobalKey();
  bool ocupado = false;
  late final fecha = widget.fecha ?? DateTime.now();

  String get nombre => widget.nombre.trim().isEmpty ? 'Explorador o exploradora' : widget.nombre.trim();

  /// Convierte el diploma en un PDF de una hoja horizontal.
  Future<Uint8List> crearPdf() async {
    final rb = _clave.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final imagen = await rb.toImage(pixelRatio: 2.5);
    final bytes = (await imagen.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
    final doc = pw.Document(title: 'Diploma estelar', author: 'Explora Ciencia');
    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.letter.landscape,
      margin: const pw.EdgeInsets.all(18),
      build: (_) => pw.Center(child: pw.Image(pw.MemoryImage(bytes), fit: pw.BoxFit.contain)),
    ));
    return doc.save();
  }

  Future<void> _hacer(Future<void> Function(Uint8List pdf) accion) async {
    setState(() => ocupado = true);
    try {
      await accion(await crearPdf());
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No se pudo preparar el diploma. Inténtalo otra vez.')));
    }
    if (mounted) setState(() => ocupado = false);
  }

  Future<void> descargar() => _hacer((pdf) => Printing.sharePdf(bytes: pdf, filename: 'diploma_estelar.pdf'));
  Future<void> imprimir() => _hacer((pdf) => Printing.layoutPdf(name: 'Diploma estelar', onLayout: (_) async => pdf));

  @override
  Widget build(BuildContext context) {
    final diploma = RepaintBoundary(
      key: _clave,
      child: DiplomaEstelar(nombre: nombre, areas: widget.logros.areas, profesiones: widget.logros.profesionesDiploma, fecha: fecha),
    );
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B3D),
      body: Stack(fit: StackFit.expand, children: [
        const FondoPodio(),
        SafeArea(
          child: LayoutBuilder(builder: (context, c) {
            final ancho = c.maxWidth >= 700;
            final botones = Wrap(spacing: 10, runSpacing: 8, alignment: WrapAlignment.center, children: [
              _boton('Descargar', Icons.download_rounded, const Color(0xFF7C4DFF), ocupado ? null : descargar),
              _boton('Imprimir', Icons.print_rounded, const Color(0xFF2DB84C), ocupado ? null : imprimir),
            ]);
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                Row(children: [
                  BotonRegresar(compacto: !ancho),
                  const Expanded(
                    child: Text('¡Tu diploma!', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'LilitaOne', fontSize: 28, color: Color(0xFFFFD54F))),
                  ),
                  if (ancho) botones else const SizedBox(width: 44),
                ]),
                const SizedBox(height: 10),
                Expanded(
                  child: SizedBox.expand(
                    child: FittedBox(
                      child: Padding(
                          padding: const EdgeInsets.all(8), child: ancho || c.maxWidth > c.maxHeight ? diploma : RotatedBox(quarterTurns: 1, child: diploma)),
                    ),
                  ),
                ),
                if (!ancho) ...[const SizedBox(height: 10), botones],
              ]),
            );
          }),
        ),
      ]),
    );
  }

  Widget _boton(String texto, IconData icono, Color color, VoidCallback? onTap) => Tooltip(
        message: texto,
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Colors.white, width: 2)),
          ),
          onPressed: onTap,
          icon: Icon(icono),
          label: Text(texto, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
        ),
      );
}
