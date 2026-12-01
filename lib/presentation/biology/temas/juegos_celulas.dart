import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'simulaciones.dart' show ejemplosCelulas, pintorMuestraCelulas;

const _cAnimal = Color(0xFFE0608B);
const _cVegetal = Color(0xFF43A047);

Widget _encabezado(String seccion, String titulo, Color color) => Positioned(
      left: 64,
      top: 10,
      right: 8,
      child: Row(children: [
        EtiquetaSeccion(seccion),
        const SizedBox(width: 10),
        Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo(titulo, tam: 22, color: oscurecer(color, 0.05)))),
      ]),
    );

/// Vista circular de una muestra (como en el microscopio).
class _VistaMuestra extends StatelessWidget {
  const _VistaMuestra(this.dibujo, {this.tam = 110, this.borde = const Color(0xFF37474F)});
  final int dibujo;
  final double tam;
  final Color borde;
  @override
  Widget build(BuildContext context) => Container(
        width: tam,
        height: tam,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: borde, width: 5)),
        child: ClipOval(child: Reloj(builder: (_, t) => CustomPaint(painter: pintorMuestraCelulas(dibujo, t, zoom: 1.6), size: Size.infinite))),
      );
}

// ===========================================================================
// Ejemplos de células animales y vegetales + juego “¿Animal o vegetal?”
// ===========================================================================

class EjemplosCelulasJuego extends StatefulWidget {
  const EjemplosCelulasJuego({super.key, required this.actividad, this.color = _cVegetal});
  final String actividad;
  final Color color;
  @override
  State<EjemplosCelulasJuego> createState() => _EjemplosCelulasJuegoState();
}

class _EjemplosCelulasJuegoState extends State<EjemplosCelulasJuego> {
  final _ejemplos = ejemplosCelulas;
  final _vistos = <int>{};
  int? _abierto;
  bool _jugando = false;
  late List<int> _ronda;
  int _i = 0, _aciertos = 0, _errores = 0;
  int? _elegido;

  void _empezar() {
    HapticFeedback.lightImpact();
    setState(() {
      _jugando = true;
      _ronda = List.generate(_ejemplos.length, (i) => i)..shuffle(math.Random());
      _i = 0;
      _aciertos = 0;
      _errores = 0;
      _elegido = null;
    });
  }

