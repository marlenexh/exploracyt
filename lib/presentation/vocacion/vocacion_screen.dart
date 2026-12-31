import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart' show store;
import '../biology/tema1/comunes.dart' show Reloj;
import '../game_widgets.dart';
import 'explora_profesiones_screen.dart';
import 'mis_descubrimientos_screen.dart';
import 'paisaje_vocacion.dart';
import 'personas_transforman_screen.dart';
import 'test_intereses_screen.dart';

class OpcionVocacion {
  const OpcionVocacion({required this.titulo, required this.etiqueta, required this.etiquetaCorta, required this.pantalla});

  /// Nombre completo (se muestra al pasar el cursor y lo lee el lector de pantalla).
  final String titulo;

  /// Letrero de la parada en computadora y en celular.
  final String etiqueta, etiquetaCorta;

  final WidgetBuilder pantalla;
}

/// Vocación: el camino al futuro. Un sendero al atardecer con cuatro paradas
/// que se recorren en orden; Zati espera en la que sigue.
class VocacionScreen extends StatefulWidget {
  const VocacionScreen({super.key});

  static const claveLogros = 'vocacion_logros_visto';

  static final List<OpcionVocacion> opciones = [
    OpcionVocacion(
      titulo: 'Descubre tus intereses',
      etiqueta: 'Mis intereses',
      etiquetaCorta: 'Mis intereses',
      pantalla: (_) => const TestInteresesScreen(),
    ),
    OpcionVocacion(
      titulo: 'Explora profesiones',
      etiqueta: 'Explora profesiones',
      etiquetaCorta: 'Profesiones',
      pantalla: (_) => const ExploraProfesionesScreen(),
    ),
    OpcionVocacion(
      titulo: 'Personas que transforman el mundo',
      etiqueta: 'Personas que transforman',
      etiquetaCorta: 'Personas',
      pantalla: (_) => const PersonasTransformanScreen(),
    ),
    OpcionVocacion(
      titulo: 'Mis descubrimientos',
      etiqueta: 'Mis logros',
      etiquetaCorta: 'Mis logros',
      pantalla: (_) => const MisDescubrimientosScreen(),
    ),
  ];

  @override
  State<VocacionScreen> createState() => VocacionScreenState();
}

class VocacionScreenState extends State<VocacionScreen> {
  List<bool> hechas = const [false, false, false, false];

