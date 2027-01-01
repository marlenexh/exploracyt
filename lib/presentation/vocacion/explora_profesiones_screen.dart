import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_intereses_screen.dart' show BotonRegresar, claveResultadoIntereses;
import '../game_widgets.dart' show Zati;
import 'escena_profesion.dart';
import 'juego_banda_taller.dart' show JuegoBandaTallerScreen;
import 'profesiones_datos.dart';
import 'recorrido_profesion.dart';

export 'recorrido_profesion.dart' show RecorridoProfesionScreen, RecorridoProfesionScreenState;

/// Cuántas favoritas hay que guardar en la caja para ganar la estrella del taller.
const favoritasParaEstrella = 3;

/// El taller de profesiones: un casillero por área con sus uniformes.
class ExploraProfesionesScreen extends StatefulWidget {
  const ExploraProfesionesScreen({super.key});

  /// Profesiones favoritas guardadas (por nombre).
  static const String claveFavoritas = 'profesiones_favoritas';

  @override
  State<ExploraProfesionesScreen> createState() => ExploraProfesionesScreenState();
}

class ExploraProfesionesScreenState extends State<ExploraProfesionesScreen> {
  Set<String> favoritas = {};

  /// Casillero abierto (null: se ven todos los casilleros).
  String? area;

  /// Se está viendo la caja de herramientas con las favoritas.
  bool soloFavoritas = false;