  void _responder(int grupo) {
    final ok = _ejemplos[_ronda[_i]].grupo == grupo;
    HapticFeedback.selectionClick();
    setState(() {
      _elegido = grupo;
      ok ? _aciertos++ : _errores++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final fin = _jugando && _i >= _ronda.length;
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        _encabezado(_jugando ? 'Juego' : 'Ejemplos', _jugando ? '¿Animal o vegetal?' : 'Células de animales y de plantas', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: !_jugando
                ? 'Así se ven algunas células en el microscopio. Toca cada ejemplo para conocerlo. Las vegetales tienen pared celular y forma de cajita.'
                : fin
                    ? '¡Muy bien! Acertaste $_aciertos de ${_ronda.length}. Recuerda: las vegetales parecen ladrillos y algunas son verdes.'
                    : 'Mira la muestra. ¿Es de un animal o de una planta?',
            tamZati: 150,
            anchoGlobo: 228,
            altoGlobo: 180,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        if (!_jugando) ..._galeria(),
        if (_jugando && !fin) ..._juego(),
        if (fin)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: _errores == 0 ? 3 : (_errores <= 2 ? 2 : 1),
                titulo: '¡Reconoces las células!',
                mensaje: 'Las células vegetales tienen pared celular (forma de cajita) y algunas tienen cloroplastos verdes. Las animales son más redondeadas.',
              ),
            ),
          ),
        if (fin)
          Positioned(
            left: 300,
            top: 140,
            width: 480,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.color, width: 4)),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.emoji_events_rounded, size: 64, color: Color(0xFFFFC107)),
                Text('$_aciertos de ${_ronda.length} aciertos', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                TextButton.icon(onPressed: _empezar, icon: const Icon(Icons.replay_rounded), label: const Text('Jugar otra vez')),
              ]),
            ),
          ),
      ],
    );
  }

  List<Widget> _galeria() {
    final abierto = _abierto == null ? null : _ejemplos[_abierto!];
    return [
      Positioned(
        left: 244,
        top: 60,
        width: 610,
        child: Wrap(spacing: 10, runSpacing: 10, children: [
          for (var i = 0; i < _ejemplos.length; i++)
            Parpadeo(
              activo: !_vistos.contains(i),
              periodo: const Duration(milliseconds: 1300),
              child: Rebote(
                onTap: () => setState(() {
                  _abierto = i;
                  _vistos.add(i);
                }),
                child: Container(
                  width: 192,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: _ejemplos[i].grupo == 1 ? _cAnimal : _cVegetal, width: _abierto == i ? 4 : 2.5),
                  ),
                  child: Row(children: [
                    _VistaMuestra(_ejemplos[i].dibujo, tam: 62, borde: _ejemplos[i].grupo == 1 ? _cAnimal : _cVegetal),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(_ejemplos[i].nombre, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(color: _ejemplos[i].grupo == 1 ? _cAnimal : _cVegetal, borderRadius: BorderRadius.circular(8)),
                          child: Text(_ejemplos[i].grupo == 1 ? 'Animal' : 'Vegetal',
                              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
                        ),
                      ]),
                    ),
                    if (_vistos.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 20),
                  ]),
                ),
              ),
            ),
        ]),
      ),
      if (abierto != null)
        Positioned(
          left: 244,
          top: 238,
          width: 610,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: abierto.grupo == 1 ? _cAnimal : _cVegetal, width: 3)),
            child: Row(children: [
              _VistaMuestra(abierto.dibujo, tam: 130, borde: abierto.grupo == 1 ? _cAnimal : _cVegetal),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${abierto.nombre} · célula ${abierto.grupo == 1 ? 'animal' : 'vegetal'}',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: abierto.grupo == 1 ? _cAnimal : _cVegetal)),
                  const SizedBox(height: 4),
                  Text(abierto.descripcion, style: const TextStyle(fontSize: 14.5, height: 1.3)),
                ]),
              ),
            ]),
          ),
        )
      else
        const Positioned(
            left: 300, top: 260, width: 500, child: Center(child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada ejemplo para conocerlo.'))),
      if (_vistos.length >= _ejemplos.length)
        Positioned(left: 680, top: 424, child: BotonSiguiente(texto: '¡A jugar!', onTap: _empezar))
      else
        Positioned(
          left: 600,
          top: 436,
          child: Text('Ejemplos vistos: ${_vistos.length}/${_ejemplos.length}',
              style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
        ),
    ];
  }

  List<Widget> _juego() {
    final e = _ejemplos[_ronda[_i]];
    final acerto = _elegido == e.grupo;
    Widget boton(int g, String texto, IconData icono, Color color) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Parpadeo(
              activo: _elegido == null,
              periodo: const Duration(milliseconds: 1400),
              child: Rebote(
                onTap: _elegido != null ? null : () => _responder(g),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: _elegido == g ? (acerto ? ColoresJuego.correcto : ColoresJuego.incorrecto) : color,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: oscurecer(color, 0.3), offset: const Offset(0, 4))],
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(icono, color: Colors.white, size: 30),
                    const SizedBox(width: 8),
                    Text(texto, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                  ]),
                ),
              ),
            ),
          ),
        );
    return [
      Positioned(
        left: 244,
        top: 60,
        width: 610,
        child: Column(children: [
          Text('Muestra ${_i + 1} de ${_ronda.length} · ⭐ $_aciertos',
              style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 16, shadows: [Shadow(blurRadius: 4)])),
          const SizedBox(height: 6),
          _VistaMuestra(e.dibujo, tam: 200),
          const SizedBox(height: 10),
          Row(children: [
            boton(1, 'Animal', Icons.pets_rounded, _cAnimal),
            boton(2, 'Vegetal', Icons.eco_rounded, _cVegetal),
          ]),
          const SizedBox(height: 8),
          if (_elegido != null)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                Expanded(
                  child: Text('${acerto ? '✅ ¡Sí!' : '❌ No.'} Es ${e.nombre.toLowerCase()}: célula ${e.grupo == 1 ? 'animal' : 'vegetal'}.',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                ),
                BotonJuego(
                  texto: 'Siguiente',
                  icono: Icons.arrow_forward_rounded,
                  color: const Color(0xFF2DB84C),
                  onTap: () => setState(() {
                    _i++;
                    _elegido = null;
                  }),
                ),
              ]),
            ),
        ]),
      ),
    ];
  }
}

// ===========================================================================
// Reto: rompecabezas de cada célula
// ===========================================================================

/// Una pieza del rompecabezas: su nombre (la pista) y dónde va (0–1 del área).
class _Pieza {
  const _Pieza(this.id, this.nombre, this.lugar, this.color);
  final String id, nombre;
  final Offset lugar;
  final Color color;
}

const _piezasAnimal = [
  _Pieza('membrana', 'Membrana', Offset(0.5, 0.1), Color(0xFFE0608B)),
  _Pieza('citoplasma', 'Citoplasma', Offset(0.3, 0.68), Color(0xFFFFB74D)),
  _Pieza('nucleo', 'Núcleo', Offset(0.52, 0.45), Color(0xFF7E57C2)),
  _Pieza('mitocondria', 'Mitocondria', Offset(0.75, 0.62), Color(0xFFFF7043)),
  _Pieza('vacuola', 'Vacuola', Offset(0.28, 0.35), Color(0xFF4FC3F7)),
];

