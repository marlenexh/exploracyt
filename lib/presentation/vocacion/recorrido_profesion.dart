import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/worlds.dart' show mundos;
import '../biology/tema1/comunes.dart' show Reloj;
import '../ciencia/barajar.dart';
import 'escena_profesion.dart';
import 'fondo_vocacion.dart';
import 'profesiones_datos.dart';
import 'recorrido_datos.dart';
import 'test_intereses_screen.dart' show BotonRegresar;
import 'zati_uniforme.dart';

const _tinta = Color(0xFF172040);
const _dorado = Color(0xFFFFD54F);
const _verde = Color(0xFF43A047);
const _rojo = Color(0xFFE53935);

/// Las 4 estaciones del recorrido de cada profesión.
const estacionesTaller = [
  ('🧤', 'Equipa a Zati', 'Sus herramientas'),
  ('📖', 'Un día en su trabajo', 'Historieta'),
  ('🗺️', '¿Dónde trabajo?', 'Lugares'),
  ('🎮', 'Prueba el trabajo', 'Minijuego'),
];

/// Recorrido de una profesión: 4 estaciones con juegos y un premio al final.
class RecorridoProfesionScreen extends StatefulWidget {
  const RecorridoProfesionScreen({super.key, required this.profesion, required this.favorita, required this.onFavorita});
  final ProfesionInfo profesion;
  final bool favorita;
  final VoidCallback onFavorita;

  /// Estaciones terminadas, guardadas como «profesión|número».
  static const claveEstaciones = 'vocacion.taller.estaciones';

  @override
  State<RecorridoProfesionScreen> createState() => RecorridoProfesionScreenState();
}