  /// Áreas donde más brilla la constelación del test.
  Set<String> paraTi = {};

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final p = await SharedPreferences.getInstance();
    final f = (p.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? []).toSet();
    var t = <String>{};
    try {
      final datos = jsonDecode(p.getString(claveResultadoIntereses) ?? '{}') as Map;
      final r = [
        for (final e in (datos['resultados'] as List? ?? const []))
          if (e is Map && ((e['puntos'] as num?) ?? 0) > 0) e['area'] as String,
      ];
      t = r.take(2).toSet();
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      favoritas = f;
      paraTi = t;
    });
  }

  bool get estrellaGanada => favoritas.length >= favoritasParaEstrella;

  Future<void> alternarFavorita(String nombre) async {
    setState(() {
      if (!favoritas.remove(nombre)) favoritas.add(nombre);
    });
    final p = await SharedPreferences.getInstance();
    await p.setStringList(ExploraProfesionesScreen.claveFavoritas, favoritas.toList());
  }

  /// Abre el casillero de un área (null: los cierra).
  void filtrar(String? a) => setState(() {
        area = a;
        soloFavoritas = false;
      });

  void verCaja() => setState(() {
        soloFavoritas = !soloFavoritas;
        area = null;
      });

  List<ProfesionInfo> get visibles => [
        for (final p in profesiones)
          if ((area == null || p.area == area) && (!soloFavoritas || favoritas.contains(p.nombre))) p
      ];

  Future<void> abrir(ProfesionInfo p) async {
    await Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) =>
            RecorridoProfesionScreen(profesion: p, favorita: favoritas.contains(p.nombre), onFavorita: () => alternarFavorita(p.nombre)),
        transitionsBuilder: (_, a, __, hijo) => FadeTransition(opacity: a, child: ScaleTransition(scale: Tween(begin: 0.92, end: 1.0).animate(a), child: hijo)),
      ),
    );
    _cargar();
  }

  Future<void> abrirJuego() => Navigator.push(context, MaterialPageRoute(builder: (_) => JuegoBandaTallerScreen(paraTi: paraTi)));

  String get mensajeZati {
    if (soloFavoritas) {
      return favoritas.isEmpty ? 'Tu caja está vacía. Toca el corazón de una profesión para guardarla.' : 'Estas son las profesiones de tu caja.';
    }
    if (area != null) return 'Toca un uniforme para pruébartelo y conocer un día de trabajo.';
    if (estrellaGanada) return '¡Tu caja está lista! Ganaste la estrella del taller.';
    if (paraTi.isNotEmpty) return 'Los casilleros con estrella van con tu constelación. ¡Empieza por ahí!';
    return 'Abre un casillero y guarda $favoritasParaEstrella favoritas en tu caja.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5D3A26),
      body: Stack(fit: StackFit.expand, children: [
        const FondoTaller(),
        SafeArea(
          child: LayoutBuilder(builder: (context, c) {
            final ancho = c.maxWidth >= 760;
            final contenido = area == null && !soloFavoritas ? _casilleros(c, ancho) : _abierto(c, ancho);
            return Padding(
              padding: EdgeInsets.fromLTRB(ancho ? 20 : 12, 8, ancho ? 20 : 12, 8),
              child: Column(children: [
                _encabezado(ancho),
                const SizedBox(height: 8),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 350),
                    transitionBuilder: (h, a) => FadeTransition(opacity: a, child: ScaleTransition(scale: Tween(begin: 0.96, end: 1.0).animate(a), child: h)),
                    child: KeyedSubtree(key: ValueKey('$area-$soloFavoritas'), child: contenido),
                  ),
                ),
                const SizedBox(height: 6),
                Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Zati(size: ancho ? 84 : 64),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 6, offset: Offset(0, 3))]),
                      child: Text(mensajeZati,
                          style: TextStyle(color: const Color(0xFF3E2723), fontWeight: FontWeight.w900, fontSize: ancho ? 15 : 13.5, height: 1.2)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: 'Jugar La banda del taller',
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF2DB84C),
                        padding: EdgeInsets.symmetric(horizontal: ancho ? 16 : 10, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: Colors.white, width: 2)),
                      ),
                      onPressed: abrirJuego,
                      icon: const Icon(Icons.videogame_asset_rounded),
                      label: Text(ancho ? 'La banda del taller' : 'Jugar', style: const TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                ]),
              ]),
            );
          }),
        ),
      ]),
    );
  }

  Widget _encabezado(bool ancho) => Row(children: [
        BotonRegresar(compacto: !ancho),
        const SizedBox(width: 8),
        const Expanded(
          child: Column(children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('EL TALLER',
                  style: TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Colors.white, shadows: [Shadow(color: Colors.black54, blurRadius: 6)])),
            ),
            Text('Explora profesiones', style: TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.w900, fontSize: 14)),
          ]),
        ),
        const SizedBox(width: 8),
        Tooltip(
          message: 'Mi caja de herramientas',
          child: GestureDetector(
            onTap: verCaja,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(horizontal: ancho ? 12 : 8, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFE53935), Color(0xFFB71C1C)]),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: soloFavoritas ? const Color(0xFFFFD54F) : Colors.white, width: 3),
                boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 6, offset: Offset(0, 3))],
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.home_repair_service_rounded, color: Colors.white),
                const SizedBox(width: 6),
                Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (ancho) const Text('Mi caja', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)),
                  Text('${favoritas.length} de $favoritasParaEstrella', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                ]),
                const SizedBox(width: 4),
                Icon(estrellaGanada ? Icons.star_rounded : Icons.star_border_rounded, color: const Color(0xFFFFD54F)),
              ]),
            ),
          ),
        ),
      ]);

  Widget _casilleros(BoxConstraints c, bool ancho) {
    return LayoutBuilder(builder: (context, cc) {
      final columnas = cc.maxWidth >= 1000 ? 6 : (cc.maxWidth >= 640 ? 3 : 2);
      final filas = (areasProfesiones.length / columnas).ceil();
      const sep = 12.0;
      final alto = (cc.maxHeight - sep * (filas - 1)) / filas;
      final anchoCas = (cc.maxWidth - sep * (columnas - 1)) / columnas;
      return GridView.builder(
        physics: alto < 150 ? null : const NeverScrollableScrollPhysics(),
        itemCount: areasProfesiones.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnas, mainAxisSpacing: sep, crossAxisSpacing: sep, mainAxisExtent: math.max(150, math.min(alto, anchoCas * 2.2))),
        itemBuilder: (_, i) {
          final a = areasProfesiones[i];
          return Casillero(
            key: ValueKey(a.$1),
            area: a.$1,
            color: a.$3,
            paraTi: paraTi.contains(a.$1),
            favoritas: profesiones.where((p) => p.area == a.$1 && favoritas.contains(p.nombre)).length,
            total: profesiones.where((p) => p.area == a.$1).length,
            indice: i,
            onTap: () => filtrar(a.$1),
          );
        },
      );
    });
  }

  /// Casillero abierto (o la caja): los uniformes colgados.
  Widget _abierto(BoxConstraints c, bool ancho) {
    final lista = visibles;
    final color = area == null ? const Color(0xFFC62828) : colorArea(area!);
    final titulo = area == null ? 'Mi caja de herramientas' : (ancho ? 'Casillero de $area' : area!);
    final columnas = c.maxWidth > 1000 ? 5 : (c.maxWidth > 640 ? 3 : 2);
    return Container(
      decoration: BoxDecoration(
        gradient:
            LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color.lerp(color, Colors.black, 0.55)!, const Color(0xFF263238)]),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Color.lerp(color, Colors.white, 0.3)!, width: 4),
      ),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
          child: Row(children: [
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              onPressed: () => filtrar(null),
              icon: const Icon(Icons.door_back_door_rounded),
              label:
                  Text(ancho ? (area == null ? 'Volver a los casilleros' : 'Cerrar casillero') : 'Cerrar', style: const TextStyle(fontWeight: FontWeight.w900)),
            ),
            const Spacer(),
            Flexible(
              child: Text(titulo,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 20, color: Colors.white, shadows: [Shadow(color: Colors.black54, blurRadius: 4)])),
            ),
            if (area != null && paraTi.contains(area)) ...[const SizedBox(width: 8), const EtiquetaParaTi()],
            const SizedBox(width: 8),
          ]),
        ),
        // El tubo del que cuelgan los uniformes
        Container(
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFECEFF1), Color(0xFF78909C)]),
          ),
        ),
        Expanded(
          child: lista.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Todavía no hay profesiones en tu caja.',
                        textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  itemCount: lista.length,
                  gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columnas, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.78),
                  itemBuilder: (_, i) => Column(children: [
                    // gancho
                    SizedBox(height: 18, width: 30, child: CustomPaint(painter: _PintorGancho())),
                    Expanded(
                      child: _TarjetaProfesion(
                        key: ValueKey('${lista[i].nombre}-$area-$soloFavoritas'),
                        profesion: lista[i],
                        indice: i,
                        favorita: favoritas.contains(lista[i].nombre),
                        paraTi: area == null && paraTi.contains(lista[i].area),
                        onTap: () => abrir(lista[i]),
                        onFavorita: () => alternarFavorita(lista[i].nombre),
                      ),
                    ),
                  ]),
                ),
        ),
      ]),
    );
  }
}

