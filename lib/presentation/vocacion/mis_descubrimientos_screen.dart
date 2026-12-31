import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/brujula.dart';
import '../../main.dart' show store;
import '../biology/tema1/comunes.dart' show Reloj;
import 'diploma_estelar.dart';
import 'explora_profesiones_screen.dart' show ExploraProfesionesScreen, favoritasParaEstrella;
import 'personajes_datos.dart';
import 'personas_transforman_screen.dart' show claveVisitadas;
import 'postest_screen.dart' show PostestScreen, clavePostest;
import 'profesiones_datos.dart';
import 'zati_uniforme.dart' show ZatiUniforme, uniformeDe;
import 'test_intereses_screen.dart' show BotonRegresar, Constelacion, areasIntereses, claveResultadoIntereses, colorInteres;

/// Lo que el niño o la niña logró en el camino al futuro.
class LogrosVocacion {
  const LogrosVocacion({
    this.areas = const [],
    this.estrellas = const [],
    this.favoritas = const [],
    this.visitadas = const [],
    this.piezas = const {},
    this.postest = false,
  });

  /// Áreas del test ordenadas de mayor a menor puntaje (solo con puntos).
  final List<String> areas;
  final List<String?> estrellas;
  final List<String> favoritas, visitadas;
  final Set<String> piezas;
  final bool postest;

  bool get testHecho => estrellas.isNotEmpty || areas.isNotEmpty;
  bool get tallerHecho => favoritas.length >= favoritasParaEstrella;
  bool get museoHecho => visitadas.isNotEmpty;

  /// El diploma se entrega al terminar las tres primeras paradas.
  bool get diplomaListo => testHecho && tallerHecho && museoHecho;

  /// Lo que falta para el diploma, en palabras sencillas.
  List<String> get faltantes => [
        if (!testHecho) 'Descubrir tus intereses en el observatorio',
        if (!tallerHecho) 'Guardar $favoritasParaEstrella profesiones en tu caja del taller',
        if (!museoHecho) 'Ganar un sello en el museo',
      ];

  /// Las 3 profesiones del diploma: primero las favoritas.
  List<ProfesionInfo> get profesionesDiploma {
    final r = <ProfesionInfo>[
      for (final n in favoritas)
        for (final p in profesiones)
          if (p.nombre == n) p,
    ];
    for (final a in areas) {
      for (final p in profesiones) {
        if (r.length >= 3) break;
        if (p.area == a && !r.contains(p)) r.add(p);
      }
    }
    return r.take(3).toList();
  }

  static Future<LogrosVocacion> cargar() async {
    final p = await SharedPreferences.getInstance();
    var areas = <String>[];
    var estrellas = <String?>[];
    try {
      final d = jsonDecode(p.getString(claveResultadoIntereses) ?? '{}') as Map;
      final r = [
        for (final e in (d['resultados'] as List? ?? const []))
          if (e is Map && ((e['puntos'] as num?) ?? 0) > 0) (e['area'] as String, (e['puntos'] as num).toInt()),
      ]..sort((a, b) => b.$2 - a.$2);
      areas = [for (final e in r) e.$1];
      estrellas = [for (final e in (d['estrellas'] as List? ?? const [])) e as String?];
    } catch (_) {}
    return LogrosVocacion(
      areas: areas,
      estrellas: estrellas,
      favoritas: p.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? const [],
      visitadas: p.getStringList(claveVisitadas) ?? const [],
      piezas: piezasObtenidas({...store.recompensas, ...?p.getStringList('v1.recompensas')}),
      postest: p.getString(clavePostest) != null,
    );
  }
}

/// Parada 4: el podio de Mis logros.
class MisDescubrimientosScreen extends StatefulWidget {
  const MisDescubrimientosScreen({super.key});

  @override
  State<MisDescubrimientosScreen> createState() => MisDescubrimientosScreenState();
}