class RecorridoProfesionScreenState extends State<RecorridoProfesionScreen> {
  late bool favorita = widget.favorita;
  final hechas = <int>{};
  ProfesionInfo get p => widget.profesion;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final pref = await SharedPreferences.getInstance();
    final l = pref.getStringList(RecorridoProfesionScreen.claveEstaciones) ?? [];
    if (!mounted) return;
    setState(() {
      for (final e in l) {
        final i = e.lastIndexOf('|');
        if (i > 0 && e.substring(0, i) == p.nombre) hechas.add(int.tryParse(e.substring(i + 1)) ?? -1);
      }
    });
  }

  Future<void> marcar(int i) async {
    setState(() => hechas.add(i));
    final pref = await SharedPreferences.getInstance();
    final l = (pref.getStringList(RecorridoProfesionScreen.claveEstaciones) ?? []).toSet()..add('${p.nombre}|$i');
    await pref.setStringList(RecorridoProfesionScreen.claveEstaciones, l.toList());
  }

  bool abierta(int i) => i == 0 || hechas.contains(i - 1);
  bool get premioAbierto => hechas.containsAll(const [0, 1, 2, 3]);

  /// Siguiente estación por hacer (4: el premio).
  int get siguiente {
    for (var i = 0; i < 4; i++) {
      if (!hechas.contains(i)) return i;
    }
    return 4;
  }

  void alternarFavorita() {
    widget.onFavorita();
    setState(() => favorita = !favorita);
  }

  Widget pantallaEstacion(int i) => switch (i) {
        0 => EquipaZatiScreen(profesion: p),
        1 => HistorietaProfesionScreen(profesion: p),
        2 => DondeTrabajoScreen(profesion: p),
        _ => PruebaTrabajoScreen(profesion: p),
      };

  Future<void> abrir(int i) async {
    if (i == 4) {
      if (!premioAbierto) return _avisoCerrada();
      await Navigator.push(context, MaterialPageRoute(builder: (_) => PremioProfesionScreen(profesion: p, favorita: favorita, onFavorita: alternarFavorita)));
      return;
    }
    if (!abierta(i)) return _avisoCerrada();
    final ok = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => pantallaEstacion(i)));
    if (ok == true) await marcar(i);
  }

  void _avisoCerrada() => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('Primero termina la estación ${siguiente + 1}.')));

  String get mensajeZati => switch (siguiente) {
        0 => '¡Me puse ${nombreUniforme(uniformeDe(p.escena))}! Empieza por la estación 1: ayúdame a juntar mis herramientas.',
        1 => '¡Ya tengo mis herramientas! Ahora mira cómo es un día en mi trabajo.',
        2 => '¿Sabes dónde trabajo? Descúbrelo en la estación 3.',
        3 => '¡Última estación! Prueba mi trabajo con un juego.',
        _ => '¡Terminaste el recorrido! Abre tu premio.',
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        const FondoVocacion(velo: 0.35),
        SafeArea(
          child: LayoutBuilder(builder: (context, c) {
            final ancho = c.maxWidth > 760;
            return Column(children: [
              BarraEstacion(
                titulo: p.nombre,
                subtitulo: ancho ? 'Zati se puso: ${nombreUniforme(uniformeDe(p.escena))} · Recorre las 4 estaciones' : 'Recorre las 4 estaciones',
                profesion: p,
                accion: IconButton.filled(
                  tooltip: favorita ? 'Sacar de mi caja' : 'Guardar en mi caja',
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                  onPressed: alternarFavorita,
                  icon: Icon(favorita ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: const Color(0xFFFF4081)),
                ),
              ),
              Expanded(child: ancho ? _cuerpoAncho(c) : _cuerpoAngosto()),
            ]);
          }),
        ),
      ]),
    );
  }

  Widget _boton() => FilledButton(
        style: FilledButton.styleFrom(
            backgroundColor: _dorado,
            foregroundColor: _tinta,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            textStyle: const TextStyle(fontFamily: 'LilitaOne', fontSize: 19)),
        onPressed: () => abrir(siguiente),
        child: Text(siguiente == 4 ? 'Abrir mi premio ⭐' : 'Ir a la estación ${siguiente + 1} ›'),
      );

  Widget _cuerpoAncho(BoxConstraints c) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
      child: Column(children: [
        Expanded(
          child: LayoutBuilder(builder: (context, cc) {
            final w = (cc.maxWidth - 4 * 18) / 5;
            return Stack(children: [
              Positioned.fill(child: CustomPaint(painter: _CaminoEstaciones(5))),
              Positioned.fill(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                for (var i = 0; i < 5; i++) ...[
                  if (i > 0) const SizedBox(width: 18),
                  Transform.translate(offset: Offset(0, i.isOdd ? 50 : -30), child: SizedBox(width: w, child: _tarjeta(i, false))),
                ],
              ])),
            ]);
          }),
        ),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          SizedBox(height: 170, child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color)),
          const SizedBox(width: 10),
          Expanded(child: GloboZati(texto: mensajeZati)),
          const SizedBox(width: 16),
          _boton(),
        ]),
      ]),
    );
  }

  Widget _cuerpoAngosto() => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: Column(children: [
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            SizedBox(height: 120, child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color)),
            const SizedBox(width: 8),
            Expanded(child: GloboZati(texto: mensajeZati, tamano: 14)),
          ]),
          const SizedBox(height: 10),
          for (var i = 0; i < 5; i++)
            Padding(
              padding: EdgeInsets.only(bottom: 10, left: i.isOdd ? 44 : 0, right: i.isOdd ? 0 : 44),
              child: _tarjeta(i, true),
            ),
          const SizedBox(height: 4),
          _boton(),
        ]),
      );

  Widget _tarjeta(int i, bool fila) {
    final premio = i == 4;
    final (ico, titulo, sub) = premio ? ('⭐', 'Dato curioso', 'y estrella') : estacionesTaller[i];
    final hecha = !premio && hechas.contains(i);
    final actual = i == siguiente;
    final cerrada = premio ? !premioAbierto : !abierta(i);
    final sello = hecha
        ? (_verde, Icons.check_rounded)
        : cerrada
            ? (const Color(0xFF90A4AE), Icons.lock_rounded)
            : (const Color(0xFFFFB300), Icons.play_arrow_rounded);
    final textos = [
      Text(premio ? 'Premio' : 'Estación ${i + 1}', style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 15, color: Color(0xFF7C4DFF))),
      Text(titulo,
          textAlign: fila ? TextAlign.start : TextAlign.center,
          style: TextStyle(fontFamily: 'LilitaOne', fontSize: fila ? 18 : 20, color: _tinta, height: 1.05)),
      Text(sub, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF5C6288))),
    ];
    final icono =
        Reloj(builder: (_, t) => Transform.scale(scale: actual ? 1 + 0.08 * math.sin(t * 4) : 1, child: Text(ico, style: TextStyle(fontSize: fila ? 38 : 54))));
    return Tooltip(
      message: premio ? 'Premio' : 'Estación ${i + 1}: $titulo',
      child: GestureDetector(
        onTap: () => abrir(i),
        child: Opacity(
          opacity: cerrada ? 0.72 : 1,
          child: Stack(clipBehavior: Clip.none, children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: fila ? 10 : 16),
              decoration: BoxDecoration(
                color: hecha ? const Color(0xFFE8F5E9) : (premio ? const Color(0xFFFFF8E1) : (cerrada ? const Color(0xFFECEFF1) : Colors.white)),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: hecha ? const Color(0xFF66BB6A) : (actual ? _dorado : Colors.white), width: 4),
                boxShadow: [
                  if (actual) BoxShadow(color: _dorado.withValues(alpha: 0.6), blurRadius: 18, spreadRadius: 4),
                  const BoxShadow(color: Colors.black26, offset: Offset(0, 6)),
                ],
              ),
              child: fila
                  ? Row(children: [icono, const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: textos))])
                  : Column(mainAxisSize: MainAxisSize.min, children: [textos[0], icono, textos[1], textos[2]]),
            ),
            Positioned(
              right: -8,
              top: -8,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: sello.$1, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                child: Icon(sello.$2, color: Colors.white, size: 20),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _CaminoEstaciones extends CustomPainter {
  _CaminoEstaciones(this.n);
  final int n;
  @override
  void paint(Canvas canvas, Size s) {
    final path = Path()..moveTo(s.width * .08, s.height * .5);
    for (var i = 1; i < n; i++) {
      final x0 = s.width * (i - .5) / n, x1 = s.width * (i + .5) / n;
      path.cubicTo(x0 + s.width * .06, s.height * (i.isOdd ? .78 : .35), x1 - s.width * .06, s.height * (i.isOdd ? .78 : .35), x1, s.height * .5);
    }
    final pintura = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (final m in path.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 22) {
        canvas.drawPath(m.extractPath(d, d + 3), pintura);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CaminoEstaciones old) => false;
}

// ---------------------------------------------------------------- comunes

/// Barra de arriba de las pantallas del recorrido.
class BarraEstacion extends StatelessWidget {
  const BarraEstacion({super.key, required this.titulo, required this.subtitulo, required this.profesion, this.accion});
  final String titulo, subtitulo;
  final ProfesionInfo profesion;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    final angosto = MediaQuery.sizeOf(context).width < 600;
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      color: const Color(0xFF1B2A5E),
      child: Row(children: [
        BotonRegresar(compacto: angosto),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(titulo,
                maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontFamily: 'LilitaOne', fontSize: angosto ? 18 : 23, color: Colors.white)),
            Text(subtitulo,
                maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w600)),
          ]),
        ),
        if (!angosto)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(color: profesion.color, borderRadius: BorderRadius.circular(16)),
            child: Text('${profesion.emoji} ${profesion.area}', style: const TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: 15)),
          ),
        if (accion != null) ...[const SizedBox(width: 8), accion!],
      ]),
    );
  }
}

/// Globo de texto de Zati.
class GloboZati extends StatelessWidget {
  const GloboZati({super.key, required this.texto, this.tamano = 16, this.color = const Color(0xFF7C4DFF)});
  final String texto;
  final double tamano;
  final Color color;
  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: Container(
          key: ValueKey(texto),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color, width: 3),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
          ),
          child: Text(texto, style: TextStyle(fontSize: tamano, fontWeight: FontWeight.w700, color: _tinta, height: 1.25)),
        ),
      );
}

