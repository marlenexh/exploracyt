import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import 'circuito.dart';
import 'comun.dart';
import 'dibujos.dart';
import 'tono/tono.dart';

/// Actividades de Electrónica sobre la vida diaria: qué hay dentro de los
/// aparatos, la energía del sol y las pilas, y la música del zumbador.

// ===========================================================================
// ¿Qué hay dentro? Abre los aparatos y descubre sus componentes
// ===========================================================================

class _Parte {
  const _Parte(this.nombre, this.info, this.pos, {this.tipo, this.dibujo});
  final String nombre;
  final String info;
  final Offset pos;
  final TipoPieza? tipo;
  final String? dibujo; // 'chip', 'antena', 'bocina'
}

class _Aparato {
  const _Aparato(this.nombre, this.emoji, this.color, this.intro, this.partes);
  final String nombre;
  final String emoji;
  final Color color;
  final String intro;
  final List<_Parte> partes;
}

const _aparatos = [
  _Aparato('Linterna', '🔦', Color(0xFF1E88E5), 'Una linterna parece sencilla... ¡pero tiene un circuito completo adentro!', [
    _Parte('Pilas', 'Dan la energía. Sin ellas la linterna no hace nada.', Offset(130, 150), tipo: TipoPieza.pila3v),
    _Parte('Interruptor', 'Abre y cierra el camino de la corriente: enciende y apaga la luz.', Offset(300, 110), tipo: TipoPieza.interruptor),
    _Parte('Resistencia', 'Cuida al LED para que no le llegue demasiada corriente.', Offset(300, 210), tipo: TipoPieza.resistencia),
    _Parte('LED', 'Produce la luz. Gasta muy poca energía y dura muchos años.', Offset(460, 160), tipo: TipoPieza.led),
  ]),
  _Aparato('Control de videojuego', '🎮', Color(0xFF8E24AA), 'Cuando juegas, este control habla con la consola. ¿Qué tiene por dentro?', [
    _Parte('Botones', 'Cada botón cierra un pequeño circuito cuando lo presionas.', Offset(120, 120), tipo: TipoPieza.boton),
    _Parte('Chip (el cerebro)', 'Lee qué botón presionas y manda la orden a la consola.', Offset(300, 120), dibujo: 'chip'),
    _Parte('Motor de vibración', 'Un motor diminuto con una pesa chueca: al girar, hace temblar el control.', Offset(470, 130), tipo: TipoPieza.motor),
    _Parte('Pila recargable', 'Guarda energía; se vuelve a llenar cuando conectas el cable.', Offset(300, 230), tipo: TipoPieza.pila9v),
  ]),
  _Aparato('Carrito a control remoto', '🏎️', Color(0xFFE53935), 'El carrito recibe órdenes sin cables. ¡Ábrelo para ver cómo!', [
    _Parte('Antena y receptor', 'Reciben las ondas de radio que manda el control remoto.', Offset(120, 110), dibujo: 'antena'),
    _Parte('Chip', 'Entiende la orden (adelante, atrás, girar) y decide qué motor mover.', Offset(300, 110), dibujo: 'chip'),
    _Parte('Motores', 'Hacen girar las ruedas. Si cambias el sentido de la corriente, giran al revés.', Offset(470, 130), tipo: TipoPieza.motor),
    _Parte('Luces LED', 'Los faros del carrito.', Offset(140, 230), tipo: TipoPieza.led),
    _Parte('Pilas', 'Dan la energía a los motores y al chip.', Offset(330, 235), tipo: TipoPieza.pila3v),
  ]),
  _Aparato('Juguete musical', '🎹', Color(0xFF00897B), 'Este teclado de juguete toca notas. ¿Qué hace el sonido?', [
    _Parte('Teclas (botones)', 'Cada tecla es un botón que le avisa al chip qué nota tocar.', Offset(120, 130), tipo: TipoPieza.boton),
    _Parte('Chip musical', 'Guarda las notas y canciones, y manda la señal a la bocina.', Offset(300, 130), dibujo: 'chip'),
    _Parte('Zumbador', 'Vibra muy rápido y produce sonido. Más vibraciones = sonido más agudo.', Offset(470, 130), tipo: TipoPieza.zumbador),
    _Parte('Pilas', 'Dan la energía para que suene.', Offset(300, 235), tipo: TipoPieza.pila3v),
  ]),
];

