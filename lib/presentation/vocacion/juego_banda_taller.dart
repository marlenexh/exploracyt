import 'dart:math' as math;

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../biology/tema1/comunes.dart' show BotonJuego;
import '../ciencia/control_dispositivo.dart';
import '../game_widgets.dart' show Zati;
import '../minijuegos/base.dart';
import 'explora_profesiones_screen.dart' show FondoTaller;
import 'profesiones_datos.dart';
import 'test_intereses_screen.dart' show BotonRegresar;

/// Lienzo del juego en computadora (horizontal) y en celular (vertical).
const lienzoHorizontal = Size(640, 360), lienzoVertical = Size(360, 600);

/// Altura de la banda transportadora.
const yBanda = 118.0;

/// Una herramienta que viaja en la banda.
class HerramientaBanda {
  HerramientaBanda(this.emoji, this.nombre, this.duena, this.pos);
  final String emoji, nombre;

  /// Índice de la profesión dueña de la herramienta.
  final int duena;
  Offset pos;
  bool arrastrando = false;
}

/// Lógica de «La banda del taller»: llevar cada herramienta a la caja de su
/// profesión antes de que llegue al final de la banda.
class ModeloBanda extends ModeloJuego {
  ModeloBanda(this.profesionesJuego, {this.lienzo = lienzoHorizontal});

  /// Tamaño del lienzo en el que se juega.
  final Size lienzo;

  /// Las 3 profesiones de las cajas.
  final List<ProfesionInfo> profesionesJuego;
  static const duracion = 60.0, vidasIniciales = 3;

  final herramientas = <HerramientaBanda>[];
  double tiempo = 0, _siguiente = 0, desplazamiento = 0;
  int vidas = vidasIniciales, aciertos = 0;
  HerramientaBanda? _tomada;
  String _mensaje = 'Arrastra cada herramienta a la caja de la profesión que la usa.';

  bool _pendiente = false;