/// Pastilla del marcador (tiempo, avance, corazones).
Widget pastilla(String t) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: const Color(0xFF1B2A5E), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white, width: 2.5)),
      child: Text(t, style: const TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: 17)),
    );

String corazones(int vidas) => '${'❤️' * vidas}${'🤍' * (3 - vidas)}';

/// Botón para terminar una estación y volver al recorrido.
Widget botonTerminar(BuildContext context) => FilledButton.icon(
      style: FilledButton.styleFrom(
          backgroundColor: _verde,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          textStyle: const TextStyle(fontFamily: 'LilitaOne', fontSize: 19)),
      onPressed: () => Navigator.pop(context, true),
      icon: const Icon(Icons.check_rounded),
      label: const Text('¡Listo! Terminar estación'),
    );

Widget _marco({required Widget hijo, List<Color> fondo = const [Color(0xFFE3F2FD), Color(0xFFBBDEFB)]}) => Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: fondo)),
        child: SafeArea(child: hijo),
      ),
    );

// ---------------------------------------------------------------- estación 1

/// Estación 1: arrastra a Zati las herramientas de la profesión.
class EquipaZatiScreen extends StatefulWidget {
  const EquipaZatiScreen({super.key, required this.profesion});
  final ProfesionInfo profesion;
  @override
  State<EquipaZatiScreen> createState() => EquipaZatiScreenState();
}

class EquipaZatiScreenState extends State<EquipaZatiScreen> {
  ProfesionInfo get p => widget.profesion;

  /// (emoji, nombre, profesión a la que pertenece o vacío si es propia)
  late final List<(String, String, String)> mesa = () {
    final l = [for (final h in p.herramientas) (h.$1, h.$2, ''), ...distractoresHerramienta(p)];
    return [for (final i in ordenOpciones('equipa-${p.nombre}', l.length)) l[i]];
  }();
  final puestas = <String>[];
  String? equivocada;
  late String mensaje = 'Arrastra a Zati (o toca) las herramientas que uso en mi trabajo. ¡Cuidado, hay dos que no son mías!';

  bool get listo => puestas.length == p.herramientas.length;

  void soltar((String, String, String) h) {
    if (puestas.contains(h.$2) || listo) return;
    setState(() {
      if (h.$3.isEmpty) {
        puestas.add(h.$2);
        equivocada = null;
        mensaje = listo ? '¡Listo! Ya tengo todas mis herramientas.' : '¡Sí! ${h.$2}: ${usoDe(h.$2)}';
      } else {
        equivocada = h.$2;
        mensaje = '¡Esa no es mía! ${h.$2} la usa quien estudia ${h.$3}.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _marco(
      hijo: LayoutBuilder(builder: (context, c) {
        final ancho = c.maxWidth > 760;
        final zati = DragTarget<(String, String, String)>(
          onAcceptWithDetails: (d) => soltar(d.data),
          builder: (_, cand, __) => AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [Colors.white.withValues(alpha: cand.isEmpty ? 0.6 : 0.95), Colors.transparent]),
            ),
            child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color),
          ),
        );
        final ranuras = Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
          for (var i = 0; i < p.herramientas.length; i++)
            Container(
              width: ancho ? 64 : 54,
              height: ancho ? 64 : 54,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: i < puestas.length ? Colors.white : Colors.white54,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _tinta, width: 3),
              ),
              child: Text(i < puestas.length ? p.herramientas.firstWhere((h) => h.$2 == puestas[i]).$1 : '?',
                  style: TextStyle(fontSize: i < puestas.length ? 30 : 22, fontFamily: 'LilitaOne', color: Colors.black38)),
            ),
        ]);
        final mesaW = Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFA1887F), Color(0xFF8D6E63)]),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF5D4037), width: 4),
            boxShadow: const [BoxShadow(color: Color(0xFF4E342E), offset: Offset(0, 8))],
          ),
          child: GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: ancho ? 1.3 : 0.85,
            children: [for (final h in mesa) _herramienta(h, ancho)],
          ),
        );
        final pie = listo ? botonTerminar(context) : const SizedBox.shrink();
        final cuerpo = ancho
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 300,
                  child: Column(children: [
                    Align(alignment: Alignment.centerLeft, child: pastilla('🧰 ${puestas.length} de ${p.herramientas.length}')),
                    const SizedBox(height: 6),
                    SizedBox(height: 330, child: zati),
                    const SizedBox(height: 8),
                    ranuras,
                  ]),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(children: [
                    GloboZati(texto: mensaje, color: equivocada != null ? _rojo : const Color(0xFF7C4DFF)),
                    const SizedBox(height: 16),
                    mesaW,
                    const SizedBox(height: 16),
                    pie,
                  ]),
                ),
              ])
            : Column(children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(width: 130, height: 180, child: zati),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      pastilla('🧰 ${puestas.length} de ${p.herramientas.length}'),
                      const SizedBox(height: 8),
                      GloboZati(texto: mensaje, tamano: 14, color: equivocada != null ? _rojo : const Color(0xFF7C4DFF)),
                    ]),
                  ),
                ]),
                const SizedBox(height: 8),
                ranuras,
                const SizedBox(height: 12),
                mesaW,
                const SizedBox(height: 14),
                pie,
              ]);
        return Column(children: [
          BarraEstacion(titulo: 'Equipa a Zati', subtitulo: '${p.nombre} · Estación 1 de 4', profesion: p),
          Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: cuerpo)),
        ]);
      }),
    );
  }

  Widget _herramienta((String, String, String) h, bool ancho) {
    final puesta = puestas.contains(h.$2);
    final mal = equivocada == h.$2;
    final carta = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      transform: Matrix4.rotationZ(mal ? -0.12 : 0),
      decoration: BoxDecoration(
        color: puesta ? Colors.white38 : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: mal ? _rojo : (puesta ? Colors.white70 : _tinta), width: 3.5),
        boxShadow: puesta ? null : const [BoxShadow(color: Colors.black26, offset: Offset(0, 4))],
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(h.$1, style: TextStyle(fontSize: ancho ? 40 : 34, color: puesta ? Colors.black26 : null)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(h.$2,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(fontFamily: 'LilitaOne', fontSize: ancho ? 14 : 12, color: puesta ? Colors.black38 : _tinta, height: 1.05)),
        ),
      ]),
    );
    if (puesta) return carta;
    return Tooltip(
      message: 'Herramienta ${h.$2}',
      child: Draggable<(String, String, String)>(
        data: h,
        feedback: Material(color: Colors.transparent, child: SizedBox(width: 120, height: 100, child: Opacity(opacity: 0.9, child: carta))),
        childWhenDragging: Opacity(opacity: 0.3, child: carta),
        child: GestureDetector(onTap: () => soltar(h), child: carta),
      ),
    );
  }
}