class MisDescubrimientosScreenState extends State<MisDescubrimientosScreen> {
  LogrosVocacion? logros;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final l = await LogrosVocacion.cargar();
    if (mounted) setState(() => logros = l);
  }

  Future<void> verDiploma() async {
    final l = logros;
    if (l == null) return;
    if (!l.diplomaListo) {
      await showDialog<void>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('¡Ya casi tienes tu diploma!', style: TextStyle(fontFamily: 'LilitaOne')),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Te falta:', style: TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            for (final f in l.faltantes)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.star_border_rounded, color: Color(0xFFFFA000)),
                  const SizedBox(width: 6),
                  Expanded(child: Text(f, style: const TextStyle(fontWeight: FontWeight.w700))),
                ]),
              ),
          ]),
          actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('¡Voy!'))],
        ),
      );
      return;
    }
    await Navigator.push(context, MaterialPageRoute(builder: (_) => DiplomaScreen(logros: l, nombre: store.nombre)));
  }

  Future<void> ultimaMision() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const PostestScreen()));
    _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final l = logros;
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B3D),
      body: Stack(fit: StackFit.expand, children: [
        const FondoPodio(),
        SafeArea(
          child: l == null
              ? const Center(child: CircularProgressIndicator(color: Color(0xFFFFD54F)))
              : LayoutBuilder(builder: (context, c) {
                  final ancho = c.maxWidth >= 760;
                  final tarjetas = [_constelacion(l), _favoritas(l), _sellos(l), _insignias(l)];
                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(ancho ? 24 : 12, 8, ancho ? 24 : 12, 16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: Column(children: [
                          Row(children: [
                            BotonRegresar(compacto: !ancho),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(children: [
                                const FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text('MIS LOGROS',
                                      style: TextStyle(
                                          fontFamily: 'LilitaOne',
                                          fontSize: 32,
                                          color: Color(0xFFFFD54F),
                                          shadows: [Shadow(color: Color(0xFFFF8F00), blurRadius: 12)])),
                                ),
                                Text(store.nombre.isEmpty ? 'Tu camino al futuro' : 'El camino al futuro de ${store.nombre}',
                                    textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                              ]),
                            ),
                            SizedBox(width: ancho ? 120 : 44),
                          ]),
                          const SizedBox(height: 10),
                          _Trofeo(listo: l.diplomaListo, alto: ancho ? 120 : 92),
                          const SizedBox(height: 10),
                          if (ancho)
                            Column(children: [
                              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Expanded(child: tarjetas[0]),
                                const SizedBox(width: 12),
                                Expanded(child: tarjetas[1]),
                              ]),
                              const SizedBox(height: 12),
                              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Expanded(child: tarjetas[2]),
                                const SizedBox(width: 12),
                                Expanded(child: tarjetas[3]),
                              ]),
                            ])
                          else
                            for (final t in tarjetas) Padding(padding: const EdgeInsets.only(bottom: 12), child: t),
                          const SizedBox(height: 14),
                          Wrap(spacing: 12, runSpacing: 10, alignment: WrapAlignment.center, children: [
                            _BotonGrande(
                              texto: 'Ver mi diploma',
                              icono: l.diplomaListo ? Icons.workspace_premium_rounded : Icons.lock_rounded,
                              colores: const [Color(0xFFFFD54F), Color(0xFFFF8F00)],
                              colorTexto: const Color(0xFF4A2800),
                              onTap: verDiploma,
                            ),
                            _BotonGrande(
                              texto: l.postest ? 'Última misión: ¡contestada!' : 'Última misión: ¿qué te pareció el viaje?',
                              icono: l.postest ? Icons.check_circle_rounded : Icons.rocket_launch_rounded,
                              colores: const [Color(0xFF66BB6A), Color(0xFF2E7D32)],
                              colorTexto: Colors.white,
                              onTap: ultimaMision,
                            ),
                          ]),
                        ]),
                      ),
                    ),
                  );
                }),
        ),
      ]),
    );
  }

  Widget _tarjeta(IconData icono, String titulo, String detalle, Widget hijo, {double alto = 190}) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xE62A1660),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFFFD54F), width: 2.5),
          boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 5))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icono, color: const Color(0xFFFFD54F)),
            const SizedBox(width: 8),
            Expanded(child: Text(titulo, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 20, color: Colors.white))),
            Text(detalle, style: const TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.w900)),
          ]),
          const SizedBox(height: 10),
          SizedBox(height: alto, width: double.infinity, child: hijo),
        ]),
      );

  Widget _vacio(String t) => Center(
        child: Text(t, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w700)),
      );

  Widget _constelacion(LogrosVocacion l) => _tarjeta(
        Icons.auto_awesome_rounded,
        'Mi constelación',
        l.testHecho ? '${l.estrellas.where((e) => e != null && e.isNotEmpty).length} estrellas' : '',
        !l.testHecho
            ? _vacio('Visita el observatorio para encender tu constelación.')
            : Row(children: [
                Expanded(child: Constelacion(estrellas: l.estrellas, siguiente: -1, completa: true)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Brilla más en:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    for (final a in l.areas.take(2))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(children: [
                          Icon(areasIntereses[a]?.$3 ?? Icons.star_rounded, color: colorInteres(a), size: 22),
                          const SizedBox(width: 6),
                          Expanded(child: Text(a, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16))),
                        ]),
                      ),
                  ]),
                ),
              ]),
      );

  Widget _favoritas(LogrosVocacion l) {
    final lista = [
      for (final n in l.favoritas)
        for (final p in profesiones)
          if (p.nombre == n) p,
    ];
    return _tarjeta(
      Icons.home_repair_service_rounded,
      'Mis profesiones favoritas',
      '${lista.length}',
      lista.isEmpty
          ? _vacio('Guarda profesiones en tu caja del taller.')
          : ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: lista.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) {
                final p = lista[i];
                return Container(
                  width: 140,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color.lerp(p.color, Colors.white, 0.1)!, Color.lerp(p.color, Colors.black, 0.35)!]),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white, width: 2.5),
                  ),
                  child: Column(children: [
                    Expanded(child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color)),
                    const SizedBox(height: 4),
                    Text(p.nombre,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13.5, height: 1.05)),
                  ]),
                );
              },
            ),
    );
  }

  Widget _sellos(LogrosVocacion l) => _tarjeta(
        Icons.museum_rounded,
        'Sellos del museo',
        '${l.visitadas.length} de ${personajes.length}',
        LayoutBuilder(builder: (context, c) {
          final porFila = (c.maxWidth / 46).floor().clamp(6, 15);
          final tam = math.min(42.0, c.maxWidth / porFila - 6);
          return SingleChildScrollView(
            child: Wrap(spacing: 6, runSpacing: 6, children: [
              for (final p in personajes)
                Tooltip(
                  message: l.visitadas.contains(p.nombre) ? p.nombre : 'Sello por ganar',
                  child: Container(
                    width: tam,
                    height: tam,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: l.visitadas.contains(p.nombre) ? const Color(0xFFFFD54F) : Colors.white24, width: 2.5),
                      color: Colors.white10,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: l.visitadas.contains(p.nombre)
                        ? Image.asset(p.imagen, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.person, color: Colors.white))
                        : const Icon(Icons.lock_outline_rounded, color: Colors.white30, size: 18),
                  ),
                ),
            ]),
          );
        }),
      );

  Widget _insignias(LogrosVocacion l) => _tarjeta(
        Icons.explore_rounded,
        'Piezas de la brújula',
        '${l.piezas.length} de ${piezasBrujula.length}',
        LayoutBuilder(
          builder: (context, c) => GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: ((c.maxWidth - 16) / 3) / ((c.maxHeight - 8) / 2),
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final p in piezasBrujula)
                Container(
                  decoration: BoxDecoration(
                    color: l.piezas.contains(p.mundo) ? const Color(0x33FFD54F) : Colors.white10,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: l.piezas.contains(p.mundo) ? const Color(0xFFFFD54F) : Colors.white24, width: 2),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Opacity(opacity: l.piezas.contains(p.mundo) ? 1 : 0.35, child: Text(p.emoji, style: const TextStyle(fontSize: 22))),
                    Text(p.nombreMundo,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: l.piezas.contains(p.mundo) ? Colors.white : Colors.white54, fontWeight: FontWeight.w800, fontSize: 11.5)),
                  ]),
                ),
            ],
          ),
        ),
        alto: 150,
      );
}