  /// Flame avanza el juego mientras Flutter dibuja: el aviso se deja para
  /// después del cuadro, para no reconstruir la pantalla a la mitad.
  @override
  void notifyListeners() {
    final fase = SchedulerBinding.instance.schedulerPhase;
    if (fase == SchedulerPhase.persistentCallbacks || fase == SchedulerPhase.midFrameMicrotasks) {
      if (_pendiente) return;
      _pendiente = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _pendiente = false;
        super.notifyListeners();
      });
      return;
    }
    super.notifyListeners();
  }

  int _segundo = -1;

  double get velocidad => 55 * (1 + tiempo / 40);
  double get restante => math.max(0, duracion - tiempo);

  /// Caja de cada profesión (abajo, una junto a otra).
  Rect caja(int i) {
    final vertical = lienzo.height > lienzo.width;
    final sep = vertical ? 10.0 : 24.0;
    final w = math.min(180.0, (lienzo.width - 24 - sep * 2) / 3);
    final h = vertical ? 170.0 : 120.0;
    final x0 = (lienzo.width - (w * 3 + sep * 2)) / 2;
    return Rect.fromLTWH(x0 + i * (w + sep), lienzo.height - h - 18, w, h);
  }

  @override
  void reiniciar() {
    herramientas.clear();
    tiempo = 0;
    _siguiente = 0.3;
    vidas = vidasIniciales;
    aciertos = 0;
    _tomada = null;
    _mensaje = 'Arrastra cada herramienta a la caja de la profesión que la usa.';
  }

  void _soltarNueva() {
    final i = azar.nextInt(profesionesJuego.length);
    final h = profesionesJuego[i].herramientas[azar.nextInt(profesionesJuego[i].herramientas.length)];
    herramientas.add(HerramientaBanda(h.$1, h.$2, i, const Offset(-20, yBanda)));
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    desplazamiento = (desplazamiento + velocidad * dt) % 40;
    _siguiente -= dt;
    if (_siguiente <= 0) {
      _soltarNueva();
      _siguiente = math.max(1.1, 2.6 - tiempo / 30);
    }
    for (final h in [...herramientas]) {
      if (h.arrastrando) continue;
      h.pos = h.pos.translate(velocidad * dt, 0);
      if (h.pos.dx > lienzo.width + 10) {
        herramientas.remove(h);
        _fallo(Offset(lienzo.width - 30, yBanda), '¡Se cayó el ${h.nombre.toLowerCase()}!');
        if (!jugando) return;
      }
    }
    if (tiempo >= duracion) return terminar(true);
    if (restante.ceil() != _segundo) {
      _segundo = restante.ceil();
      notifyListeners();
    }
  }

  void _fallo(Offset p, String texto) {
    vidas--;
    errores++;
    _mensaje = texto;
    efecto(p, const Color(0xFFE53935), '-1');
    if (vidas <= 0) return terminar(false);
    notifyListeners();
  }

  /// Toma la herramienta más cercana al dedo.
  void tomar(Offset p) {
    if (!jugando) return;
    HerramientaBanda? mejor;
    var d = 46.0;
    for (final h in herramientas) {
      final dd = (h.pos - p).distance;
      if (dd < d) {
        d = dd;
        mejor = h;
      }
    }
    _tomada = mejor?..arrastrando = true;
  }

  void mover(Offset p) {
    final h = _tomada;
    if (h == null) return tomar(p);
    h.pos = Offset(p.dx.clamp(0, lienzo.width), p.dy.clamp(0, lienzo.height));
  }

  void soltar() {
    final h = _tomada;
    _tomada = null;
    if (h == null) return;
    h.arrastrando = false;
    for (var i = 0; i < profesionesJuego.length; i++) {
      if (caja(i).inflate(8).contains(h.pos)) {
        herramientas.remove(h);
        // Una herramienta puede servir a más de una profesión (por ejemplo, la computadora).
        if (i == h.duena || profesionesJuego[i].herramientas.any((x) => x.$2 == h.nombre)) {
          puntos += 10;
          aciertos++;
          _mensaje = '¡Muy bien! ${h.nombre} es de ${profesionesJuego[i].nombre}.';
          efecto(h.pos, const Color(0xFF43A047), '+10');
        } else {
          _fallo(h.pos, '¡Uy! ${h.nombre} es de ${profesionesJuego[h.duena].nombre}.');
        }
        notifyListeners();
        return;
      }
    }
    // Si no cayó en una caja, regresa a la banda.
    h.pos = Offset(h.pos.dx, yBanda);
  }

  /// Lleva una herramienta directamente a una caja (para las pruebas).
  void llevar(HerramientaBanda h, int caja) {
    _tomada = h..arrastrando = true;
    h.pos = this.caja(caja).center;
    soltar();
  }

  @override
  String get mensaje => _mensaje;

  @override
  String get marcador => '${restante.ceil()} s · $puntos puntos';

  @override
  int get estrellas => aciertos >= 12 ? 3 : (aciertos >= 7 ? 2 : 1);
}

/// Elige 3 profesiones de áreas distintas, primero las de su constelación.
List<ProfesionInfo> elegirProfesionesBanda(Set<String> paraTi, [math.Random? azar]) {
  final r = azar ?? math.Random();
  final areas = [for (final a in areasProfesiones) a.$1]..shuffle(r);
  areas.sort((a, b) => (paraTi.contains(b) ? 1 : 0) - (paraTi.contains(a) ? 1 : 0));
  return [
    for (final a in areas.take(3)) (profesiones.where((p) => p.area == a).toList()..shuffle(r)).first,
  ];
}

List<Component> capasBanda(ModeloBanda m) => [
      CapaJuego((c) => _dibujarFondo(c, m)),
      CapaJuego((c) => _dibujarHerramientas(c, m), priority: 10),
    ];