// ---------------------------------------------------------------- estación 2

/// Estación 2: historieta de 4 viñetas con un día de trabajo.
class HistorietaProfesionScreen extends StatefulWidget {
  const HistorietaProfesionScreen({super.key, required this.profesion});
  final ProfesionInfo profesion;
  @override
  State<HistorietaProfesionScreen> createState() => HistorietaProfesionScreenState();
}

class HistorietaProfesionScreenState extends State<HistorietaProfesionScreen> {
  ProfesionInfo get p => widget.profesion;

  /// Cuántas viñetas están destapadas.
  int vistas = 1;
  final pagina = PageController();
  String? aviso;

  bool get listo => vistas >= p.dia.length;

  @override
  void dispose() {
    pagina.dispose();
    super.dispose();
  }

  void destapar(int i) {
    if (i < vistas) return;
    setState(() {
      if (i == vistas) {
        vistas++;
        aviso = null;
      } else {
        aviso = 'Primero destapa la viñeta ${vistas + 1}.';
      }
    });
  }

  void siguienteVineta({bool celular = false}) {
    if (!listo) destapar(vistas);
    if (celular && pagina.hasClients) {
      final actual = (pagina.page ?? 0).round();
      if (actual < p.dia.length - 1) pagina.animateToPage(actual + 1, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _marco(
      fondo: const [Color(0xFF5B6FD8), Color(0xFFC9D1FF)],
      hijo: LayoutBuilder(builder: (context, c) {
        final ancho = c.maxWidth > 760;
        final texto =
            aviso ?? (listo ? '¡Así es un día en mi trabajo! Ya puedes terminar la estación.' : 'Toca la viñeta ${vistas + 1} para ver qué pasa después.');
        return Column(children: [
          BarraEstacion(titulo: 'Un día en su trabajo', subtitulo: '${p.nombre} · Estación 2 de 4', profesion: p),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ancho
                  ? Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      for (var i = 0; i < p.dia.length; i++) ...[
                        if (i > 0) const SizedBox(width: 18),
                        Expanded(child: _vineta(i)),
                      ],
                    ])
                  : PageView.builder(
                      controller: pagina,
                      itemCount: p.dia.length,
                      itemBuilder: (_, i) => Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: _vineta(i)),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, spacing: 16, runSpacing: 10, children: [
              SizedBox(width: ancho ? 460 : double.infinity, child: GloboZati(texto: texto, tamano: ancho ? 16 : 14)),
              listo
                  ? botonTerminar(context)
                  : FilledButton(
                      style: FilledButton.styleFrom(
                          backgroundColor: _dorado,
                          foregroundColor: _tinta,
                          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                          textStyle: const TextStyle(fontFamily: 'LilitaOne', fontSize: 19)),
                      onPressed: () => siguienteVineta(celular: !ancho),
                      child: const Text('Siguiente viñeta ›'),
                    ),
            ]),
          ),
        ]);
      }),
    );
  }

  Widget _vineta(int i) {
    final (hora, emoji, actividad) = p.dia[i];
    final tapada = i >= vistas;
    final marcoV = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: _tinta, width: 5),
      boxShadow: const [BoxShadow(color: _tinta, offset: Offset(6, 6))],
    );
    final numero = Positioned(
      left: 8,
      top: 8,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: _dorado, shape: BoxShape.circle, border: Border.all(color: _tinta, width: 3)),
        child: Text('${i + 1}', style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 18, color: _tinta)),
      ),
    );
    return Tooltip(
      message: 'Viñeta ${i + 1}',
      child: GestureDetector(
        onTap: () => destapar(i),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          transitionBuilder: (h, a) => ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(a), child: FadeTransition(opacity: a, child: h)),
          child: tapada
              ? Container(
                  key: ValueKey('t$i'),
                  decoration: marcoV.copyWith(
                    gradient: const LinearGradient(
                        colors: [Color(0xFFE8EBFF), Color(0xFFDFE3FF)], stops: [0.5, 0.5], tileMode: TileMode.repeated, end: Alignment(-0.9, -0.8)),
                  ),
                  child: Stack(children: [
                    numero,
                    Center(
                      child: Reloj(
                        builder: (_, t) => Transform.scale(
                          scale: i == vistas ? 1 + 0.06 * math.sin(t * 4) : 1,
                          child: const Column(mainAxisSize: MainAxisSize.min, children: [
                            Text('?', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 80, color: Color(0xFF5B6FD8), height: 1)),
                            Text('Toca para ver\nqué pasa',
                                textAlign: TextAlign.center, style: TextStyle(fontFamily: 'LilitaOne', fontSize: 20, color: Color(0xFF5B6FD8))),
                          ]),
                        ),
                      ),
                    ),
                  ]),
                )
              : Container(
                  key: ValueKey('v$i'),
                  decoration: marcoV,
                  clipBehavior: Clip.antiAlias,
                  child: LayoutBuilder(builder: (_, c) {
                    return Stack(children: [
                      Positioned.fill(child: EscenaAnimadaProfesion(profesion: p, radio: 0)),
                      Positioned(
                        right: c.maxWidth * 0.06,
                        top: c.maxHeight * 0.22,
                        child: Reloj(
                          builder: (_, t) => Transform.translate(
                            offset: Offset(0, 6 * math.sin(t * 3 + i)),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: _tinta, width: 3)),
                              child: Text(emoji, style: TextStyle(fontSize: math.min(46, c.maxWidth * 0.17))),
                            ),
                          ),
                        ),
                      ),
                      numero,
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(color: _tinta, borderRadius: BorderRadius.circular(10)),
                          child: Text(hora, style: const TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: 15)),
                        ),
                      ),
                      Positioned(
                        left: 8,
                        right: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                          decoration: BoxDecoration(
                              color: const Color(0xFFFFFBE6), borderRadius: BorderRadius.circular(12), border: Border.all(color: _tinta, width: 3)),
                          child: Text(actividad, style: const TextStyle(fontWeight: FontWeight.w800, color: _tinta, fontSize: 15, height: 1.2)),
                        ),
                      ),
                    ]);
                  }),
                ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- estación 3