class SimAbreAparato extends StatefulWidget {
  const SimAbreAparato({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<SimAbreAparato> createState() => SimAbreAparatoState();
}

class SimAbreAparatoState extends State<SimAbreAparato> with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();
  int _sel = 0;
  final _abiertos = <int>{};
  final _vistas = <int, Set<int>>{};
  String _mensaje = 'Elige un aparato y toca “Abrir” para ver qué hay dentro. Luego toca cada componente para conocerlo.';

  bool _completo(int i) => (_vistas[i]?.length ?? 0) == _aparatos[i].partes.length;
  bool get listo => List.generate(_aparatos.length, _completo).every((e) => e);

  /// Para pruebas: abre y revisa todo.
  void revisarTodo() => setState(() {
        for (var i = 0; i < _aparatos.length; i++) {
          _abiertos.add(i);
          _vistas[i] = {for (var j = 0; j < _aparatos[i].partes.length; j++) j};
        }
      });

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  void _abrir() {
    HapticFeedback.mediumImpact();
    setState(() {
      _abiertos.add(_sel);
      _mensaje = '${_aparatos[_sel].intro} Toca cada componente.';
    });
  }

  void _tocar(int j) {
    HapticFeedback.selectionClick();
    final p = _aparatos[_sel].partes[j];
    setState(() {
      (_vistas[_sel] ??= {}).add(j);
      _mensaje = '${p.nombre}: ${p.info}';
      if (_completo(_sel)) {
        _mensaje += listo ? ' ¡Abriste todos los aparatos!' : ' ¡Ya conoces este aparato! Elige otro.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ap = _aparatos[_sel];
    final abierto = _abiertos.contains(_sel);
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Laboratorio', '¿Qué hay dentro?', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 190, child: GloboZatiEle(_mensaje)),
        Positioned(
          left: 8,
          top: 258,
          width: 230,
          height: 214,
          child: PanelEle(
            titulo: 'Aparatos',
            icono: Icons.handyman_rounded,
            color: widget.color,
            child: Column(children: [
              for (var i = 0; i < _aparatos.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: i == _sel ? _aparatos[i].color.withValues(alpha: 0.18) : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => setState(() {
                        _sel = i;
                        _mensaje = _abiertos.contains(i) ? _aparatos[i].intro : '${_aparatos[i].nombre}: toca “Abrir” para ver su interior.';
                      }),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        child: Row(children: [
                          Text(_aparatos[i].emoji, style: const TextStyle(fontSize: 22)),
                          const SizedBox(width: 6),
                          Expanded(child: Text(_aparatos[i].nombre, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, height: 1.05))),
                          Icon(_completo(i) ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                              size: 18, color: _completo(i) ? const Color(0xFF2E7D32) : Colors.black26),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        Positioned(
          left: 244,
          top: 60,
          width: 608,
          height: 350,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(18), border: Border.all(color: ap.color, width: 3)),
            clipBehavior: Clip.antiAlias,
            child: Stack(children: [
              Positioned(
                left: 0,
                right: 0,
                top: 8,
                child: Text(
                  abierto ? '${ap.nombre} por dentro  (${_vistas[_sel]?.length ?? 0} de ${ap.partes.length})' : ap.nombre,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: oscurecer(ap.color, 0.25)),
                ),
              ),
              Positioned(
                left: 0,
                top: 38,
                width: 604,
                height: 300,
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (_, __) => CustomPaint(painter: _PintorInterior(ap, _vistas[_sel] ?? const {}, _anim.value, abierto)),
                ),
              ),
              if (abierto)
                for (var j = 0; j < ap.partes.length; j++)
                  Positioned(
                    left: ap.partes[j].pos.dx - 55,
                    top: 38 + ap.partes[j].pos.dy - 50,
                    width: 110,
                    height: 100,
                    child: Tooltip(
                      message: ap.partes[j].nombre,
                      child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => _tocar(j)),
                    ),
                  ),
              // La tapa que se quita al abrir.
              AnimatedPositioned(
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInBack,
                left: 20,
                top: abierto ? 400 : 44,
                width: 564,
                height: 290,
                child: IgnorePointer(
                  ignoring: abierto,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [ap.color, oscurecer(ap.color, 0.25)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 10, offset: Offset(0, 6))],
                    ),
                    child: Stack(children: [
                      for (final o in const [Offset(18, 18), Offset(526, 18), Offset(18, 252), Offset(526, 252)])
                        Positioned(left: o.dx, top: o.dy, child: const Icon(Icons.add_circle_outline_rounded, size: 20, color: Colors.white70)),
                      Center(child: Text(ap.emoji, style: const TextStyle(fontSize: 110))),
                    ]),
                  ),
                ),
              ),
            ]),
          ),
        ),
        if (!abierto)
          Positioned(
            left: 470,
            top: 418,
            child: Tooltip(
              message: 'Abrir el aparato',
              child: BotonJuego(texto: 'Abrir', icono: Icons.build_rounded, color: const Color(0xFFF5B400), onTap: _abrir),
            ),
          ),
        if (listo)
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: 3,
                  titulo: '¡Explorador de aparatos!',
                  mensaje: 'Descubriste que dentro de los aparatos hay pilas, botones, chips, motores, LED y zumbadores trabajando juntos.'),
            ),
          ),
        const BotonVolverEscena(),
      ],
    );
  }
}

