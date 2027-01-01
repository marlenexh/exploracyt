import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../biology/tema1/comunes.dart' show Reloj;
import 'explora_profesiones_screen.dart';
import 'maquina_tiempo_datos.dart';
import 'personajes_datos.dart';
import 'personas_transforman_screen.dart';
import 'profesiones_datos.dart';

// ===========================================================================
// La máquina del tiempo: al tocar un cuadro del museo (con fotos o en 3D)
// se viaja a 3 momentos de la vida de la persona y después se gana su sello.
// ===========================================================================

class DetallePersonajeScreen extends StatefulWidget {
  const DetallePersonajeScreen({super.key, required this.personaje, this.semilla});
  final PersonajeInfo personaje;

  /// Para revolver las opciones del reto siempre igual en las pruebas.
  final int? semilla;
  @override
  State<DetallePersonajeScreen> createState() => DetallePersonajeScreenState();
}

class DetallePersonajeScreenState extends State<DetallePersonajeScreen> {
  PersonajeInfo get p => widget.personaje;
  late final ViajesPersona datos = viajesTiempo[p.nombre]!;

  /// Viaje que se ve (0: niñez, 1: descubrimiento, 2: premio o legado).
  int viaje = 0;

  /// Viajes que ya se hicieron.
  final Set<int> vistos = {0};

  /// Viajes en los que ya se tocó el objeto que brilla.
  final Set<int> objetosVistos = {};

  bool destello = false, enReto = false, ganado = false, sello = false;
  String? elegida;
  late final List<String> opciones = [...datos.opciones]..shuffle(math.Random(widget.semilla));
  Timer? _t;

  bool get todosVistos => vistos.length == datos.viajes.length;
  Viaje get actual => datos.viajes[viaje];

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  /// Viaja al momento [a] (o al siguiente) con un destello de luz.
  void viajar([int? a]) {
    final destino = a ?? (viaje + 1);
    if (destino < 0 || destino >= datos.viajes.length || destino == viaje && !enReto) return;
    // Los viajes se abren en orden: se puede volver a uno visto o ir al siguiente.
    if (destino > vistos.reduce(math.max) + 1) return;
    setState(() {
      destello = true;
      enReto = false;
    });
    _t?.cancel();
    _t = Timer(const Duration(milliseconds: 260), () {
      if (!mounted) return;
      setState(() {
        viaje = destino;
        vistos.add(destino);
        destello = false;
      });
    });
  }

  void tocarObjeto() => setState(() => objetosVistos.add(viaje));

  void irAlReto() {
    if (!todosVistos) return;
    setState(() {
      enReto = true;
      elegida = null;
    });
  }