/// Estación 3: toca los lugares donde trabaja la profesión.
class DondeTrabajoScreen extends StatefulWidget {
  const DondeTrabajoScreen({super.key, required this.profesion});
  final ProfesionInfo profesion;
  @override
  State<DondeTrabajoScreen> createState() => DondeTrabajoScreenState();
}

class DondeTrabajoScreenState extends State<DondeTrabajoScreen> {
  ProfesionInfo get p => widget.profesion;
  late final List<(String, String)> lugares = () {
    final l = [...p.dondeTrabaja, ...distractoresLugar(p)];
    return [for (final i in ordenOpciones('lugares-${p.nombre}', l.length)) l[i]];
  }();
  final acertados = <String>{};
  final fallados = <String>{};
  int vidas = 3;
  late String mensaje = 'Toca los lugares donde puedo trabajar. ¡Son ${p.dondeTrabaja.length}!';

  bool get listo => acertados.length == p.dondeTrabaja.length;
  bool esPropio(String l) => p.dondeTrabaja.any((x) => x.$2 == l);

  void tocar(String l) {
    if (listo || acertados.contains(l) || fallados.contains(l)) return;
    setState(() {
      if (esPropio(l)) {
        acertados.add(l);
        mensaje = listo ? '¡Muy bien! Esos son los lugares donde trabajo.' : '¡Sí! Puedo trabajar en $l.';
      } else {
        fallados.add(l);
        vidas--;
        if (vidas == 0) {
          acertados.clear();
          fallados.clear();
          vidas = 3;
          mensaje = '¡Se acabaron los corazones! Inténtalo otra vez: piensa dónde se usan mis herramientas.';
        } else {
          mensaje = 'En $l no trabajo. ¡Busca otro lugar!';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _marco(
      fondo: const [Color(0xFF81D4FA), Color(0xFFE1F5FE), Color(0xFFC5E1A5)],
      hijo: LayoutBuilder(builder: (context, c) {
        final ancho = c.maxWidth > 760;
        final rejilla = GridView.count(
          crossAxisCount: ancho ? 3 : 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: ancho ? 1.45 : 1.05,
          children: [for (final l in lugares) _lugar(l)],
        );
        final marcador = Wrap(spacing: 8, children: [pastilla('📍 ${acertados.length} de ${p.dondeTrabaja.length}'), pastilla(corazones(vidas))]);
        final cuerpo = ancho
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 270,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    marcador,
                    const SizedBox(height: 14),
                    GloboZati(texto: mensaje, color: fallados.isNotEmpty && !listo ? _rojo : const Color(0xFF7C4DFF)),
                    const SizedBox(height: 10),
                    SizedBox(height: 240, child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color)),
                  ]),
                ),
                const SizedBox(width: 24),
                Expanded(child: Column(children: [rejilla, const SizedBox(height: 18), if (listo) botonTerminar(context)])),
              ])
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                marcador,
                const SizedBox(height: 10),
                GloboZati(texto: mensaje, tamano: 14, color: fallados.isNotEmpty && !listo ? _rojo : const Color(0xFF7C4DFF)),
                const SizedBox(height: 14),
                rejilla,
                const SizedBox(height: 16),
                if (listo) Center(child: botonTerminar(context)),
              ]);
        return Column(children: [
          BarraEstacion(titulo: '¿Dónde trabajo?', subtitulo: '${p.nombre} · Estación 3 de 4', profesion: p),
          Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: cuerpo)),
        ]);
      }),
    );
  }

  Widget _lugar((String, String) l) {
    final si = acertados.contains(l.$2), no = fallados.contains(l.$2);
    return Tooltip(
      message: 'Lugar ${l.$2}',
      child: GestureDetector(
        onTap: () => tocar(l.$2),
        child: Stack(clipBehavior: Clip.none, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: si ? const Color(0xFFE8F5E9) : (no ? const Color(0xFFFFEBEE) : Colors.white),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: si ? _verde : (no ? _rojo : _tinta), width: 4),
              boxShadow: [
                if (si) const BoxShadow(color: Color(0xFFA5D6A7), spreadRadius: 5),
                const BoxShadow(color: Colors.black26, offset: Offset(0, 5)),
              ],
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(l.$1, style: const TextStyle(fontSize: 50)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(l.$2,
                    textAlign: TextAlign.center, maxLines: 2, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 16, color: _tinta, height: 1.05)),
              ),
            ]),
          ),
          if (si || no)
            Positioned(
              right: -10,
              top: -10,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: si ? _verde : _rojo, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                child: Icon(si ? Icons.check_rounded : Icons.close_rounded, color: Colors.white, size: 22),
              ),
            ),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------- estación 4