class _PintorInterior extends CustomPainter {
  _PintorInterior(this.ap, this.vistas, this.t, this.abierto);
  final _Aparato ap;
  final Set<int> vistas;
  final double t;
  final bool abierto;

  @override
  void paint(Canvas c, Size s) {
    // Placa verde con caminos de cobre.
    final placa = RRect.fromRectAndRadius(Rect.fromLTWH(20, 6, s.width - 40, s.height - 12), const Radius.circular(26));
    c.drawRRect(placa, Paint()..color = const Color(0xFF2E7D32));
    c.drawRRect(
        placa.deflate(6),
        Paint()
          ..color = const Color(0xFF1B5E20)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    final cobre = Paint()
      ..color = const Color(0xFFD4A04A)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final ps = ap.partes;
    for (var i = 0; i < ps.length; i++) {
      final a = ps[i].pos, b = ps[(i + 1) % ps.length].pos;
      final p = Path()
        ..moveTo(a.dx, a.dy)
        ..lineTo(b.dx, a.dy)
        ..lineTo(b.dx, b.dy);
      c.drawPath(p, cobre);
      // Corriente que viaja por los caminos.
      final f = (t + i / ps.length) % 1;
      final m = f < 0.5 ? Offset.lerp(a, Offset(b.dx, a.dy), f * 2)! : Offset.lerp(Offset(b.dx, a.dy), b, (f - 0.5) * 2)!;
      if (abierto) c.drawCircle(m, 4, Paint()..color = const Color(0xFFFFEE58));
    }
    for (var i = 0; i < ps.length; i++) {
      final p = ps[i];
      final visto = vistas.contains(i);
      c.drawCircle(p.pos, 50, Paint()..color = visto ? const Color(0x66FFFFFF) : Colors.white.withValues(alpha: 0.12 + 0.12 * math.sin(t * 2 * math.pi)));
      if (p.tipo != null) {
        dibujarPiezaEn(c, p.tipo!, p.pos, 1.5,
            brillo: p.tipo == TipoPieza.led ? 1 : 0,
            color: ap.nombre == 'Linterna' ? ColorLed.amarillo : ColorLed.rojo,
            giro: t * 2 * math.pi * 3,
            suena: visto,
            t: t,
            cerrado: true);
      } else if (p.dibujo == 'chip') {
        _chip(c, p.pos);
      } else if (p.dibujo == 'antena') {
        _chip(c, p.pos + const Offset(0, 10), ancho: 50);
        c.drawLine(
            p.pos + const Offset(18, -8),
            p.pos + const Offset(30, -48),
            Paint()
              ..color = const Color(0xFF263238)
              ..strokeWidth = 4);
        for (var k = 1; k <= 3; k++) {
          final r = ((t * 3 + k / 3) % 1) * 22 + 4;
          c.drawArc(
              Rect.fromCircle(center: p.pos + const Offset(30, -48), radius: r),
              -2.4,
              1.6,
              false,
              Paint()
                ..color = const Color(0xFF29B6F6).withValues(alpha: 1 - r / 26)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2.5);
        }
      }
      if (visto) {
        final tp = TextPainter(
          text: TextSpan(text: p.nombre, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout(maxWidth: 130);
        final r = RRect.fromRectAndRadius(
            Rect.fromCenter(center: p.pos + const Offset(0, 54), width: tp.width + 14, height: tp.height + 6), const Radius.circular(8));
        c.drawRRect(r, Paint()..color = const Color(0xDD263238));
        tp.paint(c, r.outerRect.topLeft + const Offset(7, 3));
      } else if (abierto) {
        dibujarEmoji(c, '❓', p.pos + const Offset(36, -36), 22);
      }
    }
  }

  void _chip(Canvas c, Offset o, {double ancho = 64}) {
    final r = Rect.fromCenter(center: o, width: ancho, height: ancho * 0.7);
    final pata = Paint()
      ..color = const Color(0xFFB0BEC5)
      ..strokeWidth = 3;
    for (var k = 0; k < 5; k++) {
      final x = r.left + 8 + k * (r.width - 16) / 4;
      c.drawLine(Offset(x, r.top - 7), Offset(x, r.top), pata);
      c.drawLine(Offset(x, r.bottom), Offset(x, r.bottom + 7), pata);
    }
    c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(4)), Paint()..color = const Color(0xFF212121));
    c.drawCircle(r.topLeft + const Offset(8, 8), 3, Paint()..color = const Color(0xFF616161));
  }

  @override
  bool shouldRepaint(covariant _PintorInterior o) => true;
}

// ===========================================================================
// Energía del sol: el panel solar carga la pila y la lámpara la usa de noche
// ===========================================================================

class SimSolar extends StatefulWidget {
  const SimSolar({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<SimSolar> createState() => SimSolarState();
}

class SimSolarState extends State<SimSolar> with SingleTickerProviderStateMixin {
  late final AnimationController _reloj = AnimationController(vsync: this, duration: const Duration(seconds: 1))
    ..addListener(_tic)
    ..repeat();
  Duration _antes = Duration.zero;
  double _hora = 0.2; // 0 = amanecer, 0.5 = mediodía, 1 = noche
  bool _nube = false;
  double carga = 0.1; // 0..1
  int reto = 0; // 0 cargar, 1 nube, 2 noche, 3 listo
  bool _vioNube = false;
  String _mensaje = 'Mueve el sol para que sea de día. El panel solar convierte la luz en electricidad y la guarda en la pila. ¡Llena la pila!';

  /// Para pruebas.
  void ponerHora(double h) => setState(() => _hora = h);
  void ponerNube(bool n) => setState(() => _nube = n);

  bool get _dia => _hora < 0.82;
  double get _luzSol => !_dia ? 0 : math.sin(_hora / 0.82 * math.pi).clamp(0.0, 1.0) * (_nube ? 0.2 : 1);
  bool get lamparaEncendida => !_dia && carga > 0.01;

  void _tic() {
    final ahora = _reloj.lastElapsedDuration ?? Duration.zero;
    var dt = (ahora - _antes).inMicroseconds / 1e6;
    _antes = ahora;
    if (dt < 0 || dt > 0.25) dt = 0.016;
    final antes = carga;
    if (_dia) {
      carga = (carga + _luzSol * dt * 0.12).clamp(0.0, 1.0);
    } else if (carga > 0) {
      carga = (carga - dt * 0.03).clamp(0.0, 1.0);
    }
    if (reto == 0 && carga >= 0.999) {
      reto = 1;
      _mensaje = '¡Pila llena! 🔋 Ahora pon una nube sobre el sol. ¿Qué le pasa a la carga?';
    }
    if (reto == 1 && _nube && _dia && !_vioNube) {
      _vioNube = true;
      _mensaje = 'Con la nube llega menos luz y el panel produce mucho menos electricidad. Quita la nube y mueve el sol hasta la noche.';
    }
    if (reto == 1 && _vioNube && !_nube) reto = 2;
    if (reto == 2 && lamparaEncendida && carga > 0.3) {
      reto = 3;
      _mensaje = '¡De noche la lámpara se enciende con la energía que el sol guardó en la pila! Así funcionan las lámparas solares de las calles y las casas.';
    }
    if ((carga - antes).abs() > 0 || reto == 3) setState(() {});
  }

  @override
  void dispose() {
    _reloj.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Simulación', 'La energía del sol', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 200, child: GloboZatiEle(_mensaje)),
        Positioned(
          left: 8,
          top: 268,
          width: 230,
          height: 204,
          child: PanelEle(
            titulo: 'Retos',
            icono: Icons.flag_rounded,
            color: widget.color,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              for (final (i, t) in const ['Llena la pila con el sol', 'Observa qué hace una nube', 'Enciende la lámpara de noche'].indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(children: [
                    Icon(reto > i ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                        size: 20, color: reto > i ? const Color(0xFF2E7D32) : Colors.black38),
                    const SizedBox(width: 6),
                    Expanded(child: Text(t, style: TextStyle(fontSize: 13.5, fontWeight: reto == i ? FontWeight.w700 : FontWeight.w500))),
                  ]),
                ),
              const Spacer(),
              Text('Pila: ${(carga * 100).round()} %', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: carga,
                  minHeight: 14,
                  color: carga > 0.5 ? const Color(0xFF43A047) : (carga > 0.2 ? const Color(0xFFFFA000) : const Color(0xFFE53935)),
                  backgroundColor: Colors.black12,
                ),
              ),
            ]),
          ),
        ),
        Positioned(
          left: 244,
          top: 60,
          width: 608,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: CustomPaint(painter: _PintorSolar(_hora, _nube, _luzSol, carga, lamparaEncendida, _reloj.value)),
          ),
        ),
        Positioned(
          left: 244,
          top: 366,
          width: 420,
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Text('🌅', style: TextStyle(fontSize: 22)),
              Expanded(
                child: Tooltip(
                  message: 'Hora del día',
                  child: Slider(value: _hora, onChanged: (v) => setState(() => _hora = v), activeColor: const Color(0xFFFFA000)),
                ),
              ),
              const Text('🌙', style: TextStyle(fontSize: 22)),
            ]),
          ),
        ),
        Positioned(
          left: 676,
          top: 366,
          child: Tooltip(
            message: _nube ? 'Quitar la nube' : 'Poner una nube',
            child: BotonJuego(
              texto: _nube ? 'Quitar nube' : 'Poner nube',
              icono: Icons.cloud_rounded,
              color: const Color(0xFF78909C),
              onTap: () => setState(() => _nube = !_nube),
            ),
          ),
        ),
        if (reto == 3)
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: 3,
                  titulo: '¡Energía del sol!',
                  mensaje: 'El panel solar convierte la luz en electricidad; la pila la guarda para usarla cuando no hay sol.'),
            ),
          ),
        const BotonVolverEscena(),
      ],
    );
  }
}