class EtiquetaParaTi extends StatelessWidget {
  const EtiquetaParaTi({super.key});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: const Color(0xFFFFD54F),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 4)],
        ),
        child: const Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.star_rounded, size: 16, color: Color(0xFF5D2E00)),
          SizedBox(width: 2),
          Text('Para ti', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: Color(0xFF5D2E00))),
        ]),
      );
}

/// Un casillero metálico de un área.
class Casillero extends StatefulWidget {
  const Casillero(
      {super.key,
      required this.area,
      required this.color,
      required this.paraTi,
      required this.favoritas,
      required this.total,
      required this.indice,
      required this.onTap});
  final String area;
  final Color color;
  final bool paraTi;
  final int favoritas, total, indice;
  final VoidCallback onTap;
  @override
  State<Casillero> createState() => _CasilleroState();
}

class _CasilleroState extends State<Casillero> {
  bool _sobre = false;
  @override
  Widget build(BuildContext context) {
    final c = widget.color;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 350 + widget.indice * 80),
      curve: Curves.easeOutBack,
      builder: (_, v, h) => Transform.translate(offset: Offset(0, (1 - v) * 30), child: Opacity(opacity: v.clamp(0.0, 1.0), child: h)),
      child: Tooltip(
        message: 'Casillero de ${widget.area}',
        child: MouseRegion(
          onEnter: (_) => setState(() => _sobre = true),
          onExit: (_) => setState(() => _sobre = false),
          child: GestureDetector(
            onTap: widget.onTap,
            child: AnimatedScale(
              scale: _sobre ? 1.03 : 1,
              duration: const Duration(milliseconds: 150),
              child: Stack(clipBehavior: Clip.none, children: [
                Positioned.fill(child: CustomPaint(painter: _PintorCasillero(c))),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                    child: Column(children: [
                      // placa con el nombre del área
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF8E1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Color.lerp(c, Colors.black, 0.3)!, width: 2),
                        ),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text(emojiArea(widget.area), style: const TextStyle(fontSize: 18)),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(widget.area,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                style: TextStyle(fontFamily: 'LilitaOne', fontSize: 16, height: 1, color: Color.lerp(c, Colors.black, 0.45))),
                          ),
                        ]),
                      ),
                      const Spacer(),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        for (var i = 0; i < widget.total; i++)
                          Icon(i < widget.favoritas ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              size: 14, color: i < widget.favoritas ? const Color(0xFFFF4081) : Colors.white70),
                      ]),
                      const SizedBox(height: 4),
                      Text('${widget.total} uniformes', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)),
                    ]),
                  ),
                ),
                if (widget.paraTi) const Positioned(top: -8, right: -6, child: EtiquetaParaTi()),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _PintorCasillero extends CustomPainter {
  _PintorCasillero(this.c);
  final Color c;
  @override
  void paint(Canvas canvas, Size s) {
    final r = RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(12));
    canvas.drawRRect(r.shift(const Offset(0, 5)), Paint()..color = Colors.black38);
    canvas.drawRRect(
        r,
        Paint()
          ..shader = LinearGradient(colors: [Color.lerp(c, Colors.white, 0.15)!, c, Color.lerp(c, Colors.black, 0.3)!], stops: const [0, 0.45, 1])
              .createShader(Offset.zero & s));
    canvas.drawRRect(
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = Color.lerp(c, Colors.black, 0.45)!);
    // rejillas de ventilación
    final rej = Paint()
      ..color = Color.lerp(c, Colors.black, 0.4)!
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 4; i++) {
      final y = s.height * 0.42 + i * 9;
      if (y > s.height - 50) break;
      canvas.drawLine(Offset(s.width * 0.25, y), Offset(s.width * 0.75, y), rej);
    }
    // manija
    final m = RRect.fromRectAndRadius(Rect.fromLTWH(s.width - 20, s.height * 0.5, 8, 26), const Radius.circular(4));
    canvas.drawRRect(m, Paint()..color = const Color(0xFFCFD8DC));
    canvas.drawRRect(
        m,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = const Color(0xFF546E7A));
    // brillo
    canvas.drawRect(Rect.fromLTWH(6, 6, 6, s.height - 12), Paint()..color = Colors.white24);
  }

  @override
  bool shouldRepaint(_PintorCasillero old) => old.c != c;
}