/// Estación 4: minijuego de 30 segundos sobre el trabajo de la profesión.
class PruebaTrabajoScreen extends StatefulWidget {
  const PruebaTrabajoScreen({super.key, required this.profesion});
  final ProfesionInfo profesion;
  static const segundos = 30;
  @override
  State<PruebaTrabajoScreen> createState() => PruebaTrabajoScreenState();
}

class PruebaTrabajoScreenState extends State<PruebaTrabajoScreen> {
  ProfesionInfo get p => widget.profesion;
  late final JuegoProfesion juego = juegoDe(p);
  Timer? _reloj;
  int restante = PruebaTrabajoScreen.segundos;
  int vidas = 3;
  bool empezado = false, ganado = false, perdido = false;
  String? aviso;

  // tocar
  late List<(Offset, bool)> objetos;
  final tocados = <int>{};
  // unir y ordenar
  int avance = 0;
  late List<int> barajados;

  int get meta => switch (juego.tipo) {
        TipoJuego.tocar => objetos.where((o) => o.$2).length,
        TipoJuego.unir => juego.puntos.length,
        TipoJuego.ordenar => juego.pasos.length,
      };
  int get logrados => juego.tipo == TipoJuego.tocar ? tocados.length : avance;

  @override
  void initState() {
    super.initState();
    _preparar();
  }

  @override
  void dispose() {
    _reloj?.cancel();
    super.dispose();
  }

  void _preparar() {
    final r = math.Random(p.nombre.length * 7 + 3);
    final pts = <Offset>[];
    var intentos = 0;
    while (pts.length < 13 && intentos < 2000) {
      intentos++;
      final a = r.nextDouble() * 2 * math.pi, d = math.sqrt(r.nextDouble()) * 0.38;
      final o = Offset(0.5 + d * math.cos(a), 0.5 + d * math.sin(a));
      if (pts.every((q) => (q - o).distance > 0.15)) pts.add(o);
    }
    objetos = [for (var i = 0; i < pts.length; i++) (pts[i], i < 8)];
    barajados = ordenOpciones('ordenar-${p.nombre}', juego.pasos.length);
  }