class _PintorSolar extends CustomPainter {
  _PintorSolar(this.hora, this.nube, this.luz, this.carga, this.lampara, this.t);
  final double hora, luz, carga, t;
  final bool nube, lampara;

  @override
  void paint(Canvas c, Size s) {
    final noche = ((hora - 0.7) / 0.2).clamp(0.0, 1.0);
    final cielo = Color.lerp(const Color(0xFF81D4FA), const Color(0xFF0D1B3E), noche)!;
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = LinearGradient(colors: [cielo, Color.lerp(cielo, Colors.white, 0.4)!], begin: Alignment.topCenter, end: Alignment.bottomCenter)
              .createShader(Offset.zero & s));
    if (noche > 0.3) {
      final r = math.Random(3);
      for (var i = 0; i < 30; i++) {
        c.drawCircle(Offset(r.nextDouble() * s.width, r.nextDouble() * s.height * 0.5), 1.4, Paint()..color = Colors.white.withValues(alpha: noche * 0.8));
      }
    }
    // Sol o luna recorriendo el cielo.
    final a = math.pi * (1 - (hora / 0.82).clamp(0.0, 1.0));
    final sol = Offset(s.width / 2 + math.cos(a) * s.width * 0.42, s.height * 0.75 - math.sin(a) * s.height * 0.6);
    if (hora < 0.82) {
      c.drawCircle(sol, 40, Paint()..color = const Color(0x55FFEB3B));
      c.drawCircle(sol, 28, Paint()..color = const Color(0xFFFFD600));
    } else {
      c.drawCircle(Offset(s.width * 0.8, 60), 24, Paint()..color = const Color(0xFFFFF9C4));
      c.drawCircle(Offset(s.width * 0.8 + 10, 52), 22, Paint()..color = cielo);
    }
    if (nube) {
      final n = Paint()..color = Colors.white.withValues(alpha: 0.95);
      for (final o in const [Offset(-30, 6), Offset(0, -8), Offset(30, 6), Offset(0, 12)]) {
        c.drawCircle(sol + o, 26, n);
      }
    }
    // Suelo.
    c.drawRect(
        Rect.fromLTWH(0, s.height * 0.78, s.width, s.height * 0.22), Paint()..color = Color.lerp(const Color(0xFF7CB342), const Color(0xFF263E1A), noche)!);
    // Casa.
    final casa = Rect.fromLTWH(s.width * 0.42, s.height * 0.5, 150, 90);
    c.drawRect(casa, Paint()..color = Color.lerp(const Color(0xFFFFCC80), const Color(0xFF5D4037), noche * 0.6)!);
    final techo = Path()
      ..moveTo(casa.left - 14, casa.top)
      ..lineTo(casa.center.dx, casa.top - 60)
      ..lineTo(casa.right + 14, casa.top)
      ..close();
    c.drawPath(techo, Paint()..color = const Color(0xFFB71C1C));
    // Panel solar en el techo.
    c.save();
    c.translate(casa.center.dx + 40, casa.top - 30);
    c.rotate(0.5);
    final panel = Rect.fromCenter(center: Offset.zero, width: 70, height: 26);
    c.drawRect(panel, Paint()..color = const Color(0xFF1A237E));
    for (var k = 1; k < 4; k++) {
      c.drawLine(Offset(panel.left + k * panel.width / 4, panel.top), Offset(panel.left + k * panel.width / 4, panel.bottom),
          Paint()..color = const Color(0xFF90CAF9));
    }
    if (luz > 0.05) c.drawRect(panel, Paint()..color = Colors.white.withValues(alpha: 0.25 * luz));
    c.restore();
    // Rayos de luz hacia el panel.
    if (luz > 0.05) {
      final destino = Offset(casa.center.dx + 40, casa.top - 30);
      final rayo = Paint()
        ..color = const Color(0xFFFFEB3B).withValues(alpha: 0.7 * luz)
        ..strokeWidth = 3;
      for (var k = 0; k < 3; k++) {
        final f = ((t + k / 3) % 1);
        c.drawCircle(Offset.lerp(sol, destino, f)!, 5, Paint()..color = const Color(0xFFFFEB3B).withValues(alpha: luz));
      }
      c.drawLine(sol, destino, rayo..strokeWidth = 1.5);
    }
    // Puerta y ventana.
    c.drawRect(Rect.fromLTWH(casa.left + 20, casa.top + 40, 30, 50), Paint()..color = const Color(0xFF6D4C41));
    c.drawRect(Rect.fromLTWH(casa.left + 80, casa.top + 22, 44, 34), Paint()..color = lampara ? const Color(0xFFFFF176) : const Color(0xFF90A4AE));
    // Pila junto a la casa.
    final pila = Rect.fromLTWH(casa.right + 30, casa.bottom - 56, 34, 56);
    c.drawRRect(RRect.fromRectAndRadius(pila, const Radius.circular(5)), Paint()..color = const Color(0xFF37474F));
    c.drawRect(Rect.fromLTWH(pila.left + 4, pila.bottom - 4 - (pila.height - 8) * carga, pila.width - 8, (pila.height - 8) * carga),
        Paint()..color = carga > 0.2 ? const Color(0xFF66BB6A) : const Color(0xFFE53935));
    c.drawRect(Rect.fromLTWH(pila.center.dx - 6, pila.top - 5, 12, 5), Paint()..color = const Color(0xFF37474F));
    // Cable de la casa a la pila.
    c.drawLine(
        Offset(casa.right, casa.bottom - 20),
        Offset(pila.left, pila.bottom - 20),
        Paint()
          ..color = Colors.black54
          ..strokeWidth = 2.5);
    // Lámpara de la calle.
    final poste = Offset(s.width * 0.92, s.height * 0.78);
    c.drawLine(
        poste,
        poste - const Offset(0, 120),
        Paint()
          ..color = const Color(0xFF455A64)
          ..strokeWidth = 6);
    final foco = poste - const Offset(18, 120);
    c.drawLine(
        poste - const Offset(0, 120),
        foco,
        Paint()
          ..color = const Color(0xFF455A64)
          ..strokeWidth = 5);
    if (lampara) {
      final luzL = Path()
        ..moveTo(foco.dx - 8, foco.dy)
        ..lineTo(foco.dx - 60, poste.dy)
        ..lineTo(foco.dx + 60, poste.dy)
        ..lineTo(foco.dx + 8, foco.dy)
        ..close();
      c.drawPath(luzL, Paint()..color = const Color(0x55FFF59D));
      c.drawCircle(foco, 16, Paint()..color = const Color(0x88FFF59D));
    }
    c.drawCircle(foco, 9, Paint()..color = lampara ? const Color(0xFFFFF176) : const Color(0xFF9E9E9E));
    // Panelito de la lámpara.
    c.drawRect(Rect.fromCenter(center: poste - const Offset(0, 128), width: 34, height: 10), Paint()..color = const Color(0xFF1A237E));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Música con el zumbador
// ===========================================================================

const _notas = [('Do', 262.0), ('Re', 294.0), ('Mi', 330.0), ('Fa', 349.0), ('Sol', 392.0), ('La', 440.0)];

/// Melodía de “Himno a la alegría” (Beethoven): Mi Mi Fa Sol Sol Fa Mi Re.
const melodiaObjetivo = [2, 2, 3, 4, 4, 3, 2, 1];

class SimZumbador extends StatefulWidget {
  const SimZumbador({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<SimZumbador> createState() => SimZumbadorState();
}

class SimZumbadorState extends State<SimZumbador> with SingleTickerProviderStateMixin {
  static const tiempos = 8;
  final melodia = List<int?>.filled(tiempos, null);
  late final AnimationController _play = AnimationController(vsync: this, duration: const Duration(milliseconds: 380 * tiempos))
    ..addListener(_avanzar)
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) _terminoDeTocar();
    });
  int _col = -1;
  int reto = 0; // 0 copiar melodía, 1 componer, 2 listo
  int _errores = 0;
  String _mensaje =
      'El zumbador hace sonido vibrando. Mientras más rápido vibra, más agudo suena. Toca las casillas para copiar la melodía de las notas grises y presiona “Tocar”.';