const _piezasVegetal = [
  _Pieza('pared', 'Pared celular', Offset(0.5, 0.06), Color(0xFF689F38)),
  _Pieza('membrana', 'Membrana', Offset(0.12, 0.5), Color(0xFFAED581)),
  _Pieza('vacuola', 'Vacuola grande', Offset(0.5, 0.52), Color(0xFF29B6F6)),
  _Pieza('nucleo', 'Núcleo', Offset(0.78, 0.25), Color(0xFF7E57C2)),
  _Pieza('cloroplasto', 'Cloroplastos', Offset(0.8, 0.8), Color(0xFF2E7D32)),
];

class RompecabezasCelulas extends StatefulWidget {
  const RompecabezasCelulas({super.key, required this.actividad, this.color = _cVegetal});
  final String actividad;
  final Color color;
  @override
  State<RompecabezasCelulas> createState() => _RompecabezasCelulasState();
}

class _RompecabezasCelulasState extends State<RompecabezasCelulas> {
  int _celula = 0; // 0 animal · 1 vegetal
  final _puestas = <String>{};
  int _errores = 0;
  String? _aviso;
  late List<_Pieza> _bandeja = _mezclar(_piezasAnimal);

  static const _area = Rect.fromLTWH(250, 62, 360, 360);

  List<_Pieza> get _piezas => _celula == 0 ? _piezasAnimal : _piezasVegetal;
  bool get _completa => _puestas.length == _piezas.length;

  static List<_Pieza> _mezclar(List<_Pieza> p) => List.of(p)..shuffle(math.Random());

  void _soltar(_Pieza destino, _Pieza pieza) {
    if (pieza.id == destino.id) {
      HapticFeedback.lightImpact();
      setState(() {
        _puestas.add(pieza.id);
        _aviso = '¡Bien! ${pieza.nombre} va ahí.';
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() {
        _errores++;
        _aviso = '${pieza.nombre} no va ahí. Lee el nombre de cada pieza: ¡es tu pista!';
      });
    }
  }

  void _siguienteCelula() => setState(() {
        _celula = 1;
        _puestas.clear();
        _aviso = null;
        _bandeja = _mezclar(_piezasVegetal);
      });

  @override
  Widget build(BuildContext context) {
    final vegetal = _celula == 1;
    final color = vegetal ? _cVegetal : _cAnimal;
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        _encabezado('Reto', 'Rompecabezas: arma la célula ${vegetal ? 'vegetal' : 'animal'} (${_celula + 1}/2)', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: _completa
                ? '¡Armaste la célula ${vegetal ? 'vegetal' : 'animal'}! ${vegetal ? 'Tiene pared celular, cloroplastos y una vacuola grande.' : 'Es redondeada porque no tiene pared celular.'}'
                : (_aviso ?? 'Arrastra cada pieza a su lugar en la célula. Cada pieza tiene su nombre: úsalo como pista.'),
            tamZati: 150,
            anchoGlobo: 228,
            altoGlobo: 170,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        // La célula que se va armando
        Positioned.fromRect(
          rect: _area,
          child: Container(
            decoration: BoxDecoration(color: const Color(0xFFFFFDF5), borderRadius: BorderRadius.circular(24), border: Border.all(color: color, width: 4)),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorRompecabezas(vegetal, _puestas, t), size: Size.infinite)),
          ),
        ),
        // Huecos de las piezas
        for (final p in _piezas)
          if (!_puestas.contains(p.id))
            Positioned(
              left: _area.left + p.lugar.dx * _area.width - 22,
              top: _area.top + p.lugar.dy * _area.height - 22,
              child: DragTarget<_Pieza>(
                onAcceptWithDetails: (d) => _soltar(p, d.data),
                builder: (_, cand, __) => Parpadeo(
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cand.isNotEmpty ? const Color(0x66FFEB3B) : const Color(0x22000000),
                      border: Border.all(color: Colors.black45, width: 2),
                    ),
                    child: const Icon(Icons.question_mark_rounded, color: Colors.black54),
                  ),
                ),
              ),
            ),
        // Bandeja de piezas (cada una con su nombre)
        Positioned(
          left: 624,
          top: 62,
          width: 230,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const IndicacionControl(accion: AccionControl.arrastrar, tam: 12),
              const SizedBox(height: 6),
              for (final p in _bandeja)
                if (!_puestas.contains(p.id))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Draggable<_Pieza>(
                      data: p,
                      feedback: Material(color: Colors.transparent, child: _FichaPieza(p, flotando: true)),
                      childWhenDragging: Opacity(opacity: 0.3, child: _FichaPieza(p)),
                      child: _FichaPieza(p),
                    ),
                  ),
            ]),
          ),
        ),
        if (_completa && !vegetal) Positioned(left: 650, top: 424, child: BotonSiguiente(texto: 'Ahora la vegetal', onTap: _siguienteCelula)),
        if (_completa && vegetal)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: _errores == 0 ? 3 : (_errores <= 3 ? 2 : 1),
                titulo: '¡Armaste las dos células!',
                mensaje: 'Las dos tienen membrana, núcleo y citoplasma. La vegetal además tiene pared celular, cloroplastos y una vacuola grande.',
              ),
            ),
          ),
      ],
    );
  }
}