void _dibujarFondo(Canvas c, ModeloBanda m) {
  // Máquina que suelta herramientas
  final maq = RRect.fromRectAndRadius(const Rect.fromLTWH(-10, 50, 70, 100), const Radius.circular(12));
  c.drawRRect(maq, Paint()..color = const Color(0xFF546E7A));
  c.drawRRect(
      maq,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = const Color(0xFF263238));
  c.drawCircle(const Offset(25, 75), 9, Paint()..color = m.jugando ? const Color(0xFF66BB6A) : const Color(0xFFE53935));
  // Banda
  final banda = Rect.fromLTWH(0, yBanda + 18, m.lienzo.width, 22);
  c.drawRRect(RRect.fromRectAndRadius(banda, const Radius.circular(11)), Paint()..color = const Color(0xFF37474F));
  final raya = Paint()
    ..color = const Color(0xFF607D8B)
    ..strokeWidth = 4;
  for (var x = -40.0 + m.desplazamiento; x < m.lienzo.width; x += 40) {
    c.drawLine(Offset(x, yBanda + 21), Offset(x + 14, yBanda + 37), raya);
  }
  for (var x = 14.0; x < m.lienzo.width; x += 70) {
    c.drawCircle(Offset(x, yBanda + 29), 7, Paint()..color = const Color(0xFF90A4AE));
  }
  // Cajas de las profesiones
  for (var i = 0; i < m.profesionesJuego.length; i++) {
    final p = m.profesionesJuego[i];
    final r = m.caja(i);
    c.drawRRect(RRect.fromRectAndRadius(r.shift(const Offset(0, 5)), const Radius.circular(14)), Paint()..color = const Color(0x55000000));
    c.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(14)),
        Paint()
          ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.lerp(p.color, Colors.white, 0.15)!, Color.lerp(p.color, Colors.black, 0.3)!]).createShader(r));
    c.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(14)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = Colors.white);
    // boca de la caja
    c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(r.left + 14, r.top + 10, r.width - 28, 16), const Radius.circular(8)), Paint()..color = const Color(0x66000000));
    emojiEn(c, p.emoji, Offset(r.center.dx, r.top + 52), 30);
    _textoCaja(c, p.nombre, Rect.fromLTRB(r.left + 6, r.top + 74, r.right - 6, r.bottom - 6));
  }
}

/// Nombre de la profesión, en varias líneas si no cabe.
void _textoCaja(Canvas c, String t, Rect r) {
  final tp = TextPainter(
    text: TextSpan(
        text: t,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            fontFamily: 'Fredoka',
            height: 1.05,
            shadows: [Shadow(color: Colors.black54, blurRadius: 3)])),
    textAlign: TextAlign.center,
    textDirection: TextDirection.ltr,
    maxLines: 3,
  )..layout(maxWidth: r.width);
  tp.paint(c, Offset(r.center.dx - tp.width / 2, r.center.dy - tp.height / 2));
}

void _dibujarHerramientas(Canvas c, ModeloBanda m) {
  for (final h in m.herramientas) {
    final r = Rect.fromCenter(center: h.pos, width: 58, height: 58);
    c.drawCircle(h.pos.translate(0, 4), 28, Paint()..color = const Color(0x44000000));
    c.drawCircle(h.pos, h.arrastrando ? 31 : 28, Paint()..color = Colors.white);
    c.drawCircle(
        h.pos,
        h.arrastrando ? 31 : 28,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = h.arrastrando ? const Color(0xFFFFC107) : const Color(0xFF90A4AE));
    emojiEn(c, h.emoji, h.pos, 30);
    textoJuego(c, h.nombre, Offset(h.pos.dx, r.bottom + 10), tam: 10.5, fondo: const Color(0xAA263238));
  }
}

/// Pantalla del juego «La banda del taller».
class JuegoBandaTallerScreen extends StatefulWidget {
  const JuegoBandaTallerScreen({super.key, this.paraTi = const {}});
  final Set<String> paraTi;
  @override
  State<JuegoBandaTallerScreen> createState() => JuegoBandaTallerScreenState();
}

class JuegoBandaTallerScreenState extends State<JuegoBandaTallerScreen> {
  late ModeloBanda modelo = ModeloBanda(elegirProfesionesBanda(widget.paraTi));
  late JuegoFlame<ModeloBanda> juego = JuegoFlame<ModeloBanda>(modelo, capasBanda);

  void _nuevo(Size lienzo) {
    modelo = ModeloBanda(elegirProfesionesBanda(widget.paraTi), lienzo: lienzo);
    juego = JuegoFlame<ModeloBanda>(modelo, capasBanda);
  }