  void _avanzar() {
    final c = (_play.value * tiempos).floor().clamp(0, tiempos - 1);
    if (c != _col && _play.isAnimating) {
      _col = c;
      final n = melodia[c];
      if (n != null) sonarTono(_notas[n].$2, ms: 320);
      setState(() {});
    }
  }

  void _terminoDeTocar() {
    setState(() {
      _col = -1;
      if (reto == 0) {
        var ok = true;
        for (var i = 0; i < tiempos; i++) {
          if (melodia[i] != melodiaObjetivo[i]) ok = false;
        }
        if (ok) {
          reto = 1;
          _mensaje = '¡Tocaste el “Himno a la alegría”! 🎶 Ahora compón tu propia melodía con al menos 5 notas y tócala.';
          for (var i = 0; i < tiempos; i++) {
            melodia[i] = null;
          }
        } else {
          _errores++;
          _mensaje = 'Casi. Compara tus notas con las grises: cada columna es un tiempo y cada fila una nota.';
        }
      } else if (reto == 1) {
        if (melodia.whereType<int>().length >= 5) {
          reto = 2;
          _mensaje = '¡Qué buena melodía! Así funcionan los timbres, las alarmas y los juguetes musicales: un chip le dice al zumbador qué nota tocar.';
        } else {
          _mensaje = 'Pon al menos 5 notas para tu canción.';
        }
      }
    });
  }