class _FichaPieza extends StatelessWidget {
  const _FichaPieza(this.p, {this.flotando = false});
  final _Pieza p;
  final bool flotando;
  @override
  Widget build(BuildContext context) => Container(
        width: 210,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.color, width: 3),
          boxShadow: flotando ? const [BoxShadow(color: Color(0x66000000), blurRadius: 10)] : null,
        ),
        child: Row(children: [
          Container(width: 22, height: 22, decoration: BoxDecoration(color: p.color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(p.nombre, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: oscurecer(p.color, 0.2))),
        ]),
      );
}

class _PintorRompecabezas extends CustomPainter {
  _PintorRompecabezas(this.vegetal, this.puestas, this.t);
  final bool vegetal;
  final Set<String> puestas;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    final r = Rect.fromLTWH(s.width * 0.08, s.height * 0.08, s.width * 0.84, s.height * 0.84);
    final punteada = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    bool hay(String id) => puestas.contains(id);
    if (vegetal) {
      final pared = RRect.fromRectAndRadius(r, const Radius.circular(18));
      final membrana = RRect.fromRectAndRadius(r.deflate(10), const Radius.circular(14));
      c.drawRRect(membrana, Paint()..color = const Color(0xFFF1F8E9));
      c.drawRRect(
          pared,
          hay('pared')
              ? (Paint()
                ..color = const Color(0xFF689F38)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 9)
              : punteada);
      if (hay('membrana')) {
        c.drawRRect(
            membrana,
            Paint()
              ..color = const Color(0xFFAED581)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
      }
      if (hay('vacuola')) {
        c.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromCenter(center: r.center + Offset(0, r.height * 0.02), width: r.width * 0.55, height: r.height * 0.5), const Radius.circular(40)),
            Paint()..color = const Color(0xFF81D4FA).withValues(alpha: 0.85));
      }
      if (hay('nucleo')) c.drawCircle(Offset(r.left + r.width * 0.8, r.top + r.height * 0.22), 22, Paint()..color = const Color(0xFF7E57C2));
      if (hay('cloroplasto')) {
        for (var i = 0; i < 7; i++) {
          final a = i / 7 * 2 * math.pi + t * 0.2;
          final p = r.center + Offset(math.cos(a) * r.width * 0.36, math.sin(a) * r.height * 0.36);
          c.drawOval(Rect.fromCenter(center: p, width: 22, height: 13), Paint()..color = const Color(0xFF2E7D32));
        }
      }
    } else {
      final centro = r.center;
      final rad = r.width * 0.42;
      final forma = Path();
      for (var k = 0; k <= 48; k++) {
        final a = k / 48 * 2 * math.pi;
        final rr = rad * (1 + 0.05 * math.sin(a * 5 + t));
        final p = centro + Offset(math.cos(a), math.sin(a)) * rr;
        k == 0 ? forma.moveTo(p.dx, p.dy) : forma.lineTo(p.dx, p.dy);
      }
      forma.close();
      if (hay('citoplasma')) c.drawPath(forma, Paint()..color = const Color(0xFFFFE0B2));
      c.drawPath(
          forma,
          hay('membrana')
              ? (Paint()
                ..color = const Color(0xFFE0608B)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6)
              : punteada);
      if (hay('nucleo')) c.drawCircle(Offset(r.left + r.width * 0.52, r.top + r.height * 0.45), 32, Paint()..color = const Color(0xFF7E57C2));
      if (hay('mitocondria')) {
        for (final p in [Offset(r.width * 0.75, r.height * 0.62), Offset(r.width * 0.4, r.height * 0.8)]) {
          c.drawOval(Rect.fromCenter(center: r.topLeft + p, width: 34, height: 16), Paint()..color = const Color(0xFFFF7043));
        }
      }
      if (hay('vacuola')) c.drawCircle(r.topLeft + Offset(r.width * 0.28, r.height * 0.35), 14, Paint()..color = const Color(0xFF4FC3F7));
    }
  }

  @override
  bool shouldRepaint(_PintorRompecabezas old) => true;
}