  void empezar() {
    _reloj?.cancel();
    setState(() {
      empezado = true;
      ganado = perdido = false;
      restante = PruebaTrabajoScreen.segundos;
      vidas = 3;
      tocados.clear();
      avance = 0;
      aviso = null;
    });
    _reloj = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() {
        restante--;
        if (restante <= 0) {
          t.cancel();
          perdido = true;
          aviso = '¡Se acabó el tiempo! Inténtalo otra vez.';
        }
      });
    });
  }

  void _fallo(String texto) {
    vidas--;
    aviso = texto;
    if (vidas <= 0) {
      _reloj?.cancel();
      perdido = true;
      aviso = '¡Se acabaron los corazones! Inténtalo otra vez.';
    }
  }

  void _revisarGanado() {
    if (logrados >= meta) {
      _reloj?.cancel();
      ganado = true;
      aviso = null;
    }
  }

  bool get jugando => empezado && !ganado && !perdido;

  void tocarObjeto(int i) {
    if (!jugando || tocados.contains(i)) return;
    setState(() {
      if (objetos[i].$2) {
        tocados.add(i);
        aviso = null;
        _revisarGanado();
      } else {
        _fallo('¡Esos son ${juego.nombreMalo}, déjalos!');
      }
    });
  }

  void tocarPunto(int i) {
    if (!jugando || i < avance) return;
    setState(() {
      if (i == avance) {
        avance++;
        aviso = null;
        _revisarGanado();
      } else {
        _fallo('Ese no va todavía. Busca el ${juego.puntos[avance].$3}.');
      }
    });
  }

  void tocarPaso(int i) {
    if (!jugando || i < avance) return;
    setState(() {
      if (i == avance) {
        avance++;
        aviso = null;
        _revisarGanado();
      } else {
        _fallo('Ese paso va después. ¿Qué se hace primero?');
      }
    });
  }

  String get _icono => switch (juego.tipo) { TipoJuego.tocar => juego.bueno, TipoJuego.unir => '✨', TipoJuego.ordenar => '🧩' };

  @override
  Widget build(BuildContext context) {
    final oscuro = juego.tipo != TipoJuego.ordenar;
    return _marco(
      fondo: oscuro ? const [Color(0xFF263238), Color(0xFF37474F)] : const [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
      hijo: LayoutBuilder(builder: (context, c) {
        final ancho = c.maxWidth > 760;
        final marcador = Wrap(spacing: 8, runSpacing: 6, children: [
          pastilla('⏱ 0:${restante.toString().padLeft(2, '0')}'),
          pastilla('$_icono $logrados de $meta'),
          pastilla(corazones(vidas)),
        ]);
        final lado = math.min(ancho ? c.maxHeight - 170 : c.maxWidth - 32, 560.0).clamp(240.0, 560.0);
        final area = SizedBox(width: juego.tipo == TipoJuego.ordenar ? null : lado, height: juego.tipo == TipoJuego.ordenar ? null : lado, child: _area(lado));
        final instruccion =
            GloboZati(texto: aviso ?? juego.instruccion, tamano: ancho ? 16 : 14, color: aviso != null && !ganado ? _rojo : const Color(0xFF7C4DFF));
        final explica = Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ganado ? '¡Lo lograste! 🎉' : '¿Qué estoy haciendo?',
                style: TextStyle(fontFamily: 'LilitaOne', fontSize: 20, color: ganado ? _verde : Color.lerp(p.color, Colors.black, 0.3))),
            const SizedBox(height: 4),
            Text(juego.explicacion, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _tinta)),
          ]),
        );
        final accion = ganado
            ? botonTerminar(context)
            : (!empezado || perdido)
                ? FilledButton.icon(
                    style: FilledButton.styleFrom(
                        backgroundColor: _dorado,
                        foregroundColor: _tinta,
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                        textStyle: const TextStyle(fontFamily: 'LilitaOne', fontSize: 19)),
                    onPressed: empezar,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(perdido ? 'Intentar otra vez' : '¡Empezar!'),
                  )
                : const SizedBox.shrink();
        final cuerpo = ancho
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 260,
                  child: Column(children: [
                    instruccion,
                    const SizedBox(height: 10),
                    SizedBox(height: 220, child: ZatiUniforme(uniforme: uniformeDe(p.escena), color: p.color)),
                  ]),
                ),
                const SizedBox(width: 20),
                Expanded(child: Column(children: [marcador, const SizedBox(height: 10), area])),
                const SizedBox(width: 20),
                SizedBox(width: 300, child: Column(children: [explica, const SizedBox(height: 16), accion])),
              ])
            : Column(children: [
                marcador,
                const SizedBox(height: 10),
                instruccion,
                const SizedBox(height: 12),
                area,
                const SizedBox(height: 12),
                accion,
                const SizedBox(height: 12),
                explica,
              ]);
        return Column(children: [
          BarraEstacion(titulo: 'Prueba el trabajo', subtitulo: '${p.nombre} · Estación 4 de 4 · 30 segundos', profesion: p),
          Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: cuerpo)),
        ]);
      }),
    );
  }

  Widget _area(double lado) => switch (juego.tipo) {
        TipoJuego.tocar => _areaTocar(lado),
        TipoJuego.unir => _areaUnir(lado),
        TipoJuego.ordenar => _areaOrdenar(),
      };

  BoxDecoration get _decoracionMarco => switch (juego.marco) {
        'rio' => BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF4FC3F7), Color(0xFF0277BD)]),
            border: Border.all(color: const Color(0xFF8D6E63), width: 14)),
        'pantalla' =>
          BoxDecoration(borderRadius: BorderRadius.circular(24), color: const Color(0xFF0B1437), border: Border.all(color: const Color(0xFF90A4AE), width: 14)),
        'banda' => BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(colors: [Color(0xFF78909C), Color(0xFF546E7A)]),
            border: Border.all(color: const Color(0xFF37474F), width: 14)),
        _ => BoxDecoration(
            shape: BoxShape.circle,
            gradient: const RadialGradient(colors: [Color(0xFFF6FFF0), Color(0xFFD9F2C8), Color(0xFFB7DBA0)]),
            border: Border.all(color: const Color(0xFF2B2F45), width: 14),
            boxShadow: const [BoxShadow(color: Color(0xFF8890B5), spreadRadius: 6)]),
      };

  Widget _areaTocar(double lado) => Container(
        decoration: _decoracionMarco,
        child: LayoutBuilder(builder: (_, c) {
          final t = c.maxWidth * 0.13;
          return Stack(children: [
            for (var i = 0; i < objetos.length; i++)
              Positioned(
                left: objetos[i].$1.dx * c.maxWidth - t / 2,
                top: objetos[i].$1.dy * c.maxHeight - t / 2,
                width: t,
                height: t,
                child: Tooltip(
                  message: objetos[i].$2 ? '${juego.nombreBueno} $i' : '${juego.nombreMalo} $i',
                  child: GestureDetector(
                    onTap: () => tocarObjeto(i),
                    child: Reloj(
                      builder: (_, tt) => Transform.rotate(
                        angle: jugando ? 0.25 * math.sin(tt * 2 + i) : 0,
                        child: Stack(alignment: Alignment.center, children: [
                          Opacity(
                            opacity: tocados.contains(i) ? 0.3 : 1,
                            child: FittedBox(child: Text(objetos[i].$2 ? juego.bueno : juego.malo, style: const TextStyle(fontSize: 40))),
                          ),
                          if (tocados.contains(i))
                            Container(
                              width: t * 0.6,
                              height: t * 0.6,
                              decoration: BoxDecoration(color: _verde, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                              child: Icon(Icons.check_rounded, color: Colors.white, size: t * 0.4),
                            ),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
            if (!empezado) _velo('Toca «¡Empezar!» para jugar'),
          ]);
        }),
      );

  Widget _velo(String t) => Positioned.fill(
        child: IgnorePointer(
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(juego.marco == 'micro' ? 1000 : 20)),
            child: Text(t, textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: 22)),
          ),
        ),
      );

  Widget _areaUnir(double lado) {
    final espacio = juego.tipo == TipoJuego.unir && p.escena == EscenaProfesion.espacio;
    final atomo = p.escena == EscenaProfesion.atomos;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: espacio
            ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0B1437), Color(0xFF283593)])
            : (atomo
                ? const RadialGradient(colors: [Color(0xFF311B92), Color(0xFF1A0B4A)])
                : const LinearGradient(colors: [Color(0xFFFFF8E1), Color(0xFFFFECB3)])),
        border: Border.all(color: Colors.white, width: 5),
      ),
      child: LayoutBuilder(builder: (_, c) {
        final t = c.maxWidth * (juego.puntos.length <= 4 ? 0.2 : 0.13);
        final centros = [for (final q in juego.puntos) Offset(q.$1 * c.maxWidth, q.$2 * c.maxHeight)];
        return Stack(children: [
          if (atomo)
            Center(
              child: Container(
                width: c.maxWidth * 0.2,
                height: c.maxWidth * 0.2,
                decoration: const BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [Color(0xFFFF8A65), Color(0xFFE64A19)])),
                alignment: Alignment.center,
                child: const Text('Núcleo', style: TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: 14)),
              ),
            ),
          Positioned.fill(child: CustomPaint(painter: _Lineas(centros, avance, espacio || atomo ? Colors.white : const Color(0xFFFF8F00)))),
          for (var i = 0; i < juego.puntos.length; i++)
            Positioned(
              left: centros[i].dx - t / 2,
              top: centros[i].dy - t / 2,
              width: t,
              height: t,
              child: Tooltip(
                message: 'Punto ${i + 1}',
                child: GestureDetector(
                  onTap: () => tocarPunto(i),
                  child: Reloj(
                    builder: (_, tt) => Transform.scale(
                      scale: jugando && i == avance ? 1 + 0.1 * math.sin(tt * 5) : 1,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < avance ? const Color(0xFFFFD54F) : Colors.white,
                          border: Border.all(color: i < avance ? Colors.white : const Color(0xFF7C4DFF), width: 4),
                          boxShadow: [if (i < avance) const BoxShadow(color: Color(0xAAFFD54F), blurRadius: 16, spreadRadius: 4)],
                        ),
                        child: FittedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Text(juego.puntos[i].$3, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 28, color: _tinta)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (!empezado) _velo('Toca «¡Empezar!» para jugar'),
        ]);
      }),
    );
  }

  Widget _areaOrdenar() => Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration:
              BoxDecoration(color: Colors.white.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(18), border: Border.all(color: _tinta, width: 3)),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < juego.pasos.length; i++)
              Container(
                width: 150,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                decoration: BoxDecoration(
                  color: i < avance ? const Color(0xFFE8F5E9) : const Color(0xFFF1F3FA),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: i < avance ? _verde : Colors.black12, width: 2.5),
                ),
                child: Text(i < avance ? '${i + 1}. ${juego.pasos[i].$1} ${juego.pasos[i].$2}' : '${i + 1}. ?',
                    style: const TextStyle(fontWeight: FontWeight.w800, color: _tinta, fontSize: 14)),
              ),
          ]),
        ),
        const SizedBox(height: 14),
        Stack(children: [
          Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
            for (final i in barajados)
              if (i >= avance)
                Tooltip(
                  message: 'Paso ${juego.pasos[i].$2}',
                  child: GestureDetector(
                    onTap: () => tocarPaso(i),
                    child: Container(
                      width: 170,
                      height: 124,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _tinta, width: 3.5),
                        boxShadow: const [BoxShadow(color: Colors.black26, offset: Offset(0, 5))],
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(juego.pasos[i].$1, style: const TextStyle(fontSize: 36)),
                        Text(juego.pasos[i].$2,
                            textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 16, color: _tinta, height: 1.05)),
                      ]),
                    ),
                  ),
                ),
          ]),
          if (!empezado) _velo('Toca «¡Empezar!» para jugar'),
        ]),
      ]);
}