class _BotonGrande extends StatelessWidget {
  const _BotonGrande({required this.texto, required this.icono, required this.colores, required this.colorTexto, required this.onTap});
  final String texto;
  final IconData icono;
  final List<Color> colores;
  final Color colorTexto;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Tooltip(
        message: texto,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colores),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [BoxShadow(color: colores.last.withValues(alpha: 0.6), blurRadius: 12, offset: const Offset(0, 5))],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icono, color: colorTexto, size: 26),
              const SizedBox(width: 8),
              Flexible(child: Text(texto, style: TextStyle(color: colorTexto, fontFamily: 'LilitaOne', fontSize: 18))),
            ]),
          ),
        ),
      );
}

/// El trofeo sobre el podio; brilla cuando el diploma está listo.
class _Trofeo extends StatelessWidget {
  const _Trofeo({required this.listo, required this.alto});
  final bool listo;
  final double alto;
  @override
  Widget build(BuildContext context) => SizedBox(
        height: alto,
        width: alto * 2.2,
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorTrofeo(listo, t))),
      );
}

class _PintorTrofeo extends CustomPainter {
  _PintorTrofeo(this.listo, this.t);
  final bool listo;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height, cx = w / 2;
    // podio de tres escalones
    final esc = [
      (Rect.fromLTWH(cx - h * 0.45, h * 0.62, h * 0.9, h * 0.38), const Color(0xFFFFB300), '1'),
      (Rect.fromLTWH(cx - h * 1.25, h * 0.74, h * 0.8, h * 0.26), const Color(0xFF90A4AE), '2'),
      (Rect.fromLTWH(cx + h * 0.45, h * 0.8, h * 0.8, h * 0.2), const Color(0xFFBF8040), '3'),
    ];
    for (final (r, col, n) in esc) {
      c.drawRRect(RRect.fromRectAndCorners(r, topLeft: const Radius.circular(6), topRight: const Radius.circular(6)), Paint()..color = col);
      c.drawRect(Rect.fromLTWH(r.left, r.top, r.width, 4), Paint()..color = Colors.white38);
      final tp = TextPainter(
          text: TextSpan(text: n, style: TextStyle(fontFamily: 'LilitaOne', fontSize: r.height * 0.5, color: Colors.white70)), textDirection: TextDirection.ltr)
        ..layout();
      tp.paint(c, r.center - Offset(tp.width / 2, tp.height / 2));
    }
    // trofeo
    final base = h * 0.62, th = h * 0.58;
    if (listo) {
      c.drawCircle(
          Offset(cx, base - th * 0.6),
          th * (0.75 + 0.05 * math.sin(t * 3)),
          Paint()
            ..shader = RadialGradient(colors: [const Color(0x88FFE082), const Color(0x00FFE082)])
                .createShader(Rect.fromCircle(center: Offset(cx, base - th * 0.6), radius: th)));
    }
    final oro = Paint()
      ..shader = LinearGradient(colors: listo ? const [Color(0xFFFFF176), Color(0xFFFFA000)] : const [Color(0xFFB0BEC5), Color(0xFF607D8B)])
          .createShader(Rect.fromLTWH(cx - th * 0.4, base - th, th * 0.8, th));
    c.drawRect(Rect.fromCenter(center: Offset(cx, base - th * 0.08), width: th * 0.5, height: th * 0.16), oro);
    c.drawRect(Rect.fromCenter(center: Offset(cx, base - th * 0.26), width: th * 0.12, height: th * 0.22), oro);
    c.drawPath(
        Path()
          ..moveTo(cx - th * 0.36, base - th)
          ..lineTo(cx + th * 0.36, base - th)
          ..quadraticBezierTo(cx + th * 0.34, base - th * 0.42, cx, base - th * 0.36)
          ..quadraticBezierTo(cx - th * 0.34, base - th * 0.42, cx - th * 0.36, base - th)
          ..close(),
        oro);
    final asa = Paint()
      ..shader = oro.shader
      ..style = PaintingStyle.stroke
      ..strokeWidth = th * 0.06;
    c.drawArc(Rect.fromCenter(center: Offset(cx - th * 0.38, base - th * 0.8), width: th * 0.28, height: th * 0.3), math.pi * 0.5, math.pi, false, asa);
    c.drawArc(Rect.fromCenter(center: Offset(cx + th * 0.38, base - th * 0.8), width: th * 0.28, height: th * 0.3), -math.pi * 0.5, math.pi, false, asa);
    c.drawCircle(Offset(cx, base - th * 0.74), th * 0.09, Paint()..color = Colors.white70);
  }

  @override
  bool shouldRepaint(_PintorTrofeo old) => old.t != t || old.listo != listo;
}