  /// Parada que sigue (0 a 3), o 4 si ya se recorrió todo el camino.
  int get siguiente {
    final i = hechas.indexOf(false);
    return i < 0 ? 4 : i;
  }

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      hechas = [
        p.getString('resultado_test_intereses') != null,
        (p.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? []).length >= favoritasParaEstrella,
        (p.getStringList('personas_visitadas') ?? []).isNotEmpty,
        p.getBool(VocacionScreen.claveLogros) ?? false,
      ];
    });
  }

  Future<void> abrir(int i) async {
    if (i == 3) (await SharedPreferences.getInstance()).setBool(VocacionScreen.claveLogros, true);
    if (!mounted) return;
    await Navigator.push(context, MaterialPageRoute(builder: VocacionScreen.opciones[i].pantalla));
    _cargar();
  }

  String _mensaje(bool corto) {
    switch (siguiente) {
      case 0:
        return corto ? '¡Hola! Empieza en el observatorio: descubre tus intereses.' : '¡Hola! Empieza tu camino en el observatorio: descubre tus intereses.';
      case 1:
        return corto ? '¡Muy bien! Sigue al taller de profesiones.' : '¡Muy bien! Tu siguiente parada es el taller de profesiones. ¡Vamos!';
      case 2:
        return corto ? '¡Genial! Ahora visita el museo.' : '¡Genial! Ahora visita el museo de las personas que transforman.';
      case 3:
        return corto ? '¡Ya casi! Sube al podio de tus logros.' : '¡Ya casi! Sube al podio para ver todo lo que descubriste.';
      default:
        return '¡Completaste tu camino! Puedes volver a cualquier parada.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final hechasN = hechas.where((h) => h).length;
    return Scaffold(
      backgroundColor: const Color(0xFF3A1C6E),
      body: LayoutBuilder(builder: (context, cons) {
        final ancho = cons.maxWidth / cons.maxHeight >= 1.1;
        final d = ancho ? DisenoCamino.ancho : DisenoCamino.alto;
        final k = math.min(cons.maxWidth / d.tamano.width, cons.maxHeight / d.tamano.height);
        final ox = (cons.maxWidth - d.tamano.width * k) / 2, oy = (cons.maxHeight - d.tamano.height * k) / 2;
        final mover = !store.reducirAnim;
        return Stack(fit: StackFit.expand, children: [
          Positioned.fill(
            child: mover
                ? Reloj(builder: (_, t) => CustomPaint(painter: PaisajeCamino(t: t, ancho: ancho, siguiente: siguiente, hechas: hechas)))
                : CustomPaint(painter: PaisajeCamino(t: 0, ancho: ancho, siguiente: siguiente, hechas: hechas)),
          ),
          // Paradas, letreros, Zati y su globo, en coordenadas del diseño.
          Positioned(
            left: ox,
            top: oy,
            width: d.tamano.width * k,
            height: d.tamano.height * k,
            child: FittedBox(
              child: SizedBox(
                width: d.tamano.width,
                height: d.tamano.height,
                child: Stack(clipBehavior: Clip.none, children: [
                  for (var i = 0; i < 4; i++) ..._parada(i, d, ancho),
                  _zati(d, mover),
                  _globo(d, ancho),
                ]),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(ancho ? 18 : 12),
              child: ancho
                  ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _BotonRegresar(texto: true, onTap: () => Navigator.pop(context)),
                      const Expanded(child: _Titulo(grande: true)),
                      SizedBox(width: 260, child: _Avance(hechas: hechasN)),
                    ])
                  : Column(mainAxisSize: MainAxisSize.min, children: [
                      Row(children: [
                        _BotonRegresar(texto: false, onTap: () => Navigator.pop(context)),
                        const Expanded(child: _Titulo(grande: false)),
                        const SizedBox(width: 48),
                      ]),
                      const SizedBox(height: 10),
                      _Avance(hechas: hechasN),
                    ]),
            ),
          ),
        ]);
      }),
    );
  }

  List<Widget> _parada(int i, DisenoCamino d, bool ancho) {
    final o = VocacionScreen.opciones[i];
    final r = d.paradas[i];
    final e = d.etiquetas[i];
    final ahora = i == siguiente;
    final texto = '${i + 1} · ${ancho ? o.etiqueta : o.etiquetaCorta}${hechas[i] ? ' ✓' : ''}';
    return [
      Positioned.fromRect(
        rect: r,
        child: Tooltip(
          message: o.titulo,
          child: Semantics(
            button: true,
            label: o.titulo,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => abrir(i)),
            ),
          ),
        ),
      ),
      Positioned(
        left: e.dx - 150,
        width: 300,
        top: e.dy,
        child: Center(
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => abrir(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: EdgeInsets.symmetric(horizontal: ancho ? 12 : 10, vertical: 5),
                decoration: BoxDecoration(
                  color: ahora ? const Color(0xFFE8590C) : const Color(0xE81B1040),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: ahora ? Colors.white : (hechas[i] ? const Color(0xFFFFD54F) : Colors.white54), width: 2),
                  boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 6, offset: Offset(0, 3))],
                ),
                child: Text(texto, style: TextStyle(color: Colors.white, fontFamily: 'LilitaOne', fontSize: d.letra)),
              ),
            ),
          ),
        ),
      ),
    ];
  }

  Widget _zati(DisenoCamino d, bool mover) {
    final p = d.zati[siguiente];
    final zati = Zati(size: d.tamZati);
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      left: p.dx,
      top: p.dy,
      child: IgnorePointer(child: mover ? Reloj(builder: (_, t) => Transform.translate(offset: Offset(0, math.sin(t * 2) * 3), child: zati)) : zati),
    );
  }

  Widget _globo(DisenoCamino d, bool ancho) {
    final p = d.globo[siguiente];
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      left: p.dx,
      top: p.dy,
      width: d.anchoGlobo,
      child: IgnorePointer(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 10, offset: Offset(0, 4))],
          ),
          child: Text(
            _mensaje(!ancho),
            style: TextStyle(color: const Color(0xFF3B1F6E), fontWeight: FontWeight.w800, fontSize: ancho ? 14 : 13.5, height: 1.25),
          ),
        ),
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo({required this.grande});
  final bool grande;
  @override
  Widget build(BuildContext context) => FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(children: [
          Text('VOCACIÓN',
              style: TextStyle(color: Colors.white, fontSize: grande ? 40 : 30, fontFamily: 'LilitaOne', letterSpacing: 1, shadows: const [
                Shadow(color: Color(0xFF2A1660), offset: Offset(0, 3)),
                Shadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 5))
              ])),
          Text('El camino al futuro',
              style: TextStyle(
                  color: const Color(0xFFFFE082),
                  fontSize: grande ? 17 : 14,
                  fontWeight: FontWeight.w800,
                  shadows: const [Shadow(color: Colors.black54, blurRadius: 4)])),
        ]),
      );
}

/// Barra «Tu camino · n de 4 paradas».
class _Avance extends StatelessWidget {
  const _Avance({required this.hechas});
  final int hechas;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
        decoration: BoxDecoration(
          color: const Color(0xCC1B1040),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white38, width: 2),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text.rich(
            TextSpan(children: [
              const TextSpan(text: 'Tu camino · '),
              TextSpan(text: '$hechas de 4', style: const TextStyle(fontWeight: FontWeight.w900)),
              const TextSpan(text: ' paradas'),
            ]),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: hechas / 4),
              duration: const Duration(milliseconds: 600),
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 12,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation(Color(0xFFFFC233)),
              ),
            ),
          ),
        ]),
      );
}

/// Botón amarillo de regresar, con relieve; en celular solo la flecha.
class _BotonRegresar extends StatefulWidget {
  const _BotonRegresar({required this.texto, required this.onTap});
  final bool texto;
  final VoidCallback onTap;
  @override
  State<_BotonRegresar> createState() => _BotonRegresarState();
}

class _BotonRegresarState extends State<_BotonRegresar> {
  bool _abajo = false;
  @override
  Widget build(BuildContext context) => Tooltip(
        message: 'Volver',
        child: Semantics(
          button: true,
          label: 'Volver',
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTapDown: (_) => setState(() => _abajo = true),
              onTapCancel: () => setState(() => _abajo = false),
              onTapUp: (_) => setState(() => _abajo = false),
              onTap: widget.onTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 90),
                transform: Matrix4.translationValues(0, _abajo ? 3 : 0, 0),
                height: 46,
                padding: EdgeInsets.fromLTRB(6, 0, widget.texto ? 18 : 6, 0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFE082), Color(0xFFFFB300)]),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFFC77800), offset: Offset(0, _abajo ? 1 : 4)),
                    const BoxShadow(color: Colors.black38, blurRadius: 10, offset: Offset(0, 6)),
                  ],
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: Color(0xFFE8590C)),
                  ),
                  if (widget.texto) ...[
                    const SizedBox(width: 8),
                    const Text('Regresar', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 18, color: Color(0xFF4A2A00))),
                  ],
                ]),
              ),
            ),
          ),
        ),
      );
}