  void jugar() {
    if (modelo.terminado) setState(() => _nuevo(modelo.lienzo));
    modelo.empezar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5D3A26),
      body: Stack(fit: StackFit.expand, children: [
        const FondoTaller(),
        SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
              final lienzo = c.maxWidth < c.maxHeight * 0.9 ? lienzoVertical : lienzoHorizontal;
              if (lienzo != modelo.lienzo && !modelo.jugando) _nuevo(lienzo);
              return ListenableBuilder(
                listenable: modelo,
                builder: (context, _) {
                  final m = modelo;
                  final ancho = c.maxWidth >= 700;
                  return Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(children: [
                      Row(children: [
                        BotonRegresar(compacto: !ancho),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text('LA BANDA DEL TALLER',
                                style: TextStyle(
                                    fontFamily: 'LilitaOne', fontSize: 26, color: Colors.white, shadows: [Shadow(color: Colors.black54, blurRadius: 6)])),
                          ),
                        ),
                        _Marcador(m: m),
                      ]),
                      const SizedBox(height: 8),
                      Expanded(
                        child: SizedBox.expand(
                          child: FittedBox(
                            child: SizedBox(
                              width: modelo.lienzo.width,
                              height: modelo.lienzo.height,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Stack(children: [
                                  const Positioned.fill(child: ColoredBox(color: Color(0x33000000))),
                                  Positioned.fill(child: GameWidget(key: ObjectKey(juego), game: juego)),
                                  Positioned.fill(
                                    child: GestureDetector(
                                      key: const ValueKey('area_banda'),
                                      behavior: HitTestBehavior.translucent,
                                      onPanStart: (d) => m.tomar(d.localPosition),
                                      onPanUpdate: (d) => m.mover(d.localPosition),
                                      onPanEnd: (_) => m.soltar(),
                                    ),
                                  ),
                                  if (!m.jugando) Center(child: _Aviso(m: m, onJugar: jugar)),
                                ]),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Zati(size: ancho ? 76 : 58),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                            child: Text(m.mensaje, style: const TextStyle(color: Color(0xFF3E2723), fontWeight: FontWeight.w900, fontSize: 14)),
                          ),
                        ),
                      ]),
                    ]),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _Marcador extends StatelessWidget {
  const _Marcador({required this.m});
  final ModeloBanda m;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white54, width: 2)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          for (var i = 0; i < ModeloBanda.vidasIniciales; i++)
            Icon(i < m.vidas ? Icons.favorite_rounded : Icons.favorite_border_rounded, size: 18, color: const Color(0xFFFF5252)),
          const SizedBox(width: 8),
          const Icon(Icons.timer_rounded, size: 18, color: Colors.white),
          Text(' ${m.restante.ceil()}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          const SizedBox(width: 8),
          const Icon(Icons.star_rounded, size: 18, color: Color(0xFFFFD54F)),
          Text(' ${m.puntos}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
        ]),
      );
}

class _Aviso extends StatelessWidget {
  const _Aviso({required this.m, required this.onJugar});
  final ModeloBanda m;
  final VoidCallback onJugar;
  @override
  Widget build(BuildContext context) => Container(
        width: math.min(400, m.lienzo.width - 30),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFFFA000), width: 4),
          boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 12)],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(
            m.terminado ? (m.gano ? '¡Turno terminado!' : '¡Se acabaron los corazones!') : '¿De quién es la herramienta?',
            textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 22, color: Color(0xFF5D4037)),
          ),
          const SizedBox(height: 6),
          if (m.terminado)
            Text('Acomodaste ${m.aciertos} herramientas en su caja.',
                textAlign: TextAlign.center, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF3E2723)))
          else
            const IndicacionControl(
                accion: AccionControl.arrastrar, flechas: false, extra: 'y lleva cada herramienta a la caja de su profesión antes de que se caiga.'),
          const SizedBox(height: 10),
          Tooltip(
            message: m.terminado ? 'Jugar otra vez' : '¡Jugar!',
            child: BotonJuego(
                texto: m.terminado ? 'Otra vez' : '¡Jugar!',
                icono: m.terminado ? Icons.replay_rounded : Icons.play_arrow_rounded,
                color: const Color(0xFF2DB84C),
                onTap: onJugar),
          ),
        ]),
      );
}