class _PintorGancho extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()
      ..color = const Color(0xFFB0BEC5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    c.drawArc(Rect.fromCenter(center: Offset(s.width / 2, 6), width: 12, height: 10), math.pi, math.pi * 1.4, false, p);
    c.drawLine(Offset(s.width / 2, 10), Offset(s.width / 2, s.height), p);
  }

  @override
  bool shouldRepaint(_PintorGancho old) => false;
}

/// Fondo del taller: pared de ladrillo, ventana al atardecer, tablero de
/// herramientas, lámpara y piso de madera.
class FondoTaller extends StatelessWidget {
  const FondoTaller({super.key});
  @override
  Widget build(BuildContext context) => const RepaintBoundary(child: CustomPaint(painter: _PintorTaller(), child: SizedBox.expand()));
}

class _PintorTaller extends CustomPainter {
  const _PintorTaller();
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height, piso = h * 0.8;
    c.drawRect(Rect.fromLTWH(0, 0, w, piso), Paint()..color = const Color(0xFF8D4E33));
    // ladrillos
    final junta = Paint()
      ..color = const Color(0xFF6D3A24)
      ..strokeWidth = 2;
    const bh = 22.0, bw = 56.0;
    for (var y = 0.0, f = 0; y < piso; y += bh, f++) {
      c.drawLine(Offset(0, y), Offset(w, y), junta);
      for (var x = (f.isEven ? 0.0 : bw / 2); x < w; x += bw) {
        c.drawLine(Offset(x, y), Offset(x, math.min(y + bh, piso)), junta);
      }
    }
    // ventana al atardecer
    final v = Rect.fromLTWH(w * 0.04, h * 0.1, math.min(w * 0.16, 180), math.min(h * 0.24, 150));
    c.drawRect(v.inflate(6), Paint()..color = const Color(0xFF5D4037));
    c.drawRect(
        v,
        Paint()
          ..shader =
              const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF7E57C2), Color(0xFFFF8A65), Color(0xFFFFD54F)])
                  .createShader(v));
    c.drawLine(
        Offset(v.center.dx, v.top),
        Offset(v.center.dx, v.bottom),
        Paint()
          ..color = const Color(0xFF5D4037)
          ..strokeWidth = 4);
    // tablero de herramientas
    final t = Rect.fromLTWH(w - math.min(w * 0.2, 220) - w * 0.03, h * 0.1, math.min(w * 0.2, 220), math.min(h * 0.24, 150));
    c.drawRect(t, Paint()..color = const Color(0xFFD7B98E));
    final agujero = Paint()..color = const Color(0x55000000);
    for (var x = t.left + 8; x < t.right; x += 14) {
      for (var y = t.top + 8; y < t.bottom; y += 14) {
        c.drawCircle(Offset(x, y), 1.6, agujero);
      }
    }
    final metal = Paint()
      ..color = const Color(0xFF78909C)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    c.drawLine(Offset(t.left + t.width * 0.15, t.top + 18), Offset(t.left + t.width * 0.15, t.bottom - 16), metal);
    c.drawLine(Offset(t.left + t.width * 0.38, t.top + 18), Offset(t.left + t.width * 0.38, t.bottom - 30), metal);
    c.drawRect(Rect.fromLTWH(t.left + t.width * 0.3, t.bottom - 34, t.width * 0.16, 14), Paint()..color = const Color(0xFFE53935));
    c.drawCircle(
        Offset(t.left + t.width * 0.7, t.top + t.height * 0.45),
        t.height * 0.2,
        Paint()
          ..color = const Color(0xFF455A64)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6);
    // lámpara
    c.drawLine(
        Offset(w / 2, 0),
        Offset(w / 2, h * 0.05),
        Paint()
          ..color = Colors.black54
          ..strokeWidth = 2);
    c.drawPath(
        Path()
          ..moveTo(w / 2 - 26, h * 0.08)
          ..lineTo(w / 2 + 26, h * 0.08)
          ..lineTo(w / 2 + 12, h * 0.05)
          ..lineTo(w / 2 - 12, h * 0.05)
          ..close(),
        Paint()..color = const Color(0xFF37474F));
    c.drawCircle(
        Offset(w / 2, h * 0.4),
        math.max(w, h) * 0.5,
        Paint()
          ..shader = RadialGradient(colors: const [Color(0x33FFF3C4), Color(0x00FFF3C4)])
              .createShader(Rect.fromCircle(center: Offset(w / 2, h * 0.4), radius: math.max(w, h) * 0.5)));
    // piso de madera
    c.drawRect(Rect.fromLTWH(0, piso, w, h - piso), Paint()..color = const Color(0xFFA1887F));
    final tabla = Paint()
      ..color = const Color(0xFF795548)
      ..strokeWidth = 1.5;
    for (var y = piso; y < h; y += 14) {
      c.drawLine(Offset(0, y), Offset(w, y), tabla);
    }
    c.drawRect(Rect.fromLTWH(0, piso - 6, w, 6), Paint()..color = const Color(0xFF4E342E));
    // viñeta
    c.drawRect(
        Offset.zero & s, Paint()..shader = const RadialGradient(radius: 0.9, colors: [Color(0x00000000), Color(0x66000000)]).createShader(Offset.zero & s));
  }

  @override
  bool shouldRepaint(_PintorTaller old) => false;
}