class _Lineas extends CustomPainter {
  _Lineas(this.c, this.n, this.color);
  final List<Offset> c;
  final int n;
  final Color color;
  @override
  void paint(Canvas canvas, Size s) {
    final pintura = Paint()
      ..color = color
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i < n; i++) {
      canvas.drawLine(c[i - 1], c[i], pintura);
    }
  }

  @override
  bool shouldRepaint(covariant _Lineas old) => old.n != n;
}

// ---------------------------------------------------------------- premio

/// Premio del recorrido: el dato curioso y guardar la profesión en la caja.
class PremioProfesionScreen extends StatefulWidget {
  const PremioProfesionScreen({super.key, required this.profesion, required this.favorita, required this.onFavorita});
  final ProfesionInfo profesion;
  final bool favorita;
  final VoidCallback onFavorita;
  @override
  State<PremioProfesionScreen> createState() => PremioProfesionScreenState();
}

class PremioProfesionScreenState extends State<PremioProfesionScreen> {
  ProfesionInfo get p => widget.profesion;
  late bool favorita = widget.favorita;
  bool volteada = false;

  void voltear() => setState(() => volteada = true);
  void guardar() {
    widget.onFavorita();
    setState(() => favorita = !favorita);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        const FondoVocacion(velo: 0.35),
        SafeArea(
          child: Column(children: [
            BarraEstacion(titulo: '¡Terminaste el recorrido!', subtitulo: p.nombre, profesion: p),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Column(children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.3, end: 1),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.elasticOut,
                        builder: (_, v, h) => Transform.scale(scale: v, child: h),
                        child: const Text('⭐', style: TextStyle(fontSize: 90)),
                      ),
                      const Text('¡Ganaste una estrella!',
                          style:
                              TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Colors.white, shadows: [Shadow(color: Colors.black45, blurRadius: 5)])),
                      const SizedBox(height: 14),
                      _dato(),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                            backgroundColor: favorita ? _verde : const Color(0xFFFF4081),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                            textStyle: const TextStyle(fontFamily: 'LilitaOne', fontSize: 18)),
                        onPressed: guardar,
                        icon: Icon(favorita ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                        label: Text(favorita ? 'Guardada en mi caja de herramientas' : 'Guardar en mi caja de herramientas'),
                      ),
                      const SizedBox(height: 16),
                      Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
                        for (final m in p.mundos)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                                color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: _colorMundo(m), width: 2)),
                            child: Text('🗺️ Practícala en el mundo de $m',
                                style: TextStyle(fontWeight: FontWeight.w900, color: Color.lerp(_colorMundo(m), Colors.black, 0.3))),
                          ),
                      ]),
                    ]),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _dato() => Tooltip(
        message: 'Voltear dato curioso',
        child: GestureDetector(
          onTap: voltear,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: volteada ? math.pi : 0),
            duration: const Duration(milliseconds: 500),
            builder: (_, a, __) {
              final frente = a < math.pi / 2;
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(a),
                child: Container(
                  height: 160,
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: frente ? const [Color(0xFFFFCA28), Color(0xFFFF8F00)] : const [Color(0xFFFFF8E1), Color(0xFFFFECB3)]),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
                  ),
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(frente ? 0 : math.pi),
                    child: frente
                        ? const Text('💡 ¿Sabías que…?\nToca para descubrirlo',
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(fontSize: 22, fontFamily: 'LilitaOne', color: Colors.white, shadows: [Shadow(color: Colors.black38, blurRadius: 3)]))
                        : Text(p.dato,
                            textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF5D4037))),
                  ),
                ),
              );
            },
          ),
        ),
      );
}

Color _colorMundo(String nombre) => mundos.firstWhere((m) => m.nombre == nombre, orElse: () => mundos.first).color;