  void tocar() {
    if (_play.isAnimating) return;
    HapticFeedback.selectionClick();
    _play.forward(from: 0);
  }

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const celdaW = 56.0, celdaH = 40.0, x0 = 92.0, y0 = 50.0;
    final sonando = _col >= 0 && melodia[_col] != null;
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Laboratorio', 'Música con el zumbador', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 200, child: GloboZatiEle(_mensaje)),
        Positioned(
          left: 8,
          top: 268,
          width: 230,
          height: 204,
          child: PanelEle(
            titulo: 'El zumbador',
            icono: Icons.volume_up_rounded,
            color: widget.color,
            child: Column(children: [
              SizedBox(
                height: 110,
                child: AnimatedBuilder(
                  animation: _play,
                  builder: (_, __) => CustomPaint(size: const Size(200, 110), painter: _PintorZumbador(sonando, _play.value)),
                ),
              ),
              Text(
                  sonando
                      ? '${_notas[melodia[_col]!].$1}: vibra ${_notas[melodia[_col]!].$2.round()} veces por segundo'
                      : 'Do vibra 262 veces por segundo; La, 440.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.1)),
            ]),
          ),
        ),
        Positioned(
          left: 244,
          top: 60,
          width: 608,
          height: 350,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.96), borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Stack(children: [
              Positioned(
                left: 0,
                right: 0,
                top: 10,
                child: Text(reto == 0 ? 'Copia la melodía' : 'Compón tu melodía',
                    textAlign: TextAlign.center, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: oscurecer(widget.color, 0.2))),
              ),
              for (var f = 0; f < _notas.length; f++)
                Positioned(
                  left: 14,
                  top: y0 + (_notas.length - 1 - f) * celdaH,
                  width: 70,
                  height: celdaH,
                  child: Center(child: Text(_notas[f].$1, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700))),
                ),
              for (var col = 0; col < tiempos; col++)
                for (var f = 0; f < _notas.length; f++)
                  Positioned(
                    left: x0 + col * celdaW,
                    top: y0 + (_notas.length - 1 - f) * celdaH,
                    width: celdaW - 4,
                    height: celdaH - 4,
                    child: Tooltip(
                      message: 'Tiempo ${col + 1}, nota ${_notas[f].$1}',
                      child: GestureDetector(
                        onTap: reto == 2
                            ? null
                            : () {
                                sonarTono(_notas[f].$2, ms: 200);
                                setState(() => melodia[col] = melodia[col] == f ? null : f);
                              },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          decoration: BoxDecoration(
                            color: melodia[col] == f
                                ? Color.lerp(const Color(0xFFE53935), const Color(0xFF7E57C2), f / 5)
                                : (reto == 0 && melodiaObjetivo[col] == f
                                    ? const Color(0xFFCFD8DC)
                                    : (col == _col ? const Color(0xFFFFF9C4) : const Color(0xFFF5F5F5))),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: col == _col ? const Color(0xFFFFA000) : Colors.black12, width: col == _col ? 2.5 : 1),
                          ),
                          child: melodia[col] == f
                              ? const Center(child: Text('♪', style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w700)))
                              : null,
                        ),
                      ),
                    ),
                  ),
              Positioned(
                left: x0,
                top: y0 + _notas.length * celdaH + 4,
                child: Row(children: [
                  for (var col = 0; col < tiempos; col++)
                    SizedBox(width: celdaW, child: Text('${col + 1}', textAlign: TextAlign.center, style: const TextStyle(color: Colors.black45))),
                ]),
              ),
            ]),
          ),
        ),
        if (reto < 2) ...[
          Positioned(
            left: 330,
            top: 418,
            child: Tooltip(
              message: 'Tocar la melodía',
              child: BotonJuego(texto: 'Tocar', icono: Icons.play_arrow_rounded, color: const Color(0xFFF5B400), onTap: tocar),
            ),
          ),
          Positioned(
            left: 500,
            top: 418,
            child: Tooltip(
              message: 'Borrar todas las notas',
              child: BotonJuego(
                texto: 'Borrar',
                icono: Icons.delete_sweep_rounded,
                color: const Color(0xFF78909C),
                onTap: () => setState(() {
                  for (var i = 0; i < tiempos; i++) {
                    melodia[i] = null;
                  }
                }),
              ),
            ),
          ),
        ],
        if (reto == 2) ...[
          Positioned(
            left: 330,
            top: 418,
            child: Tooltip(
              message: 'Tocar otra vez',
              child: BotonJuego(texto: 'Tocar otra vez', icono: Icons.replay_rounded, color: const Color(0xFFF5B400), onTap: tocar),
            ),
          ),
          Positioned(
            left: 690,
            top: 420,
            child: BotonSiguiente(
              onTap: () => terminarPaso(context,
                  actividad: widget.actividad,
                  estrellas: _errores == 0 ? 3 : (_errores < 3 ? 2 : 1),
                  titulo: '¡Músico electrónico!',
                  mensaje: 'El zumbador convierte la electricidad en sonido: vibra más rápido para las notas agudas y más lento para las graves.'),
            ),
          ),
        ],
        const BotonVolverEscena(),
      ],
    );
  }
}

class _PintorZumbador extends CustomPainter {
  _PintorZumbador(this.sonando, this.t);
  final bool sonando;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final cen = Offset(s.width / 2, s.height / 2 + 6);
    dibujarPiezaEn(c, TipoPieza.zumbador, cen, 2.0, suena: sonando, t: t * 8);
    if (sonando) {
      for (var k = 1; k <= 3; k++) {
        final r = 30.0 + k * 12 + (t * 60 % 12);
        for (final lado in [-1.0, 1.0]) {
          c.drawArc(
              Rect.fromCircle(center: cen, radius: r),
              lado < 0 ? math.pi - 0.5 : -0.5,
              1.0,
              false,
              Paint()
                ..color = const Color(0xFF7E57C2).withValues(alpha: 1 - k / 4)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PintorZumbador o) => true;
}