class _TarjetaProfesion extends StatefulWidget {
  const _TarjetaProfesion(
      {super.key, required this.profesion, required this.indice, required this.favorita, this.paraTi = false, required this.onTap, required this.onFavorita});
  final ProfesionInfo profesion;
  final int indice;
  final bool favorita, paraTi;
  final VoidCallback onTap, onFavorita;
  @override
  State<_TarjetaProfesion> createState() => _TarjetaProfesionState();
}

class _TarjetaProfesionState extends State<_TarjetaProfesion> {
  bool _presionado = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.profesion;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 350 + (widget.indice % 8) * 90),
      curve: Curves.easeOutBack,
      builder: (_, v, hijo) => Transform.scale(scale: 0.6 + 0.4 * v, child: Opacity(opacity: v.clamp(0.0, 1.0), child: hijo)),
      child: Tooltip(
        message: p.nombre,
        child: GestureDetector(
          onTapDown: (_) => setState(() => _presionado = true),
          onTapCancel: () => setState(() => _presionado = false),
          onTapUp: (_) => setState(() => _presionado = false),
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _presionado ? 0.94 : 1,
            duration: const Duration(milliseconds: 120),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color.lerp(p.color, Colors.white, 0.2)!, Color.lerp(p.color, Colors.black, 0.25)!]),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [BoxShadow(color: p.color.withValues(alpha: 0.5), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Stack(children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 14, 10, 10),
                  child: Column(children: [
                    // Imagen animada de la profesión
                    Expanded(
                      child: Hero(tag: 'prof-${p.nombre}', child: EscenaAnimadaProfesion(profesion: p, radio: 16)),
                    ),
                    const SizedBox(height: 6),
                    Text(p.nombre,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontFamily: 'LilitaOne',
                            height: 1.05,
                            shadows: [Shadow(color: Colors.black38, blurRadius: 3)])),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Text('${emojiArea(p.area)} ${p.area}',
                          maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w900, color: p.color)),
                    ),
                  ]),
                ),
                if (widget.paraTi) const Positioned(left: 6, top: 6, child: EtiquetaParaTi()),
                Positioned(
                  right: 4,
                  top: 4,
                  child: IconButton(
                    tooltip: 'Favorita ${p.nombre}',
                    onPressed: widget.onFavorita,
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (h, a) => ScaleTransition(scale: a, child: h),
                      child: Icon(widget.favorita ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          key: ValueKey(widget.favorita), color: widget.favorita ? const Color(0xFFFF4081) : Colors.white, size: 28),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

// ===========================================================================
// Detalle de una profesión
// ===========================================================================
