import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../ciencia/visor_3d.dart';
import '../minijuegos/base.dart';
import 'q3_comun.dart';
import 'sim_3d_estados.dart' show SimEstados3DState, EstadoMateria;

/// Química · Tema 3 · Misión 3: los cambios de estado, el ciclo del agua,
/// la temperatura (°C) y el viaje de una gota.

// ===========================================================================
// Explicación en 3D: los cuatro cambios de estado
// ===========================================================================

class CambioEstado {
  const CambioEstado(this.id, this.nombre, this.de, this.a, this.emoji, this.condicion, this.ejemplo);
  final String id, nombre, emoji, condicion, ejemplo;
  final int de, a;
}

const cambiosEstado = [
  CambioEstado('fusion', 'Fusión', 0, 1, '🧊➡️💧', 'Ocurre al CALENTAR un sólido.', 'Un hielo que se derrite en tu vaso.'),
  CambioEstado('evaporacion', 'Evaporación', 1, 2, '💧➡️♨️', 'Ocurre al CALENTAR un líquido.', 'La ropa mojada que se seca al sol.'),
  CambioEstado('condensacion', 'Condensación', 2, 1, '♨️➡️💧', 'Ocurre al ENFRIAR un gas.', 'Las gotitas que aparecen afuera de un vaso frío.'),
  CambioEstado('solidificacion', 'Solidificación', 1, 0, '💧➡️🧊', 'Ocurre al ENFRIAR un líquido.', 'El agua que se vuelve hielo en el congelador.'),
];

const _xEstado = [-2.0, 0.0, 2.0];
const _nombresEstado = ['Sólido', 'Líquido', 'Gas'];