  Future<void> elegir(String o) async {
    if (ganado) return;
    setState(() => elegida = o);
    if (o != datos.opciones.first) return;
    setState(() {
      ganado = true;
      sello = true;
    });
    final pref = await SharedPreferences.getInstance();
    final lista = (pref.getStringList(claveVisitadas) ?? []).toSet()..add(p.nombre);
    await pref.setStringList(claveVisitadas, lista.toList());
    _t?.cancel();
    _t = Timer(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => sello = false);
    });
  }

  ProfesionInfo? get profesion {
    for (final x in profesiones) {
      if (x.nombre == datos.profesion) return x;
    }
    return null;
  }

  Future<void> verProfesion() async {
    final pr = profesion;
    if (pr == null) return;
    final pref = await SharedPreferences.getInstance();
    final favs = (pref.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? []).toSet();
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecorridoProfesionScreen(
          profesion: pr,
          favorita: favs.contains(pr.nombre),
          onFavorita: () async {
            final s = await SharedPreferences.getInstance();
            final f = (s.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? []).toSet();
            if (!f.remove(pr.nombre)) f.add(pr.nombre);
            await s.setStringList(ExploraProfesionesScreen.claveFavoritas, f.toList());
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = colorSala(p.sala);
    return Scaffold(
      backgroundColor: const Color(0xFF241640),
      body: Stack(fit: StackFit.expand, children: [
        const _FondoEstrellas(),
        SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: Row(children: [
                IconButton.filled(
                  tooltip: 'Volver al museo',
                  style: IconButton.styleFrom(backgroundColor: const Color(0xFFFFF8E1), foregroundColor: const Color(0xFF5D1A1A)),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFFFCA28), Color(0xFFFF9800)]),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFFFE082), width: 2),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(iconoSala(p.sala), color: const Color(0xFF3E2723), size: 20),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text('Sala ${p.sala} · ${p.nombre}',
                            overflow: TextOverflow.ellipsis, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 17, color: Color(0xFF3E2723))),
                      ),
                    ]),
                  ),
                ),
              ]),
            ),
            Expanded(
              child: LayoutBuilder(builder: (context, cons) {
                final ancho = cons.maxWidth >= 760;
                final escena = enReto ? _reto(c) : _escena(c);
                if (ancho) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Expanded(
                        child: Column(children: [
                          Expanded(child: escena),
                          if (!enReto) ...[const SizedBox(height: 10), _globo(c)],
                        ]),
                      ),
                      const SizedBox(width: 14),
                      SizedBox(width: math.min(320, cons.maxWidth * 0.3), child: _maquina(compacta: false)),
                    ]),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(flex: enReto ? 6 : 5, child: escena),
                    if (!enReto) ...[const SizedBox(height: 8), _globo(c)],
                    const SizedBox(height: 8),
                    _maquina(compacta: true),
                  ]),
                );
              }),
            ),
          ]),
        ),
        if (sello)
          IgnorePointer(
            child: Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 2.5, end: 1),
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutBack,
                builder: (_, v, h) => Transform.scale(scale: v, child: Transform.rotate(angle: -0.25, child: h)),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      border: Border.all(color: const Color(0xFFC62828), width: 5),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.verified_rounded, color: Color(0xFFC62828), size: 30),
                    SizedBox(width: 6),
                    Flexible(child: Text('¡SELLO DE VISITANTE!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFFC62828)))),
                  ]),
                ),
              ),
            ),
          ),
      ]),
    );
  }

  // ---------------- La escena del viaje ----------------

  Widget _escena(Color c) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE0B02E), width: 4),
          boxShadow: [BoxShadow(color: const Color(0xFFFFC107).withValues(alpha: 0.35), blurRadius: 18)],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: LayoutBuilder(builder: (context, cons) {
            final pos = _posObjeto[viaje];
            final tam = math.min(cons.maxWidth, cons.maxHeight) * 0.2;
            return Stack(fit: StackFit.expand, children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                child: Reloj(
                  key: ValueKey(viaje),
                  builder: (_, t) => CustomPaint(painter: PintorEscenaViaje(tipo: viaje, sala: p.sala, color: c, t: t), child: const SizedBox.expand()),
                ),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xCC1B1430), borderRadius: BorderRadius.circular(8)),
                  child: Text('${actual.lugar} · ${actual.anio}', style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 17, color: Color(0xFFFFE082))),
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xCCFFF8E1), borderRadius: BorderRadius.circular(8)),
                  child:
                      Text('${viaje + 1} · ${etapasViaje[viaje]}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Color(0xFF5D1A1A))),
                ),
              ),
              // El objeto que brilla
              Positioned(
                left: cons.maxWidth * pos.dx - tam / 2,
                top: cons.maxHeight * pos.dy - tam / 2,
                width: tam,
                height: tam,
                child: Tooltip(
                  message: 'Objeto que brilla: ${actual.objeto}',
                  child: GestureDetector(
                    onTap: tocarObjeto,
                    child: Reloj(builder: (_, t) {
                      final brillo = objetosVistos.contains(viaje) ? 0.35 : 0.6 + 0.4 * math.sin(t * 4);
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(colors: [const Color(0xFFFFF59D).withValues(alpha: brillo), const Color(0x00FFF59D)]),
                        ),
                        child: Center(
                          child: Container(
                            width: tam * 0.62,
                            height: tam * 0.62,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFDE7),
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFFFB300), width: 3),
                              boxShadow: [BoxShadow(color: const Color(0xFFFFD54F).withValues(alpha: brillo), blurRadius: 16, spreadRadius: 2)],
                            ),
                            child: Icon(actual.icono, size: tam * 0.36, color: Color.lerp(c, Colors.black, 0.25)),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              if (!objetosVistos.contains(viaje))
                Positioned(
                  left: cons.maxWidth * pos.dx - 80,
                  top: cons.maxHeight * pos.dy + tam / 2 - 4,
                  width: 160,
                  child: const IgnorePointer(
                    child: Text('¡Tócame!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'LilitaOne', fontSize: 16, color: Colors.white, shadows: [Shadow(color: Colors.black, blurRadius: 4)])),
                  ),
                ),
              if (objetosVistos.contains(viaje))
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xF2FFF8E1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFFB300), width: 3),
                    ),
                    child: Row(children: [
                      Icon(actual.icono, color: c),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text.rich(
                            TextSpan(children: [
                              TextSpan(text: '${actual.objeto}: ', style: const TextStyle(fontWeight: FontWeight.w900)),
                              TextSpan(text: actual.dato),
                            ]),
                            style: const TextStyle(fontSize: 15, color: Color(0xFF3E2723), height: 1.25)),
                      ),
                    ]),
                  ),
                ),
              IgnorePointer(
                child: AnimatedOpacity(
                  opacity: destello ? 1 : 0,
                  duration: const Duration(milliseconds: 240),
                  child: const DecoratedBox(
                    decoration: BoxDecoration(gradient: RadialGradient(colors: [Colors.white, Color(0xFFFFF59D), Color(0xFFFFB300)])),
                  ),
                ),
              ),
            ]);
          }),
        ),
      );

  static const _posObjeto = [Offset(0.78, 0.62), Offset(0.6, 0.56), Offset(0.5, 0.47)];

  /// La persona cuenta qué pasó en ese momento.
  Widget _globo(Color c) => Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFFFCA28), width: 3)),
          child: ClipOval(child: RetratoPersonaje(personaje: p)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Container(
              key: ValueKey(viaje),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBF0),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE0B02E), width: 3),
              ),
              child: Text(actual.texto, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.3, color: Color(0xFF3E2723))),
            ),
          ),
        ),
      ]);

  // ---------------- La máquina ----------------

  Widget _maquina({required bool compacta}) {
    final boton = todosVistos
        ? (ganado ? null : _botonGrande(Icons.verified_rounded, enReto ? 'Responde el reto' : 'Ir al reto del sello', enReto ? null : irAlReto))
        : _botonGrande(Icons.fast_forward_rounded, compacta ? 'Viajar' : 'Viajar al siguiente momento', () => viajar());
    final puntos = Row(mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < datos.viajes.length; i++)
        Container(
          width: 14,
          height: 14,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: vistos.contains(i) ? const Color(0xFFFFCA28) : Colors.white24,
            border: Border.all(color: const Color(0xFFFFE082), width: 1.5),
          ),
        ),
      const SizedBox(width: 6),
      Text('${vistos.length} de ${datos.viajes.length} viajes', style: const TextStyle(color: Color(0xFFFFE082), fontWeight: FontWeight.w800)),
    ]);
    final fin = ganado ? _final() : null;
    if (compacta) {
      return Container(
        padding: const EdgeInsets.all(10),
        decoration: _cajaMaquina,
        child: Row(children: [
          SizedBox(width: 104, height: 104, child: _rueda()),
          const SizedBox(width: 10),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('Gira la rueda para viajar en el tiempo',
                  textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFFFE082), fontSize: 13, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              FittedBox(fit: BoxFit.scaleDown, child: puntos),
              const SizedBox(height: 6),
              fin ?? boton ?? const SizedBox.shrink(),
            ]),
          ),
        ]),
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cajaMaquina,
      child: Column(children: [
        const FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('MÁQUINA DEL TIEMPO', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 28, color: Color(0xFFFFE082), letterSpacing: 1)),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: Row(children: [
            Expanded(child: Center(child: AspectRatio(aspectRatio: 1, child: _rueda()))),
            _palanca(),
          ]),
        ),
        const SizedBox(height: 10),
        FittedBox(fit: BoxFit.scaleDown, child: puntos),
        const SizedBox(height: 12),
        fin ?? boton ?? const SizedBox.shrink(),
        if (fin == null) ...[
          const SizedBox(height: 8),
          const Text('Al completar los 3 viajes, responde el reto y gana el sello.',
              textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFFFE9C4), fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ]),
    );
  }

  static final _cajaMaquina = BoxDecoration(
    gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF6D4C41), Color(0xFF3E2723)]),
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: const Color(0xFFE0B02E), width: 4),
    boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 12, offset: Offset(0, 5))],
  );

  /// Ángulo (desde arriba, en sentido del reloj) de cada número de la rueda.
  static const _angulos = [-2.1, 0.0, 2.1];

  Widget _rueda() => LayoutBuilder(builder: (context, cons) {
        final r = math.min(cons.maxWidth, cons.maxHeight) / 2;
        return GestureDetector(
          onTapUp: (d) => _girarA(d.localPosition, r),
          onPanEnd: (_) {},
          onPanUpdate: (d) => _girarA(d.localPosition, r, soloAlSoltar: true),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: _angulos[viaje]),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutBack,
            builder: (_, a, __) => CustomPaint(
              size: Size.square(r * 2),
              painter: _PintorRueda(angulo: a, actual: viaje, vistos: vistos, abiertos: vistos.reduce(math.max) + 1),
            ),
          ),
        );
      });

  void _girarA(Offset o, double r, {bool soloAlSoltar = false}) {
    final v = o - Offset(r, r);
    if (v.distance < r * 0.2) return;
    final a = math.atan2(v.dx, -v.dy);
    var mejor = 0;
    for (var i = 1; i < _angulos.length; i++) {
      if ((a - _angulos[i]).abs() < (a - _angulos[mejor]).abs()) mejor = i;
    }
    if (mejor != viaje) viajar(mejor);
  }

  Widget _palanca() => Tooltip(
        message: 'Jalar la palanca para viajar',
        child: GestureDetector(
          onTap: todosVistos ? null : () => viajar(),
          onVerticalDragEnd: todosVistos ? null : (d) => viajar(),
          child: SizedBox(
            width: 54,
            height: 150,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: destello ? 1 : 0),
              duration: const Duration(milliseconds: 220),
              builder: (_, v, __) => CustomPaint(painter: _PintorPalanca(v)),
            ),
          ),
        ),
      );

  Widget _botonGrande(IconData icono, String texto, VoidCallback? onPressed) => FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFFFB300),
          foregroundColor: const Color(0xFF3E2723),
          disabledBackgroundColor: const Color(0xFF8D6E63),
          disabledForegroundColor: const Color(0xFFFFE9C4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: onPressed,
        icon: Icon(icono),
        label: FittedBox(fit: BoxFit.scaleDown, child: Text(texto, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 18))),
      );

  /// Después del reto: la profesión relacionada.
  Widget _final() {
    final pr = profesion;
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (pr != null) _botonGrande(Icons.school_rounded, 'Puedes estudiar: ${pr.nombre}', verProfesion),
      const SizedBox(height: 6),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFFFFE082), side: const BorderSide(color: Color(0xFFFFE082), width: 2)),
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.museum_rounded),
        label: const Text('Volver al museo', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
    ]);
  }

  // ---------------- El reto del sello ----------------

  Widget _reto(Color c) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF0),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE0B02E), width: 4),
        ),
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c, width: 3)),
                child: ClipOval(child: RetratoPersonaje(personaje: p)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text('Reto del sello', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 26, color: Color.lerp(c, Colors.black, 0.3))),
              ),
              TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFF6D4C41)),
                  onPressed: () => viajar(viaje),
                  icon: const Icon(Icons.history_rounded),
                  label: const Text('Repasar')),
            ]),
            const SizedBox(height: 10),
            Text(datos.pregunta, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF3E2723))),
            const SizedBox(height: 12),
            for (final o in opciones)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _opcion(o, c),
              ),
            if (elegida != null)
              Text(
                ganado ? '¡Correcto! Ganaste el sello de ${p.nombre}.' : 'Casi… vuelve a intentarlo. Puedes repasar los viajes.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ganado ? const Color(0xFF2E7D32) : const Color(0xFFC62828)),
              ),
          ]),
        ),
      );

  Widget _opcion(String o, Color c) {
    final correcta = o == datos.opciones.first;
    final marcada = elegida == o;
    final fondo = marcada ? (correcta ? const Color(0xFFC8E6C9) : const Color(0xFFFFCDD2)) : Colors.white;
    return Material(
      color: fondo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: marcada ? (correcta ? const Color(0xFF2E7D32) : const Color(0xFFC62828)) : c, width: 2.5),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: ganado ? null : () => elegir(o),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(children: [
            Icon(marcada ? (correcta ? Icons.check_circle_rounded : Icons.cancel_rounded) : Icons.radio_button_unchecked_rounded,
                color: marcada ? (correcta ? const Color(0xFF2E7D32) : const Color(0xFFC62828)) : c),
            const SizedBox(width: 10),
            Expanded(child: Text(o, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF3E2723)))),
          ]),
        ),
      ),
    );
  }
}