/// Fondo del podio: escenario de noche con cortinas, reflectores, estrellas y confeti.
class FondoPodio extends StatelessWidget {
  const FondoPodio({super.key});
  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorPodio(t), child: const SizedBox.expand())),
      );
}

class _PintorPodio extends CustomPainter {
  _PintorPodio(this.t);
  final double t;
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height;
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader =
              const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF12062E), Color(0xFF3A1670), Color(0xFF1A0B3D)])
                  .createShader(Offset.zero & s));
    final r = math.Random(4);
    for (var i = 0; i < 70; i++) {
      final p = Offset(r.nextDouble() * w, r.nextDouble() * h * 0.7);
      c.drawCircle(p, 0.6 + r.nextDouble() * 1.4, Paint()..color = Colors.white.withValues(alpha: 0.3 + 0.5 * (0.5 + 0.5 * math.sin(t * 2 + i))));
    }
    // reflectores
    for (final (x, d) in [(0.15, 1.0), (0.85, -1.0)]) {
      final o = Offset(w * x, 0);
      final haz = Path()
        ..moveTo(o.dx - 10, 0)
        ..lineTo(o.dx + 10, 0)
        ..lineTo(w * 0.5 + d * w * 0.2 + w * 0.08, h)
        ..lineTo(w * 0.5 + d * w * 0.2 - w * 0.08, h)
        ..close();
      c.drawPath(haz, Paint()..color = const Color(0x14FFF3C4));
    }
    // cortinas
    final cort = Paint()
      ..shader = const LinearGradient(colors: [Color(0xFF8E0E3C), Color(0xFFC2185B), Color(0xFF8E0E3C)]).createShader(Rect.fromLTWH(0, 0, w * 0.1, h));
    for (final izq in [true, false]) {
      final x0 = izq ? 0.0 : w;
      final dx = izq ? 1.0 : -1.0;
      final p = Path()
        ..moveTo(x0, 0)
        ..lineTo(x0 + dx * w * 0.09, 0)
        ..quadraticBezierTo(x0 + dx * w * 0.04, h * 0.5, x0 + dx * w * 0.06, h)
        ..lineTo(x0, h)
        ..close();
      c.drawPath(p, cort);
    }
    c.drawRect(Rect.fromLTWH(0, 0, w, 18), Paint()..color = const Color(0xFF8E0E3C));
    // confeti
    const colores = [Color(0xFFFFD54F), Color(0xFF4FC3F7), Color(0xFFF06292), Color(0xFF81C784), Color(0xFFBA68C8)];
    for (var i = 0; i < 40; i++) {
      final x = (r.nextDouble() * w + math.sin(t + i) * 10) % w;
      final y = (r.nextDouble() * h + t * (20 + i % 5 * 8)) % h;
      c.save();
      c.translate(x, y);
      c.rotate(t * 2 + i);
      c.drawRect(const Rect.fromLTWH(-3, -1.5, 6, 3), Paint()..color = colores[i % colores.length].withValues(alpha: 0.8));
      c.restore();
    }
  }

  @override
  bool shouldRepaint(_PintorPodio old) => old.t != t;
}