class EstadosCambios3D extends StatefulWidget {
  const EstadosCambios3D({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<EstadosCambios3D> createState() => EstadosCambios3DState();
}

class EstadosCambios3DState extends State<EstadosCambios3D> {
  int? cambio;
  final vistos = <int>{};
  int? respuesta;
  bool _fin = false;
  late final Escena3D escena = _crear();

  bool get todos => vistos.length == cambiosEstado.length;

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      cambio = i;
      vistos.add(i);
    });
  }

  void tocarObjeto(String? id) {
    final i = cambiosEstado.indexWhere((c) => c.id == id);
    if (i >= 0) elegir(i);
  }

  static List<V3> _flecha(int de, int a) {
    final x0 = _xEstado[de] * 0.82 + (a > de ? 0.45 : -0.45), x1 = _xEstado[a] * 0.82 + (a > de ? -0.45 : 0.45);
    final y = a > de ? 0.85 : -0.85;
    return [for (var k = 0; k <= 8; k++) V3(x0 + (x1 - x0) * k / 8, y + math.sin(k / 8 * math.pi) * 0.3 * (y > 0 ? 1 : -1), 0)];
  }

  Escena3D _crear() => Escena3D(
        distancia: 5.4,
        fondo: const [Color(0xC8102A43), Color(0xC82B4F73)],
        objetos: [
          for (var e = 0; e < 3; e++)
            Objeto3D(
                id: 'estado$e',
                malla: mallaCaja(),
                color: const Color(0xFF81D4FA),
                escala: const V3(0.62, 0.62, 0.62),
                posicion: V3(_xEstado[e] * 0.82, -0.1, 0),
                opacidad: 0.15),
          for (final c in cambiosEstado)
            Objeto3D(
                id: c.id,
                malla: Malla.tubo(_flecha(c.de, c.a), 0.09, segmentos: 6),
                color: c.a > c.de ? const Color(0xFFFF7043) : const Color(0xFF4FC3F7),
                brillo: 0.5),
          for (final c in cambiosEstado)
            Objeto3D(
                id: c.id,
                malla: Malla.esfera(lat: 6, lon: 8),
                color: c.a > c.de ? const Color(0xFFFF7043) : const Color(0xFF4FC3F7),
                escala: const V3(0.13, 0.13, 0.13),
                posicion: _flecha(c.de, c.a).last),
        ],
        particulas: (t) => [
          for (var e = 0; e < 3; e++)
            for (var i = 0; i < 27; i++)
              Particula3D(SimEstados3DState.posEn(EstadoMateria.values[e], i, t) * 0.6 + V3(_xEstado[e] * 0.82, -0.1, 0),
                  e == 2 ? const Color(0xFF90CAF9) : const Color(0xFF1E88E5), 0.075),
          // Una partícula viajera sobre la flecha elegida
          if (cambio != null) ...[
            for (var k = 0; k < 3; k++)
              Particula3D(_puntoEn(_flecha(cambiosEstado[cambio!].de, cambiosEstado[cambio!].a), (t * 0.5 + k / 3) % 1), const Color(0xFFFFEB3B), 0.09),
          ],
        ],
      );

  static V3 _puntoEn(List<V3> c, double f) {
    final x = f * (c.length - 1);
    final i = x.floor().clamp(0, c.length - 2);
    return V3.lerp(c[i], c[i + 1], x - i);
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Cambios de estado en 3D!',
        mensaje: 'Fusión y evaporación ocurren al calentar; condensación y solidificación, al enfriar. Son cambios temporales: el agua sigue siendo agua.');
  }

  @override
  Widget build(BuildContext context) {
    final c = cambio == null ? null : cambiosEstado[cambio!];
    final opacidad = <String, double>{
      if (c != null)
        for (final o in cambiosEstado)
          if (o.id != c.id) o.id: 0.25,
      if (c != null)
        for (var e = 0; e < 3; e++) 'estado$e': e == c.de || e == c.a ? 0.3 : 0.08,
    };
    return marcoQ3(
      seccion: '1. Explicación 3D',
      titulo: 'Los cambios de estado',
      color: widget.color,
      zati: c == null
          ? 'Aquí están el agua sólida, líquida y gaseosa. Las flechas naranjas son cambios al CALENTAR y las azules, al ENFRIAR. Toca una flecha o un botón.'
          : '${c.emoji} ${c.nombre}: de ${_nombresEstado[c.de].toLowerCase()} a ${_nombresEstado[c.a].toLowerCase()}. ${c.condicion} Ejemplo: ${c.ejemplo}',
      tituloPanel: todos ? 'Piensa' : 'Cambios vistos (${vistos.length}/4)',
      icono: todos ? Icons.psychology_rounded : Icons.view_in_ar_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < cambiosEstado.length; i++)
          botonAccion('${cambiosEstado[i].nombre}${vistos.contains(i) ? ' ✅' : ''}',
              cambiosEstado[i].a > cambiosEstado[i].de ? const Color(0xFFE64A19) : const Color(0xFF0288D1), () => elegir(i),
              parpadea: !vistos.contains(i)),
        if (todos)
          PreguntaQ3(
            titulo: 'Los cambios de estado son cambios…',
            opciones: const ['Temporales: sigue siendo agua', 'Permanentes: se forma otro material', 'Mágicos'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Visor3D(
        escena: escena,
        etiquetas: {
          for (var e = 0; e < 3; e++) 'estado$e': _nombresEstado[e],
          for (final o in cambiosEstado) o.id: o.nombre,
        },
        opacidad: opacidad,
        seleccionado: c?.id,
        onTocar: tocarObjeto,
        yaw: 0,
        pitch: -0.2,
        ayuda: 'Toca una flecha · arrastra para girar',
      ),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

// ===========================================================================
// El ciclo del agua por partes (empieza en el mar)
// ===========================================================================

class ParteCiclo {
  const ParteCiclo(this.titulo, this.cambio, this.texto, this.marca);
  final String titulo, cambio, texto;
  final Offset marca;
}

const partesCiclo = [
  ParteCiclo('El mar', 'Agua líquida', 'Todo empieza en el mar: casi toda el agua del planeta está en mares y océanos. Es agua líquida.', Offset(110, 300)),
  ParteCiclo('Evaporación', 'Líquido ➡️ gas', 'El Sol calienta el agua del mar y una parte se evapora: se vuelve vapor invisible que sube.', Offset(150, 180)),
  ParteCiclo(
      'Condensación', 'Gas ➡️ líquido', 'Allá arriba hace frío: el vapor se enfría y se condensa en gotitas diminutas que forman las nubes.', Offset(300, 70)),
  ParteCiclo('Precipitación', 'Cae el agua', 'Las gotitas se juntan, pesan más y caen como lluvia. Sobre las montañas frías, caen como nieve (solidificación).',
      Offset(450, 110)),
  ParteCiclo('Fusión', 'Sólido ➡️ líquido', 'Cuando llega el calor, la nieve de las montañas se derrite y forma arroyos.', Offset(520, 170)),
  ParteCiclo('Escurrimiento', 'El río', 'El agua corre por los ríos, cuesta abajo, de regreso al mar.', Offset(380, 255)),
  ParteCiclo('Infiltración', 'Agua subterránea',
      'Parte del agua se filtra en la tierra del bosque y forma agua subterránea, que también llega al mar. ¡Y el ciclo vuelve a empezar!', Offset(300, 318)),
];

class CicloAguaPartes extends StatefulWidget {
  const CicloAguaPartes({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<CicloAguaPartes> createState() => CicloAguaPartesState();
}

class CicloAguaPartesState extends State<CicloAguaPartes> {
  int parte = 0;
  int vistas = 1;
  bool _fin = false;

  bool get listo => vistas == partesCiclo.length;

  void siguiente() {
    if (parte < partesCiclo.length - 1) {
      HapticFeedback.selectionClick();
      setState(() {
        parte++;
        vistas = math.max(vistas, parte + 1);
      });
    }
  }

  void ir(int i) {
    if (i < vistas) setState(() => parte = i);
  }

  void tocar(Offset p) {
    if (parte < partesCiclo.length - 1 && (p - partesCiclo[parte + 1].marca).distance < 40) siguiente();
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Recorriste el ciclo del agua!',
        mensaje:
            'Mar → evaporación → condensación → precipitación → fusión → escurrimiento e infiltración → mar. ¡El agua nunca se acaba, solo cambia de estado!');
  }

  @override
  Widget build(BuildContext context) {
    final p = partesCiclo[parte];
    return marcoQ3(
      seccion: '2. Ciclo del agua',
      titulo: 'El viaje del agua, parte por parte',
      color: widget.color,
      zati: '${parte + 1}. ${p.titulo} (${p.cambio}): ${p.texto}',
      tituloPanel: 'Partes ($vistas/${partesCiclo.length})',
      icono: Icons.water_drop_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < partesCiclo.length; i++)
          Opacity(
            opacity: i < vistas ? 1 : 0.4,
            child: GestureDetector(
              onTap: () => ir(i),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text('${i < vistas ? (i == parte ? '👉' : '✅') : '🔒'} ${i + 1}. ${partesCiclo[i].titulo}',
                    style: TextStyle(fontSize: 12.5, fontWeight: i == parte ? FontWeight.w900 : FontWeight.w600)),
              ),
            ),
          ),
      ]),
      centro: GestureDetector(
        onTapUp: (d) => tocar(d.localPosition),
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCiclo(parte, vistas, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        if (parte < partesCiclo.length - 1) botonAccion('Siguiente parte: ${partesCiclo[parte + 1].titulo} ▶', widget.color, siguiente, parpadea: true),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorCiclo extends CustomPainter {
  _PintorCiclo(this.parte, this.vistas, this.t);
  final int parte, vistas;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    // Cielo
    c.drawRect(
        Offset.zero & s,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF64B5F6), Color(0xFFE1F5FE)])
              .createShader(Offset.zero & s));
    // Subsuelo
    c.drawRect(Rect.fromLTWH(0, 285, s.width, 65), Paint()..color = const Color(0xFF8D6E63));
    c.drawRect(Rect.fromLTWH(0, 322, s.width, 28), Paint()..color = const Color(0xFF6D4C41));
    if (parte >= 6) {
      // Agua subterránea
      final agua = Path()..moveTo(s.width, 318);
      for (var x = s.width; x >= 0; x -= 20) {
        agua.lineTo(x, 316 + math.sin(x / 30 + t * 2) * 3);
      }
      agua
        ..lineTo(0, 330)
        ..lineTo(s.width, 330)
        ..close();
      c.drawPath(agua, Paint()..color = const Color(0xCC29B6F6));
      for (var k = 0; k < 6; k++) {
        final x = 380 - ((t * 40 + k * 40) % 260);
        c.drawCircle(Offset(x, 296 + (k % 3) * 8.0), 3, Paint()..color = const Color(0xFF4FC3F7));
      }
    }
    // Montaña con nieve
    c.drawPath(
        Path()
          ..moveTo(400, 285)
          ..lineTo(520, 120)
          ..lineTo(608, 220)
          ..lineTo(608, 285)
          ..close(),
        Paint()..color = const Color(0xFF78909C));
    final nieve = parte >= 3 ? (parte >= 4 ? 0.6 : 1.0) : 0.7;
    c.drawPath(
        Path()
          ..moveTo(520 - 40 * nieve, 120 + 55 * nieve)
          ..lineTo(520, 120)
          ..lineTo(520 + 37 * nieve, 120 + 46 * nieve)
          ..close(),
        Paint()..color = Colors.white);
    // Bosque
    for (var k = 0; k < 5; k++) {
      final x = 250 + k * 34.0;
      c.drawRect(Rect.fromLTWH(x - 3, 262, 6, 24), Paint()..color = const Color(0xFF5D4037));
      c.drawPath(
          Path()
            ..moveTo(x - 18, 266)
            ..lineTo(x, 226)
            ..lineTo(x + 18, 266)
            ..close(),
          Paint()..color = const Color(0xFF2E7D32));
    }
    // Suelo
    c.drawRect(Rect.fromLTWH(200, 280, 410, 8), Paint()..color = const Color(0xFF7CB342));
    // Mar
    final mar = Path()..moveTo(0, 260);
    for (var x = 0.0; x <= 220; x += 10) {
      mar.lineTo(x, 255 + math.sin(x / 18 + t * 2) * 4);
    }
    mar
      ..lineTo(220, 290)
      ..lineTo(240, 290)
      ..lineTo(240, 350)
      ..lineTo(0, 350)
      ..close();
    c.drawPath(mar, Paint()..color = const Color(0xFF1565C0));
    // Río (de la montaña al mar)
    if (parte >= 4) {
      final rio = Path()
        ..moveTo(510, 180)
        ..quadraticBezierTo(470, 250, 400, 270)
        ..quadraticBezierTo(300, 290, 220, 275);
      c.drawPath(
          rio,
          Paint()
            ..color = const Color(0xFF29B6F6)
            ..style = PaintingStyle.stroke
            ..strokeWidth = parte >= 5 ? 10 : 5
            ..strokeCap = StrokeCap.round);
      if (parte >= 5) {
        for (final m in rio.computeMetrics()) {
          for (var k = 0; k < 6; k++) {
            final tan = m.getTangentForOffset((t * 60 + k * m.length / 6) % m.length);
            if (tan != null) c.drawCircle(tan.position, 3, Paint()..color = Colors.white70);
          }
        }
      }
    }
    // Sol
    sol(c, const Offset(60, 50), 26, t, fuerza: parte == 1 ? 1.6 : 0.8);
    // Vapor que sube
    if (parte >= 1) {
      for (var k = 0; k < 7; k++) {
        final f = (t * 0.35 + k / 7) % 1;
        final p = Offset(70 + k * 22.0 + math.sin(t * 2 + k) * 8, 250 - f * 180);
        c.drawCircle(p, 4 + f * 4, Paint()..color = Colors.white.withValues(alpha: parte == 1 ? 0.8 * (1 - f) : 0.35 * (1 - f)));
      }
    }
    // Nubes
    if (parte >= 2) {
      final crece = parte == 2 ? 0.7 + 0.3 * ((t * 0.5) % 1) : 1.0;
      for (final (x, y) in const [(260.0, 70.0), (430.0, 90.0)]) {
        for (final (dx, r) in const [(-30.0, 22.0), (0.0, 32.0), (32.0, 24.0)]) {
          c.drawCircle(Offset(x + dx, y), r * crece, Paint()..color = parte >= 3 ? const Color(0xFFB0BEC5) : Colors.white);
        }
      }
    }
    // Lluvia y nieve
    if (parte == 3) {
      for (var k = 0; k < 14; k++) {
        final y = 110 + ((t * 160 + k * 37) % 150);
        final x = 240 + (k * 23 % 220).toDouble();
        if (x > 400) {
          dibujarEmoji(c, '❄️', Offset(x + 40, y - 20), 10);
        } else {
          c.drawLine(
              Offset(x, y),
              Offset(x - 3, y + 10),
              Paint()
                ..color = const Color(0xFF1E88E5)
                ..strokeWidth = 2);
        }
      }
    }
    // Infiltración
    if (parte == 6) {
      for (var k = 0; k < 6; k++) {
        final f = (t * 0.6 + k / 6) % 1;
        c.drawCircle(Offset(260 + k * 25.0, 282 + f * 34), 3, Paint()..color = const Color(0xFF4FC3F7));
      }
    }
    // Marcas numeradas
    for (var i = 0; i < partesCiclo.length; i++) {
      if (i > parte + 1) continue;
      final m = partesCiclo[i].marca;
      final actual = i == parte, proxima = i == parte + 1;
      final r = proxima ? 15 + 3 * math.sin(t * 6) : 14.0;
      c.drawCircle(m, r + 3, Paint()..color = Colors.white);
      c.drawCircle(m, r, Paint()..color = actual ? const Color(0xFFFFB300) : (proxima ? const Color(0xFF43A047) : const Color(0xFF1E88E5)));
      textoEn(c, '${i + 1}', m, tam: 13, color: Colors.white);
      if (actual) textoEn(c, partesCiclo[i].titulo, m.translate(0, -26), tam: 12, color: Colors.white, fondo: const Color(0xDD0D47A1));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Laboratorio: calienta el agua y lee el termómetro (°C)
// ===========================================================================

class PuntoClave {
  const PuntoClave(this.emoji, this.titulo, this.texto, this.min, this.max);
  final String emoji, titulo, texto;
  final double min, max;
}

const puntosClave = [
  PuntoClave('🧊', 'Bajo 0 °C: hielo', 'El agua está sólida: hielo.', -20, -5),
  PuntoClave('🌡️', '0 °C: se derrite', 'A 0 °C el hielo se derrite (fusión). Al revés, el agua se congela.', -1.5, 1.5),
  PuntoClave('💧', 'Entre 0 y 100 °C: líquida', 'El agua está líquida, como la que bebes.', 20, 40),
  PuntoClave('♨️', '100 °C: hierve', 'A 100 °C el agua hierve y se evapora rápidamente (al nivel del mar).', 98.5, 101.5),
  PuntoClave('☁️', 'Más de 100 °C: vapor', 'El agua es un gas: vapor.', 105, 120),
];

class LabTemperatura extends StatefulWidget {
  const LabTemperatura({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<LabTemperatura> createState() => LabTemperaturaState();
}

class LabTemperaturaState extends State<LabTemperatura> {
  double grados = -15;
  final encontrados = <int>{};
  int? respuesta;
  bool _fin = false;

  bool get listo => encontrados.length == puntosClave.length;

  void poner(double g) {
    setState(() {
      grados = g;
      for (var i = 0; i < puntosClave.length; i++) {
        if (g >= puntosClave[i].min && g <= puntosClave[i].max && encontrados.add(i)) HapticFeedback.mediumImpact();
      }
    });
  }

  String get estado => grados < 0
      ? 'Hielo (sólido)'
      : grados < 100
          ? (grados < 1.5 ? 'Hielo derritiéndose' : 'Agua (líquido)')
          : (grados < 101.5 ? 'Agua hirviendo' : 'Vapor (gas)');

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Lees el termómetro!',
        mensaje: '°C son grados Celsius: en esta escala el agua se congela a 0 °C y hierve a 100 °C (al nivel del mar).');
  }

  @override
  Widget build(BuildContext context) {
    final faltan = [
      for (var i = 0; i < puntosClave.length; i++)
        if (!encontrados.contains(i)) puntosClave[i].titulo
    ];
    return marcoQ3(
      seccion: '3. Laboratorio',
      titulo: 'La temperatura y los °C',
      color: widget.color,
      altoZati: 150,
      zati: listo
          ? '¡Encontraste todos los puntos clave! Responde la pregunta.'
          : '¿Qué significa °C? Son «grados Celsius», una escala para medir la temperatura. En ella, 0 °C es donde el agua se congela y 100 °C donde hierve. Mueve la barra para calentar o enfriar. Busca: ${faltan.first}.',
      tituloPanel: 'Puntos clave (${encontrados.length}/5)',
      icono: Icons.thermostat_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final i in encontrados.toList()..sort())
          filaResultado(puntosClave[i].emoji, puntosClave[i].texto, puntosClave[i].titulo.split(':').first, widget.color),
        if (listo)
          PreguntaQ3(
            titulo: '¿Qué pasa con el agua a 100 °C?',
            opciones: const ['Hierve y se evapora', 'Se congela', 'Se vuelve hielo'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorTemperatura(this, t), size: Size.infinite)),
      abajo: Row(children: [
        const Text('❄️ −20 °C', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
        Expanded(
          child: Slider(
            key: const ValueKey('barra_grados'),
            value: grados,
            min: -20,
            max: 120,
            activeColor: Color.lerp(const Color(0xFF29B6F6), const Color(0xFFE53935), ((grados + 20) / 140).clamp(0, 1)),
            onChanged: poner,
          ),
        ),
        const Text('🔥 120 °C', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
      ]),
      alTerminar: respuesta == 0 ? terminar : null,
    );
  }
}

class _PintorTemperatura extends CustomPainter {
  _PintorTemperatura(this.s, this.t);
  final LabTemperaturaState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    final g = s.grados;
    c.drawRect(Offset.zero & z, Paint()..color = const Color(0xFFE3F2FD));
    // Mechero
    final calor = ((g + 20) / 140).clamp(0.0, 1.0);
    c.drawRect(const Rect.fromLTWH(120, 290, 140, 40), Paint()..color = const Color(0xFF546E7A));
    for (var k = 0; k < 5; k++) {
      final h = (8 + 18 * calor) * (1 + 0.25 * math.sin(t * 12 + k));
      final x = 150 + k * 20.0;
      c.drawPath(
          Path()
            ..moveTo(x - 6, 290)
            ..quadraticBezierTo(x, 290 - h * 2, x + 6, 290)
            ..close(),
          Paint()..color = Color.lerp(const Color(0xFF42A5F5), const Color(0xFFFF7043), calor)!);
    }
    // Vaso de precipitados
    final vaso = const Rect.fromLTWH(110, 110, 160, 160);
    final nivel = g > 100 ? math.max(0.25, 0.75 - (g - 100) / 40) : 0.75;
    final agua = Rect.fromLTWH(vaso.left + 4, vaso.bottom - vaso.height * nivel, vaso.width - 8, vaso.height * nivel - 4);
    if (g > -1.5) c.drawRect(agua, Paint()..color = const Color(0xAA4FC3F7));
    // Hielo
    final hielo = g < -1.5 ? 1.0 : (g > 1.5 ? 0.0 : (1.5 - g) / 3);
    for (var k = 0; k < 5; k++) {
      final lado = 34 * hielo;
      if (lado < 2) continue;
      c.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(agua.left + 10 + k * 28.0, agua.top + (g < -1.5 ? 20 + (k % 2) * 30.0 : 4), lado, lado), const Radius.circular(5)),
          Paint()..color = const Color(0xFFB3E5FC));
      c.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(agua.left + 10 + k * 28.0, agua.top + (g < -1.5 ? 20 + (k % 2) * 30.0 : 4), lado, lado), const Radius.circular(5)),
          Paint()
            ..color = Colors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
    }
    if (g < -1.5) c.drawRect(agua, Paint()..color = const Color(0x66B3E5FC));
    // Burbujas
    if (g > 80) {
      final n = ((g - 80) / 2).clamp(0, 18).round();
      for (var k = 0; k < n; k++) {
        final y = agua.bottom - ((t * 90 + k * 23) % agua.height);
        c.drawCircle(
            Offset(agua.left + 12 + (k * 31 % (agua.width - 20)), y),
            3 + k % 3 * 1.5,
            Paint()
              ..color = Colors.white
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2);
      }
    }
    // Vapor
    if (g > 95) {
      for (var k = 0; k < 8; k++) {
        final f = (t * 0.5 + k / 8) % 1;
        c.drawCircle(Offset(vaso.left + 20 + k * 17.0 + math.sin(t * 2 + k) * 8, vaso.top - f * 90), 6 + f * 8,
            Paint()..color = Color.fromRGBO(255, 255, 255, 0.7 * (1 - f)));
      }
    }
    c.drawRect(
        vaso,
        Paint()
          ..color = Colors.black45
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    textoEn(c, s.estado, const Offset(190, 92), tam: 14, color: Colors.white, fondo: const Color(0xDD1565C0));
    // Termómetro grande con marcas
    const x = 360.0, abajo = 300.0, alto = 250.0;
    termometro(c, const Offset(x, abajo), alto, g, min: -20, max: 120);
    for (final (v, txt) in const [(0.0, '0 °C: congela / derrite'), (100.0, '100 °C: hierve')]) {
      final y = abajo - alto * (v + 20) / 140;
      c.drawLine(
          Offset(x + 8, y),
          Offset(x + 30, y),
          Paint()
            ..color = const Color(0xFF37474F)
            ..strokeWidth = 2);
      textoEn(c, txt, Offset(x + 108, y), tam: 11.5, color: Colors.white, fondo: v == 0 ? const Color(0xFF0288D1) : const Color(0xFFE53935));
    }
    final yn = abajo - alto * (g + 20) / 140;
    c.drawLine(
        Offset(x - 30, yn),
        Offset(x - 8, yn),
        Paint()
          ..color = const Color(0xFFFF6F00)
          ..strokeWidth = 3);
    textoEn(c, '°C = grados Celsius', const Offset(500, 320), tam: 12, color: Colors.white, fondo: const Color(0xCC37474F));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Juego (Flame): el viaje de la gota (corredor sin fin)
// ===========================================================================

enum FormaGota { liquida, vapor, nube, nieve }

class ElementoEscena {
  const ElementoEscena(this.emoji, this.nombre, this.correcto, this.explicacion);
  final String emoji, nombre, explicacion;
  final bool correcto;
}

class RetoGota {
  const RetoGota(this.escenario, this.pregunta, this.elementos, this.forma, this.nueva, this.cambio, this.y, this.yNueva);
  final String escenario, pregunta, cambio;
  final List<ElementoEscena> elementos;
  final FormaGota forma, nueva;
  final double y, yNueva;
}

const retosGota = [
  RetoGota(
      'lago',
      'Estás en el lago. ¿Qué te ayuda a subir al cielo?',
      [
        ElementoEscena('☀️', 'Sol', true, ''),
        ElementoEscena('🧊', 'Hielo', false, 'El hielo enfría. Para subir necesitas CALOR: el Sol calienta el agua y la evapora.'),
        ElementoEscena('🪨', 'Piedra', false, 'Una piedra no cambia tu estado. Para evaporarte necesitas calor del Sol.'),
      ],
      FormaGota.liquida,
      FormaGota.vapor,
      '¡Evaporación! Ahora eres vapor.',
      250,
      150),
  RetoGota(
      'nubes',
      'Eres vapor en el cielo. ¿Qué te convierte en gotita de nube?',
      [
        ElementoEscena('🌬️', 'Aire frío', true, ''),
        ElementoEscena('🔥', 'Fuego', false, 'Con más calor seguirías siendo vapor. Para condensarte necesitas ENFRIARTE con el aire frío de las alturas.'),
        ElementoEscena('☀️', 'Sol', false, 'El Sol te calienta. El vapor se condensa cuando se ENFRÍA.'),
      ],
      FormaGota.vapor,
      FormaGota.nube,
      '¡Condensación! Ya eres parte de una nube.',
      150,
      95),
  RetoGota(
      'montanas',
      'La nube llega a las montañas heladas. ¿Qué te vuelve nieve?',
      [
        ElementoEscena('❄️', 'Frío de la montaña', true, ''),
        ElementoEscena('☀️', 'Sol de verano', false, 'Con calor caerías como lluvia. Para volverte nieve el agua necesita mucho FRÍO, bajo 0 °C.'),
        ElementoEscena('🌳', 'Árbol', false, 'Un árbol no te congela. Para volverte nieve necesitas temperaturas bajo 0 °C.'),
      ],
      FormaGota.nube,
      FormaGota.nieve,
      '¡Solidificación! Caes como copo de nieve.',
      95,
      170),
  RetoGota(
      'montanas',
      'Llega la primavera a la montaña. ¿Qué te vuelve agua otra vez?',
      [
        ElementoEscena('☀️', 'Sol de primavera', true, ''),
        ElementoEscena('❄️', 'Más frío', false, 'Con más frío seguirías siendo nieve. Para derretirte (fusión) necesitas CALOR, arriba de 0 °C.'),
        ElementoEscena('🌙', 'Noche', false, 'En la noche hace más frío. La fusión ocurre al CALENTARSE la nieve.'),
      ],
      FormaGota.nieve,
      FormaGota.liquida,
      '¡Fusión! Eres agua líquida y bajas al río.',
      170,
      260),
  RetoGota(
      'bosque',
      'El río pasa por el bosque. ¿Por dónde puedes entrar a la tierra?',
      [
        ElementoEscena('🌱', 'Tierra suelta', true, ''),
        ElementoEscena('🪨', 'Roca dura', false, 'El agua no atraviesa la roca. Se filtra por la tierra suelta y esponjosa del bosque (infiltración).'),
        ElementoEscena(
            '🧱', 'Pavimento', false, 'El pavimento no deja pasar el agua. La infiltración ocurre en suelos con espacios, como la tierra del bosque.'),
      ],
      FormaGota.liquida,
      FormaGota.liquida,
      '¡Infiltración! Bajas a las capas subterráneas.',
      260,
      305),
  RetoGota(
      'subterraneo',
      'Estás bajo tierra. ¿Por dónde regresas al lago?',
      [
        ElementoEscena('⛲', 'Manantial', true, ''),
        ElementoEscena(
            '🧱', 'Capa de arcilla', false, 'La arcilla casi no deja pasar el agua. El agua subterránea sale por los manantiales hacia lagos y ríos.'),
        ElementoEscena('🪨', 'Roca', false, 'La roca te detiene. Busca el manantial: ahí el agua subterránea sale a la superficie.'),
      ],
      FormaGota.liquida,
      FormaGota.liquida,
      '¡Saliste por el manantial! De vuelta al lago.',
      305,
      250),
];

class ModeloGota extends ModeloJuego {
  static const meta = 12;
  static const xGota = 130.0;
  int reto = 0;
  double tiempo = 0, avance = 0;

  /// Distancia del grupo de elementos a la gota.
  double distancia = 520;
  double pausa = 0, cambio = 0;
  String? explicacion;
  FormaGota forma = FormaGota.liquida;
  double y = 250, yMeta = 250;
  List<int> orden = [0, 1, 2];

  RetoGota get actual => retosGota[reto % retosGota.length];
  int get vuelta => reto ~/ retosGota.length + 1;
  double get velocidad => 70 + math.min(50, reto * 4.0);

  @override
  void reiniciar() {
    reto = 0;
    tiempo = avance = 0;
    distancia = 520;
    pausa = cambio = 0;
    explicacion = null;
    forma = FormaGota.liquida;
    y = yMeta = 250;
    _barajar();
  }

  void _barajar() {
    orden = [0, 1, 2]..shuffle(azar);
  }

  /// Posición de cada elemento del reto (en la pantalla).
  Offset posElemento(int k) {
    final i = orden.indexOf(k);
    return Offset(xGota + distancia + i * 70, 90 + i * 90.0);
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    y += (yMeta - y) * math.min(1, dt * 3);
    if (cambio > 0) cambio = math.max(0, cambio - dt);
    if (pausa > 0) {
      pausa = math.max(0, pausa - dt);
      if (pausa == 0) {
        distancia = 260;
        notifyListeners();
      }
      return;
    }
    avance += velocidad * dt;
    distancia -= velocidad * dt;
    if (distancia < 40) {
      // Llegó sin elegir: se detiene un momento y Zati explica
      errores++;
      explicacion = '⏸️ ¡Alto! ${actual.pregunta} Piensa qué condición necesitas: ${_pista(actual)}';
      pausa = 2.6;
      notifyListeners();
    }
  }

  static String _pista(RetoGota r) => switch (r.forma) {
        FormaGota.liquida when r.nueva == FormaGota.vapor => 'para evaporarte necesitas calor.',
        FormaGota.vapor => 'para condensarte necesitas enfriarte.',
        FormaGota.nube => 'para volverte nieve necesitas mucho frío.',
        FormaGota.nieve => 'para derretirte necesitas calor.',
        _ => r.escenario == 'bosque' ? 'el agua se filtra por la tierra suelta.' : 'el agua subterránea sale por los manantiales.',
      };

  void tocar(Offset p) {
    if (!jugando || pausa > 0) return;
    for (var k = 0; k < actual.elementos.length; k++) {
      if ((posElemento(k) - p).distance < 38) return elegir(k);
    }
  }

  void elegir(int k) {
    if (!jugando || pausa > 0) return;
    final e = actual.elementos[k];
    if (e.correcto) {
      efecto(Offset(xGota, y), const Color(0xFF4FC3F7), actual.cambio.split('!').first.replaceAll('¡', ''));
      explicacion = '✅ ${actual.cambio}';
      forma = actual.nueva;
      yMeta = actual.yNueva;
      puntos++;
      reto++;
      cambio = 1;
      distancia = 520;
      _barajar();
      if (puntos >= meta) return terminar(true);
    } else {
      errores++;
      explicacion = '⏸️ ${e.explicacion}';
      pausa = 2.6;
      efecto(posElemento(k), const Color(0xFF9E9E9E), '✋');
    }
    notifyListeners();
  }

  @override
  int get estrellas => errores <= 2 ? 3 : (errores <= 5 ? 2 : 1);

  @override
  String get marcador => '💧 Vuelta $vuelta · Retos: $puntos/$meta\n⏸️ Pausas: $errores';

  @override
  String get mensaje {
    if (terminado) return '¡Qué viaje! La gota se evaporó, se condensó, se congeló, se derritió y se filtró. El agua siempre es agua: solo cambia de estado.';
    if (!jugando) {
      return 'Eres una gota de agua que viaja sin parar. Toca el elemento del paisaje que te ayuda a cambiar de estado o a seguir tu camino. Si te equivocas, no pierdes: ¡Zati te explica!';
    }
    if (pausa > 0 || (explicacion != null && cambio > 0)) return explicacion ?? actual.pregunta;
    return actual.pregunta;
  }
}

void _dibujarGota(Canvas c, FormaGota f, double t) {
  final cara = Paint()..color = const Color(0xFF263238);
  switch (f) {
    case FormaGota.liquida:
      c.drawPath(
          Path()
            ..moveTo(0, -28)
            ..cubicTo(14, -10, 20, 2, 20, 8)
            ..arcToPoint(const Offset(-20, 8), radius: const Radius.circular(20))
            ..cubicTo(-20, 2, -14, -10, 0, -28)
            ..close(),
          Paint()..color = const Color(0xFF29B6F6));
      c.drawCircle(const Offset(-7, -4), 4, Paint()..color = Colors.white70);
    case FormaGota.vapor:
      for (var k = 0; k < 5; k++) {
        c.drawCircle(Offset(math.cos(k * 1.26 + t) * 12, math.sin(k * 1.26 + t) * 8), 12, Paint()..color = const Color(0xBBFFFFFF));
      }
    case FormaGota.nube:
      for (final (dx, r) in const [(-14.0, 14.0), (0.0, 19.0), (15.0, 14.0)]) {
        c.drawCircle(Offset(dx, 0), r, Paint()..color = Colors.white);
      }
      c.drawCircle(const Offset(0, 4), 8, Paint()..color = const Color(0xFF4FC3F7));
    case FormaGota.nieve:
      final l = Paint()
        ..color = Colors.white
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      for (var k = 0; k < 6; k++) {
        final a = k * math.pi / 3 + t * 0.5;
        c.drawLine(Offset.zero, Offset(math.cos(a), math.sin(a)) * 22, l);
      }
      c.drawCircle(Offset.zero, 10, Paint()..color = const Color(0xFFE1F5FE));
  }
  c.drawCircle(const Offset(-5, 2), 2.2, cara);
  c.drawCircle(const Offset(5, 2), 2.2, cara);
  c.drawArc(
      Rect.fromCircle(center: const Offset(0, 6), radius: 5),
      0.3,
      2.5,
      false,
      Paint()
        ..color = const Color(0xFF263238)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6);
}

void _dibujarEscenario(Canvas c, String e, double avance, double t) {
  const r = Rect.fromLTWH(0, 0, anchoJuego, altoJuego);
  final colores = switch (e) {
    'lago' => [const Color(0xFF81D4FA), const Color(0xFFE1F5FE)],
    'nubes' => [const Color(0xFF1E88E5), const Color(0xFF90CAF9)],
    'montanas' => [const Color(0xFF5C6BC0), const Color(0xFFC5CAE9)],
    'bosque' => [const Color(0xFF81C784), const Color(0xFFE8F5E9)],
    _ => [const Color(0xFF6D4C41), const Color(0xFF3E2723)],
  };
  c.drawRect(r, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colores).createShader(r));
  double desp(double vel, double periodo) => -((avance * vel) % periodo);
  switch (e) {
    case 'lago':
      for (var k = 0; k < 3; k++) {
        final x = desp(0.3, 700) + k * 260.0;
        c.drawPath(
            Path()
              ..moveTo(x, 230)
              ..lineTo(x + 120, 140)
              ..lineTo(x + 240, 230)
              ..close(),
            Paint()..color = const Color(0xFF9FA8DA));
      }
      final agua = Path()..moveTo(0, 245);
      for (var x = 0.0; x <= anchoJuego; x += 12) {
        agua.lineTo(x, 245 + math.sin(x / 25 + t * 3) * 4);
      }
      agua
        ..lineTo(anchoJuego, altoJuego)
        ..lineTo(0, altoJuego)
        ..close();
      c.drawPath(agua, Paint()..color = const Color(0xFF1E88E5));
    case 'nubes':
      for (var k = 0; k < 6; k++) {
        final x = (desp(0.6, 760) + k * 150.0) % 760 - 80;
        final y = 60 + (k * 53 % 200).toDouble();
        for (final (dx, rr) in const [(-20.0, 18.0), (0.0, 26.0), (22.0, 18.0)]) {
          c.drawCircle(Offset(x + dx, y), rr, Paint()..color = const Color(0xCCFFFFFF));
        }
      }
    case 'montanas':
      for (var k = 0; k < 4; k++) {
        final x = desp(0.5, 800) + k * 220.0;
        c.drawPath(
            Path()
              ..moveTo(x, altoJuego)
              ..lineTo(x + 110, 150)
              ..lineTo(x + 220, altoJuego)
              ..close(),
            Paint()..color = const Color(0xFF607D8B));
        c.drawPath(
            Path()
              ..moveTo(x + 80, 190)
              ..lineTo(x + 110, 150)
              ..lineTo(x + 140, 190)
              ..close(),
            Paint()..color = Colors.white);
      }
    case 'bosque':
      c.drawRect(const Rect.fromLTWH(0, 285, anchoJuego, 65), Paint()..color = const Color(0xFF6D4C41));
      c.drawRect(const Rect.fromLTWH(0, 275, anchoJuego, 14), Paint()..color = const Color(0xFF4FC3F7));
      for (var k = 0; k < 10; k++) {
        final x = (desp(1, 900) + k * 90.0) % 900 - 40;
        c.drawRect(Rect.fromLTWH(x - 4, 230, 8, 46), Paint()..color = const Color(0xFF5D4037));
        c.drawPath(
            Path()
              ..moveTo(x - 26, 240)
              ..lineTo(x, 170)
              ..lineTo(x + 26, 240)
              ..close(),
            Paint()..color = const Color(0xFF2E7D32));
      }
    default:
      for (var k = 0; k < 4; k++) {
        c.drawRect(Rect.fromLTWH(0, 60 + k * 70.0, anchoJuego, 30), Paint()..color = const Color(0x22FFFFFF));
      }
      for (var k = 0; k < 14; k++) {
        final x = (desp(1, 700) + k * 50.0) % 700;
        c.drawCircle(Offset(x, 40 + (k * 61 % 280)), 6, Paint()..color = const Color(0x55A1887F));
      }
  }
}

List<Component> capasGota(ModeloGota m) => [
      CapaJuego((c) {
        _dibujarEscenario(c, m.actual.escenario, m.avance, m.tiempo);
        // Elementos del reto
        for (var k = 0; k < m.actual.elementos.length; k++) {
          final e = m.actual.elementos[k];
          final p = m.posElemento(k);
          if (p.dx > anchoJuego + 40) continue;
          c.drawCircle(p, 32, Paint()..color = const Color(0xCCFFFFFF));
          c.drawCircle(
              p,
              32 + 3 * math.sin(m.tiempo * 5 + k),
              Paint()
                ..color = const Color(0xFFFFB300)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3);
          dibujarEmoji(c, e.emoji, p, 34);
          textoJuego(c, e.nombre, p.translate(0, 44), tam: 11, fondo: const Color(0xAA000000));
        }
        if (m.pausa > 0) {
          c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0x55000000));
          textoJuego(c, '⏸️ Pausa: lee lo que dice Zati', const Offset(anchoJuego / 2, 30), tam: 14, fondo: const Color(0xCCE65100));
        }
      }),
      ActorJuego(() => Offset(ModeloGota.xGota, m.y + math.sin(m.tiempo * 4) * 4), (c) {
        if (m.cambio > 0) c.drawCircle(Offset.zero, 40 * m.cambio, Paint()..color = Color.fromRGBO(255, 235, 59, 0.5 * m.cambio));
        _dibujarGota(c, m.forma, m.tiempo);
      }, priority: 10),
    ];

Widget juegoViajeGota(String actividad, {Color color = const Color(0xFF1E88E5)}) => PantallaMiniJuego<ModeloGota>(
      actividad: actividad,
      titulo: 'El viaje de la gota',
      seccion: '5. Juego',
      color: color,
      crearModelo: ModeloGota.new,
      capas: capasGota,
      aprendizaje: 'El agua cambia de estado con el calor y el frío: se evapora, se condensa, se congela y se derrite. ¡Siempre sigue siendo agua!',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'Toca lo que necesita la gota para seguir.',
    );