// ===========================================================================
// Dibujos
// ===========================================================================

class _FondoEstrellas extends StatelessWidget {
  const _FondoEstrellas();
  @override
  Widget build(BuildContext context) => const RepaintBoundary(child: CustomPaint(painter: _PintorEstrellas(), child: SizedBox.expand()));
}

class _PintorEstrellas extends CustomPainter {
  const _PintorEstrellas();
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2A1B4E), Color(0xFF1B1430)])
              .createShader(Offset.zero & s));
    final r = math.Random(7);
    final p = Paint()..color = const Color(0x55FFFFFF);
    for (var i = 0; i < 90; i++) {
      c.drawCircle(Offset(r.nextDouble() * s.width, r.nextDouble() * s.height), r.nextDouble() * 1.6 + 0.4, p);
    }
  }

  @override
  bool shouldRepaint(_PintorEstrellas old) => false;
}

class _PintorRueda extends CustomPainter {
  _PintorRueda({required this.angulo, required this.actual, required this.vistos, required this.abiertos});
  final double angulo;
  final int actual, abiertos;
  final Set<int> vistos;

  @override
  void paint(Canvas c, Size s) {
    final r = math.min(s.width, s.height) / 2;
    final o = Offset(s.width / 2, s.height / 2);
    c.drawCircle(o + const Offset(0, 4), r, Paint()..color = Colors.black38);
    c.drawCircle(
        o,
        r,
        Paint()
          ..shader = const SweepGradient(colors: [Color(0xFFFFE082), Color(0xFFB8860B), Color(0xFFFFD54F), Color(0xFF8D6E1E), Color(0xFFFFE082)])
              .createShader(Rect.fromCircle(center: o, radius: r)));
    c.drawCircle(o, r * 0.84,
        Paint()..shader = RadialGradient(colors: const [Color(0xFFFFFDE7), Color(0xFFFFE082)]).createShader(Rect.fromCircle(center: o, radius: r)));
    // marcas
    final marca = Paint()
      ..color = const Color(0x66795548)
      ..strokeWidth = 2;
    for (var i = 0; i < 24; i++) {
      final a = i * math.pi / 12;
      c.drawLine(o + Offset(math.sin(a), -math.cos(a)) * r * 0.76, o + Offset(math.sin(a), -math.cos(a)) * r * 0.82, marca);
    }
    // aguja
    final punta = o + Offset(math.sin(angulo), -math.cos(angulo)) * r * 0.4;
    c.drawLine(
        o,
        punta,
        Paint()
          ..color = const Color(0xFFC62828)
          ..strokeWidth = r * 0.07
          ..strokeCap = StrokeCap.round);
    c.drawCircle(o, r * 0.1, Paint()..color = const Color(0xFF3E2723));
    c.drawCircle(o, r * 0.05, Paint()..color = const Color(0xFFFFCA28));
    for (var i = 0; i < 3; i++) {
      final a = DetallePersonajeScreenState._angulos[i];
      final pos = o + Offset(math.sin(a), -math.cos(a)) * r * 0.58;
      final color = i == actual ? const Color(0xFFC62828) : (i < abiertos ? const Color(0xFF3E2723) : const Color(0x553E2723));
      final tp = TextPainter(
        text: TextSpan(text: '${i + 1}', style: TextStyle(fontFamily: 'LilitaOne', fontSize: r * 0.26, color: color)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(c, pos - Offset(tp.width / 2, tp.height / 2));
      if (vistos.contains(i) && i != actual) c.drawCircle(pos + Offset(0, r * 0.18), r * 0.035, Paint()..color = const Color(0xFFFFA000));
    }
  }

  @override
  bool shouldRepaint(_PintorRueda old) => old.angulo != angulo || old.actual != actual || old.abiertos != abiertos || old.vistos.length != vistos.length;
}

class _PintorPalanca extends CustomPainter {
  _PintorPalanca(this.v);
  final double v; // 0: arriba, 1: jalada
  @override
  void paint(Canvas c, Size s) {
    final base = Rect.fromLTWH(4, s.height - 34, s.width - 8, 26);
    c.drawRRect(RRect.fromRectAndRadius(base, const Radius.circular(6)), Paint()..color = const Color(0xFF212121));
    c.drawRRect(
        RRect.fromRectAndRadius(base, const Radius.circular(6)),
        Paint()
          ..color = const Color(0xFFE0B02E)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    final pivote = Offset(s.width / 2, s.height - 22);
    final a = -0.35 + v * 1.1;
    final largo = s.height - 50;
    final punta = pivote + Offset(math.sin(a), -math.cos(a)) * largo;
    c.drawLine(
        pivote,
        punta,
        Paint()
          ..color = const Color(0xFFBDBDBD)
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round);
    c.drawCircle(punta, 13,
        Paint()..shader = const RadialGradient(colors: [Color(0xFFFF8A80), Color(0xFFC62828)]).createShader(Rect.fromCircle(center: punta, radius: 13)));
  }

  @override
  bool shouldRepaint(_PintorPalanca old) => old.v != v;
}

/// Las 3 escenas base: la casa o escuela de la niñez, el lugar de trabajo
/// (cambia según la sala) y el escenario del premio.
class PintorEscenaViaje extends CustomPainter {
  PintorEscenaViaje({required this.tipo, required this.sala, required this.color, required this.t});
  final int tipo;
  final String sala;
  final Color color;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    switch (tipo) {
      case 0:
        _ninez(c, s);
      case 1:
        _taller(c, s);
      default:
        _premio(c, s);
    }
  }

  Paint _p(Color col) => Paint()..color = col;

  void _piso(Canvas c, Size s, double y, Color a, Color b) {
    c.drawRect(Rect.fromLTWH(0, y, s.width, s.height - y), _p(a));
    final l = Paint()
      ..color = b
      ..strokeWidth = 1.5;
    for (var yy = y + 14.0; yy < s.height; yy += 16) {
      c.drawLine(Offset(0, yy), Offset(s.width, yy), l);
    }
    for (var x = 0.0; x < s.width; x += 70) {
      c.drawLine(Offset(x, y), Offset(x - 26, s.height), l);
    }
  }

  void _ninez(Canvas c, Size s) {
    final piso = s.height * 0.72;
    c.drawRect(Offset.zero & s, _p(const Color(0xFFF3E2C1)));
    // papel tapiz
    final rayas = _p(const Color(0x22B07A3C));
    for (var x = 0.0; x < s.width; x += 34) {
      c.drawRect(Rect.fromLTWH(x, 0, 12, piso), rayas);
    }
    // ventana con cielo y nube
    final v = Rect.fromLTWH(s.width * 0.08, s.height * 0.14, s.width * 0.26, s.height * 0.34);
    c.drawRect(v.inflate(8), _p(const Color(0xFF8D6E63)));
    c.drawRect(
        v,
        Paint()
          ..shader =
              const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF81D4FA), Color(0xFFE1F5FE)]).createShader(v));
    final nx = v.left + (v.width * ((t * 0.03) % 1.2)) - v.width * 0.1;
    c.save();
    c.clipRect(v);
    for (final d in const [Offset(0, 0), Offset(18, -8), Offset(36, 0)]) {
      c.drawCircle(Offset(nx, v.top + v.height * 0.35) + d, 14, _p(Colors.white));
    }
    c.drawCircle(Offset(v.right - 24, v.top + 24), 14, _p(const Color(0xFFFFEE58)));
    c.restore();
    c.drawRect(Rect.fromLTWH(v.center.dx - 3, v.top, 6, v.height), _p(const Color(0xFF8D6E63)));
    c.drawRect(Rect.fromLTWH(v.left, v.center.dy - 3, v.width, 6), _p(const Color(0xFF8D6E63)));
    // librero
    final lib = Rect.fromLTWH(s.width * 0.46, s.height * 0.12, s.width * 0.42, piso - s.height * 0.12);
    c.drawRect(lib, _p(const Color(0xFF795548)));
    final cols = [const Color(0xFFE53935), const Color(0xFF1E88E5), const Color(0xFFFDD835), const Color(0xFF43A047), const Color(0xFF8E24AA), color];
    for (var fila = 0; fila < 3; fila++) {
      final y0 = lib.top + 10 + fila * (lib.height - 20) / 3;
      final h = (lib.height - 20) / 3 - 12;
      c.drawRect(Rect.fromLTWH(lib.left + 6, y0 + h, lib.width - 12, 6), _p(const Color(0xFF4E342E)));
      var x = lib.left + 10;
      var k = fila * 3;
      while (x < lib.right - 22) {
        final w = 12.0 + (k * 7 % 9);
        c.drawRect(Rect.fromLTWH(x, y0 + (k % 3) * 4.0, w, h - (k % 3) * 4.0), _p(cols[k % cols.length]));
        x += w + 3;
        k++;
      }
    }
    _piso(c, s, piso, const Color(0xFFBC8A5F), const Color(0x33000000));
    // mesa
    final mesa = Rect.fromLTWH(s.width * 0.56, piso - s.height * 0.05, s.width * 0.38, s.height * 0.05);
    c.drawRect(mesa, _p(const Color(0xFF6D4C41)));
    c.drawRect(Rect.fromLTWH(mesa.left + 10, mesa.bottom, 8, s.height * 0.16), _p(const Color(0xFF5D4037)));
    c.drawRect(Rect.fromLTWH(mesa.right - 18, mesa.bottom, 8, s.height * 0.16), _p(const Color(0xFF5D4037)));
    // tapete
    c.drawOval(
        Rect.fromCenter(center: Offset(s.width * 0.3, s.height * 0.88), width: s.width * 0.42, height: s.height * 0.12), _p(color.withValues(alpha: 0.55)));
  }

  void _taller(Canvas c, Size s) {
    final piso = s.height * 0.7;
    final pared = Color.lerp(color, const Color(0xFF263238), 0.72)!;
    c.drawRect(Offset.zero & s, _p(pared));
    // pizarrón
    final pz = Rect.fromLTWH(s.width * 0.08, s.height * 0.1, s.width * 0.44, s.height * 0.36);
    c.drawRect(pz.inflate(7), _p(const Color(0xFF8D6E63)));
    c.drawRect(pz, _p(const Color(0xFF2E4A3E)));
    final tiza = Paint()
      ..color = const Color(0xCCFFFFFF)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    _dibujoPizarron(c, pz, tiza);
    // repisa con frascos o piezas
    final rep = Rect.fromLTWH(s.width * 0.6, s.height * 0.2, s.width * 0.34, 8);
    c.drawRect(rep, _p(const Color(0xFF5D4037)));
    for (var i = 0; i < 4; i++) {
      final x = rep.left + 12 + i * rep.width / 4.2;
      final col = [const Color(0xFF66BB6A), const Color(0xFFFFA726), const Color(0xFF42A5F5), const Color(0xFFEC407A)][i];
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, rep.top - 30, 18, 30), const Radius.circular(4)), _p(col.withValues(alpha: 0.85)));
    }
    _piso(c, s, piso, const Color(0xFF6D4C41), const Color(0x33000000));
    // mesa de trabajo
    final mesa = Rect.fromLTWH(s.width * 0.04, piso - s.height * 0.12, s.width * 0.92, s.height * 0.06);
    c.drawRect(Rect.fromLTWH(mesa.left, mesa.top, mesa.width, s.height - mesa.top), _p(const Color(0xFF4E342E)));
    c.drawRect(mesa, _p(const Color(0xFF8D6E63)));
    _objetosMesa(c, s, mesa.top);
    // chispas que flotan
    final r = math.Random(3);
    for (var i = 0; i < 12; i++) {
      final x = r.nextDouble() * s.width;
      final y = (r.nextDouble() * s.height * 0.6 + s.height * 0.1 - t * 12 * (0.5 + r.nextDouble())) % (s.height * 0.7);
      c.drawCircle(Offset(x, y), 1.5 + r.nextDouble() * 2, _p(Color.lerp(color, Colors.white, 0.5)!.withValues(alpha: 0.6)));
    }
  }

  void _dibujoPizarron(Canvas c, Rect pz, Paint tiza) {
    final cx = pz.center.dx, cy = pz.center.dy;
    switch (sala) {
      case 'Biología': // una hoja y una célula
        c.drawOval(Rect.fromCenter(center: Offset(pz.left + pz.width * 0.3, cy), width: pz.width * 0.32, height: pz.height * 0.6), tiza);
        c.drawCircle(Offset(pz.left + pz.width * 0.3, cy), pz.height * 0.08, tiza);
        final hoja = Path()
          ..moveTo(pz.left + pz.width * 0.6, cy + pz.height * 0.25)
          ..quadraticBezierTo(pz.left + pz.width * 0.62, cy - pz.height * 0.3, pz.left + pz.width * 0.88, cy - pz.height * 0.28)
          ..quadraticBezierTo(pz.left + pz.width * 0.86, cy + pz.height * 0.2, pz.left + pz.width * 0.6, cy + pz.height * 0.25);
        c.drawPath(hoja, tiza);
      case 'Química': // molécula
        final pts = [Offset(cx - 40, cy), Offset(cx, cy - 26), Offset(cx + 40, cy), Offset(cx, cy + 26)];
        for (var i = 0; i < pts.length; i++) {
          c.drawLine(pts[i], pts[(i + 1) % pts.length], tiza);
          c.drawCircle(pts[i], 9, tiza);
        }
      case 'Física': // órbitas y planeta
        c.drawCircle(Offset(cx, cy), 8, tiza);
        c.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: pz.width * 0.7, height: pz.height * 0.45), tiza);
        c.drawOval(Rect.fromCenter(center: Offset(cx, cy), width: pz.width * 0.4, height: pz.height * 0.75), tiza);
      case 'Electrónica': // circuito con foco
        final rr = Rect.fromCenter(center: Offset(cx, cy), width: pz.width * 0.66, height: pz.height * 0.56);
        c.drawRect(rr, tiza);
        c.drawCircle(rr.topCenter, 11, tiza);
        c.drawLine(rr.centerLeft + const Offset(-8, -8), rr.centerLeft + const Offset(8, -8), tiza);
        c.drawLine(rr.centerLeft + const Offset(-4, 4), rr.centerLeft + const Offset(4, 4), tiza);
      default: // código en pantalla
        for (var i = 0; i < 5; i++) {
          final y = pz.top + 18 + i * (pz.height - 30) / 5;
          c.drawLine(Offset(pz.left + 16 + (i % 2) * 18, y), Offset(pz.left + 16 + (i % 2) * 18 + pz.width * (0.3 + (i * 13 % 5) / 10), y), tiza);
        }
    }
  }

  void _objetosMesa(Canvas c, Size s, double y) {
    final x = s.width * 0.18;
    switch (sala) {
      case 'Biología':
        c.drawRect(Rect.fromLTWH(x - 20, y - 10, 40, 10), _p(const Color(0xFF8D6E63)));
        for (var i = 0; i < 3; i++) {
          c.drawCircle(Offset(x - 12 + i * 12.0, y - 22 - (i % 2) * 6), 12, _p(const Color(0xFF66BB6A)));
        }
      case 'Química':
        final m = Path()
          ..moveTo(x - 8, y - 44)
          ..lineTo(x + 8, y - 44)
          ..lineTo(x + 8, y - 30)
          ..lineTo(x + 26, y)
          ..lineTo(x - 26, y)
          ..lineTo(x - 8, y - 30)
          ..close();
        c.drawPath(m, _p(const Color(0x99B3E5FC)));
        c.drawPath(
            Path()
              ..moveTo(x - 18, y - 12)
              ..lineTo(x + 18, y - 12)
              ..lineTo(x + 26, y)
              ..lineTo(x - 26, y)
              ..close(),
            _p(const Color(0xFF76FF03).withValues(alpha: 0.8)));
      case 'Física':
        c.drawLine(
            Offset(x, y - 70),
            Offset(x + 22 * math.sin(t * 2), y - 20),
            Paint()
              ..color = const Color(0xFFBDBDBD)
              ..strokeWidth = 2);
        c.drawCircle(Offset(x + 22 * math.sin(t * 2), y - 20), 10, _p(const Color(0xFFFFB300)));
        c.drawRect(Rect.fromLTWH(x - 30, y - 72, 60, 4), _p(const Color(0xFF616161)));
      case 'Electrónica':
        c.drawRect(Rect.fromLTWH(x - 32, y - 18, 64, 18), _p(const Color(0xFF2E7D32)));
        for (var i = 0; i < 4; i++) {
          c.drawRect(Rect.fromLTWH(x - 26 + i * 15.0, y - 14, 8, 8), _p(const Color(0xFFFFD54F)));
        }
      default:
        c.drawRect(Rect.fromLTWH(x - 34, y - 56, 68, 44), _p(const Color(0xFF37474F)));
        c.drawRect(Rect.fromLTWH(x - 28, y - 50, 56, 32), _p(const Color(0xFF26C6DA)));
        c.drawRect(Rect.fromLTWH(x - 6, y - 12, 12, 12), _p(const Color(0xFF37474F)));
    }
  }

  void _premio(Canvas c, Size s) {
    final piso = s.height * 0.74;
    c.drawRect(Offset.zero & s, _p(const Color(0xFF4A148C)));
    // luz del reflector
    final luz = Path()
      ..moveTo(s.width * 0.45, 0)
      ..lineTo(s.width * 0.55, 0)
      ..lineTo(s.width * 0.72, piso)
      ..lineTo(s.width * 0.28, piso)
      ..close();
    c.drawPath(
        luz,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x66FFF9C4), Color(0x22FFF9C4)])
              .createShader(Offset.zero & s));
    // cortinas
    for (final izq in [true, false]) {
      final cort = Path();
      final x0 = izq ? 0.0 : s.width, x1 = izq ? s.width * 0.2 : s.width * 0.8;
      cort
        ..moveTo(x0, 0)
        ..lineTo(x1, 0)
        ..quadraticBezierTo(x0 + (x1 - x0) * 0.4, piso * 0.5, x0 + (x1 - x0) * 0.6, piso)
        ..lineTo(x0, piso)
        ..close();
      c.drawPath(cort, _p(const Color(0xFFC62828)));
    }
    c.drawRect(Rect.fromLTWH(0, 0, s.width, s.height * 0.07), _p(const Color(0xFFB71C1C)));
    // escenario y podio
    c.drawRect(Rect.fromLTWH(0, piso, s.width, s.height - piso), _p(const Color(0xFF5D4037)));
    c.drawRect(Rect.fromLTWH(0, piso, s.width, 6), _p(const Color(0xFFE0B02E)));
    final podio = Rect.fromCenter(center: Offset(s.width * 0.5, piso - s.height * 0.07), width: s.width * 0.26, height: s.height * 0.14);
    c.drawRect(podio, _p(const Color(0xFF6D4C41)));
    c.drawRect(Rect.fromLTWH(podio.left, podio.top, podio.width, 6), _p(const Color(0xFFE0B02E)));
    // confeti
    final r = math.Random(11);
    final cols = [const Color(0xFFFFEB3B), const Color(0xFF4FC3F7), const Color(0xFFFF8A80), const Color(0xFFB9F6CA), color];
    for (var i = 0; i < 40; i++) {
      final x = r.nextDouble() * s.width + math.sin(t * 2 + i) * 6;
      final y = (r.nextDouble() * s.height + t * 30 * (0.5 + r.nextDouble())) % piso;
      c.save();
      c.translate(x, y);
      c.rotate(t * 3 + i);
      c.drawRect(const Rect.fromLTWH(-3, -1.5, 6, 3), _p(cols[i % cols.length]));
      c.restore();
    }
  }

  @override
  bool shouldRepaint(PintorEscenaViaje old) => old.t != t || old.tipo != tipo || old.sala != sala;
}
