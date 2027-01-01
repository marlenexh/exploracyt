import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import 'q3_comun.dart';
import 'q4_conservacion_juegos.dart' show carneCruda;
import 'q4_descomposicion.dart' show fresa, vasoLeche, panMohoso, malOlor, moho;

/// Química · Tema 4 · Misión 3: la conservación de los alimentos (qué es,
/// por qué es necesaria, técnicas de los pueblos y el crucigrama).

Paint _p(Color c) => Paint()..color = c;

// ===========================================================================
// Paso 1: ¿Qué es la conservación? Dos muestras del mismo alimento
// ===========================================================================

class CasoConservacion {
  const CasoConservacion(this.clave, this.alimento, this.emoji, this.metodo, this.emojiMetodo, this.factor, this.explicacion);
  final String clave, alimento, emoji, metodo, emojiMetodo, explicacion;

  /// Qué tan rápido se descompone la muestra conservada comparada con la otra.
  final double factor;
}

const casosConservacion = [
  CasoConservacion('fresa', 'Fresas', '🍓', 'En el refrigerador', '🧊', 0.25, 'El frío hace que los microorganismos crezcan muy despacio.'),
  CasoConservacion(
      'leche', 'Leche', '🥛', 'Pasteurizada y fría', '🔥', 0.12, 'El calor eliminó a casi todos los microorganismos y el frío frena a los que quedan.'),
  CasoConservacion('pan', 'Pan', '🍞', 'Congelado', '❄️', 0.03, 'A −18 °C el agua se vuelve hielo y el moho no puede crecer.'),
  CasoConservacion('carne', 'Carne', '🥩', 'Al vacío y en refri', '📦', 0.18, 'Sin aire y con frío, los microorganismos casi no crecen.'),
];

class ComparaConservacion extends StatefulWidget {
  const ComparaConservacion({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<ComparaConservacion> createState() => ComparaConservacionState();
}

class ComparaConservacionState extends State<ComparaConservacion> with TickerProviderStateMixin {
  int sel = 0;
  bool tratada = false;
  late final AnimationController aplicar = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..addListener(() => setState(() {}));
  late final AnimationController dias = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..addListener(_cambio);
  final comparados = <int>{};
  int? respuesta;
  bool _fin = false;

  double get dia => dias.value * 14;
  bool get listo => comparados.length >= 3 && respuesta == 0;
  CasoConservacion get caso => casosConservacion[sel];

  /// Deterioro de la muestra sin tratar y de la conservada (0 fresco … 1).
  double get sinTratar => (dia / 8).clamp(0.0, 1.0);
  double get conservada => (dia * caso.factor / 8).clamp(0.0, 1.0);

  void _cambio() {
    if (dia >= 9.9) comparados.add(sel);
    setState(() {});
  }

  @override
  void dispose() {
    aplicar.dispose();
    dias.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (aplicar.isAnimating || dias.isAnimating) return;
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      tratada = false;
    });
    aplicar.value = 0;
    dias.value = 0;
  }

  Future<void> conservar() async {
    HapticFeedback.mediumImpact();
    await aplicar.forward(from: 0);
    if (mounted) setState(() => tratada = true);
  }

  Future<void> adelantar() async {
    final meta = math.min(14.0, (dia / 2).round() * 2 + 2.0);
    await dias.animateTo(meta / 14, duration: const Duration(milliseconds: 600));
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Así se conservan!',
        mensaje:
            'Conservar los alimentos es usar métodos (frío, calor, sal, humo, quitar el agua o el aire) para frenar a los hongos, virus y bacterias. Así tardan mucho más en descomponerse y siguen siendo seguros para comer.');
  }

  @override
  Widget build(BuildContext context) {
    final c = caso;
    final zati = !tratada
        ? '${c.emoji} Tenemos dos muestras iguales de ${c.alimento.toLowerCase()}. A la de la derecha le aplicaremos un método de conservación: ${c.metodo.toLowerCase()}. Presiona «Conservar».'
        : dia < 1
            ? 'Ahora adelanta los días y compara cómo cambian las dos muestras.'
            : dia < 10
                ? 'Día ${dia.round()}: la muestra sin tratamiento cambia más rápido. Sigue adelantando.'
                : '${c.emojiMetodo} ${c.explicacion} ¡La muestra conservada sigue en buen estado!';
    return marcoQ3(
      seccion: '1. ¿Qué es?',
      titulo: '¿Qué es la conservación de los alimentos?',
      color: widget.color,
      zati: zati,
      tituloPanel: 'Comparaciones (${comparados.length}/3)',
      icono: Icons.compare_arrows_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < casosConservacion.length; i++)
          GestureDetector(
            onTap: () => elegir(i),
            child: filaResultado(casosConservacion[i].emoji, '${casosConservacion[i].alimento}${i == sel ? ' 👈' : ''}',
                comparados.contains(i) ? casosConservacion[i].emojiMetodo : '?', widget.color),
          ),
        if (comparados.length >= 3)
          PreguntaQ3(
            titulo: '¿Qué es conservar un alimento?',
            opciones: const ['Hacer que dure más sin echarse a perder', 'Comerlo muy rápido', 'Ponerle colorante'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCompara(this, t), size: Size.infinite)),
      abajo: Wrap(children: [
        for (var i = 0; i < casosConservacion.length; i++)
          botonAccion('${casosConservacion[i].emoji}${comparados.contains(i) ? '✅' : ''}', i == sel ? widget.color : const Color(0xFF8D6E63), () => elegir(i)),
        if (!tratada) botonAccion('${c.emojiMetodo} Conservar', const Color(0xFF00897B), aplicar.isAnimating ? null : conservar, parpadea: true),
        if (tratada) botonAccion('⏩ +2 días', const Color(0xFF5E35B1), dias.isAnimating || dia >= 13.9 ? null : adelantar, parpadea: dia < 10),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

void _dibujarMuestra(Canvas c, String clave, Offset centro, double tam, double d) {
  switch (clave) {
    case 'fresa':
      fresa(c, centro, tam, d);
    case 'leche':
      vasoLeche(c, centro.translate(0, tam / 2), tam, d);
    case 'pan':
      panMohoso(c, centro.translate(0, tam / 2), tam, d);
    default:
      carneCruda(c, centro, tam, d);
  }
}

class _PintorCompara extends CustomPainter {
  _PintorCompara(this.s, this.t);
  final ComparaConservacionState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    cocina(c, z);
    final caso = s.caso;
    for (final (x, titulo, d, color, conservada) in [
      (152.0, 'Sin tratamiento', s.sinTratar, const Color(0xFF8D6E63), false),
      (456.0, s.tratada ? caso.metodo : 'Por conservar', s.conservada, const Color(0xFF1E88E5), true),
    ]) {
      final caja = Rect.fromCenter(center: Offset(x, 170), width: 250, height: 210);
      if (conservada && (s.tratada || s.aplicar.value > 0)) {
        final u = s.tratada ? 1.0 : s.aplicar.value;
        final fondo = switch (caso.clave) {
          'fresa' => const Color(0xFFB3E5FC),
          'leche' => const Color(0xFFE1F5FE),
          'pan' => const Color(0xFFC5CAE9),
          _ => const Color(0xFFD7CCC8),
        };
        c.drawRRect(RRect.fromRectAndRadius(caja, const Radius.circular(18)), _p(Color.lerp(Colors.white, fondo, u)!));
        if (caso.clave == 'pan' || caso.clave == 'fresa') {
          for (var k = 0; k < (u * 9).round(); k++) {
            dibujarEmoji(c, '❄️', Offset(caja.left + 14 + (k * 47 % (caja.width - 28)), caja.top + 14 + ((t * 12 + k * 31) % (caja.height - 28))), 12);
          }
        }
        if (caso.clave == 'carne') {
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, 180), width: 150 - 20 * u, height: 110 - 16 * u), const Radius.circular(18)),
              _p(const Color(0x66FFFFFF)));
        }
        if (caso.clave == 'leche' && !s.tratada) {
          for (var k = 0; k < 5; k++) {
            final h = 12 + 6 * math.sin(t * 12 + k);
            c.drawPath(
                Path()
                  ..moveTo(x - 50 + k * 25 - 6, caja.bottom - 12)
                  ..quadraticBezierTo(x - 50 + k * 25, caja.bottom - 12 - h * 2, x - 50 + k * 25 + 6, caja.bottom - 12)
                  ..close(),
                _p(const Color(0xFFFF7043)));
          }
        }
      } else {
        c.drawRRect(RRect.fromRectAndRadius(caja, const Radius.circular(18)), _p(Colors.white));
      }
      c.drawRRect(
          RRect.fromRectAndRadius(caja, const Radius.circular(18)),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4);
      textoEn(c, '${conservada && s.tratada ? '${caso.emojiMetodo} ' : ''}$titulo', Offset(x, caja.top - 2), tam: 13, color: Colors.white, fondo: color);
      _dibujarMuestra(c, caso.clave, Offset(x, 180), 110, d);
      malOlor(c, Offset(x, 98), t, (d - 0.55) * 2);
      final estado = d < 0.3 ? '😀 Fresca' : (d < 0.7 ? '😐 Cambiando' : '🤢 Echada a perder');
      textoEn(c, estado, Offset(x, caja.bottom + 16),
          tam: 12, color: Colors.white, fondo: d < 0.3 ? const Color(0xFF43A047) : (d < 0.7 ? const Color(0xFFFFA000) : const Color(0xFF6D4C41)));
    }
    textoEn(c, '📅 Día ${s.dia.round()}', const Offset(304, 22), tam: 16, color: Colors.white, fondo: const Color(0xFF5E35B1));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 2: ¿Por qué es necesario conservarlos? Una comunidad en dos situaciones
// ===========================================================================

class LugarComunidad {
  const LugarComunidad(this.id, this.nombre, this.emoji, this.pos, this.con, this.sin);
  final String id, nombre, emoji, con, sin;
  final Offset pos;
}

const lugaresComunidad = [
  LugarComunidad('mercado', 'Mercado', '🏪', Offset(84, 210), 'Los alimentos se guardan en refrigeradores y vitrinas: llegan frescos y seguros a las familias.',
      'Sin frío, la carne y la leche se echan a perder en pocas horas y llegan moscas.'),
  LugarComunidad('casa', 'Casas', '🏠', Offset(210, 170), 'Las familias guardan la comida en el refri, en frascos y en la alacena: les dura toda la semana.',
      'La comida se descompone en un día o dos; hay que comprar diario y a veces no alcanza.'),
  LugarComunidad('clinica', 'Clínica', '🏥', Offset(340, 180), 'Casi nadie se enferma del estómago porque los alimentos están en buen estado.',
      'Mucha gente se enferma del estómago por comer alimentos descompuestos.'),
  LugarComunidad('basurero', 'Basurero', '🗑️', Offset(460, 250), 'Se tira muy poca comida: casi todo se aprovecha.',
      'Se tiran montañas de comida echada a perder: se desperdicia comida y dinero.'),
  LugarComunidad('granero', 'Bodega', '🌾', Offset(548, 150), 'Guardan granos secos, chiles secos y conservas para los meses en que no hay cosecha.',
      'Cuando no hay cosecha, no hay nada guardado: la comunidad pasa hambre.'),
];

class ComunidadConservacion extends StatefulWidget {
  const ComunidadConservacion({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<ComunidadConservacion> createState() => ComunidadConservacionState();
}

class ComunidadConservacionState extends State<ComunidadConservacion> {
  bool conConservacion = true;
  int? lugar;
  final vistos = <String>{};
  int? respuesta;
  bool _fin = false;

  bool get comparado => vistos.length == lugaresComunidad.length * 2;
  bool get listo => comparado && respuesta == 0;

  void situacion(bool con) {
    HapticFeedback.selectionClick();
    setState(() {
      conConservacion = con;
      if (lugar != null) vistos.add('${lugaresComunidad[lugar!].id}:$con');
    });
  }

  void tocarLugar(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      lugar = i;
      vistos.add('${lugaresComunidad[i].id}:$conConservacion');
    });
  }

  void tocar(Offset p) {
    for (var i = 0; i < lugaresComunidad.length; i++) {
      if ((p - lugaresComunidad[i].pos).distance < 48) return tocarLugar(i);
    }
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Conservar es necesario!',
        mensaje: 'Conservar los alimentos evita enfermedades, reduce el desperdicio, ahorra dinero y permite tener comida en las temporadas sin cosecha.');
  }

  /// Indicadores de la comunidad (0..1).
  List<(String, double)> get indicadores => conConservacion
      ? const [('🍽️ Comida disponible', 0.9), ('💪 Salud', 0.9), ('🗑️ Desperdicio', 0.15), ('💰 Ahorro', 0.8)]
      : const [('🍽️ Comida disponible', 0.35), ('💪 Salud', 0.3), ('🗑️ Desperdicio', 0.9), ('💰 Ahorro', 0.2)];

  @override
  Widget build(BuildContext context) {
    final l = lugar == null ? null : lugaresComunidad[lugar!];
    final zati = l == null
        ? 'Esta comunidad se ve en dos situaciones: CON y SIN métodos de conservación. Toca cada lugar y compara las dos situaciones.'
        : '${l.emoji} ${l.nombre} (${conConservacion ? 'con' : 'sin'} conservación): ${conConservacion ? l.con : l.sin}';
    return marcoQ3(
      seccion: '2. ¿Por qué?',
      titulo: '¿Por qué es necesario conservarlos?',
      color: widget.color,
      zati: comparado && respuesta != 0 ? '¡Comparaste toda la comunidad! Responde la pregunta.' : zati,
      tituloPanel: 'Lugares comparados',
      icono: Icons.location_city_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < lugaresComunidad.length; i++)
          GestureDetector(
            onTap: () => tocarLugar(i),
            child: filaResultado(
                lugaresComunidad[i].emoji,
                lugaresComunidad[i].nombre,
                '${vistos.contains('${lugaresComunidad[i].id}:true') ? '✅' : '⬜'}${vistos.contains('${lugaresComunidad[i].id}:false') ? '❌' : '⬜'}',
                widget.color),
          ),
        const Text('✅ = con conservación · ❌ = sin conservación', style: TextStyle(fontSize: 10.5)),
        if (comparado)
          PreguntaQ3(
            titulo: '¿Por qué es necesario conservar los alimentos?',
            opciones: const ['Comida segura más tiempo y sin desperdicio', 'Para que sepan más dulces', 'No es necesario'],
            color: widget.color,
            elegida: respuesta == 0 ? 0 : null,
            onElegir: (i) => setState(() => respuesta = i),
          ),
      ]),
      centro: GestureDetector(
        onTapUp: (d) => tocar(d.localPosition),
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorComunidad(this, t), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        botonAccion('✅ Con conservación', conConservacion ? const Color(0xFF2E7D32) : const Color(0xFF9E9E9E), () => situacion(true)),
        botonAccion('❌ Sin conservación', !conConservacion ? const Color(0xFFC62828) : const Color(0xFF9E9E9E), () => situacion(false),
            parpadea: lugar != null && !vistos.contains('${lugaresComunidad[lugar!].id}:false')),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorComunidad extends CustomPainter {
  _PintorComunidad(this.s, this.t);
  final ComunidadConservacionState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    final con = s.conConservacion;
    c.drawRect(Rect.fromLTWH(0, 0, z.width, 190), _p(con ? const Color(0xFF81D4FA) : const Color(0xFFB0BEC5)));
    c.drawRect(Rect.fromLTWH(0, 190, z.width, z.height - 190), _p(con ? const Color(0xFF9CCC65) : const Color(0xFFBCAAA4)));
    c.drawCircle(const Offset(560, 44), 24, _p(const Color(0xFFFFD54F)));
    // Camino
    c.drawPath(
        Path()
          ..moveTo(0, 290)
          ..quadraticBezierTo(300, 240, 608, 300),
        Paint()
          ..color = const Color(0xFFD7CCC8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 26);
    for (var i = 0; i < lugaresComunidad.length; i++) {
      final l = lugaresComunidad[i];
      final p = l.pos;
      switch (l.id) {
        case 'mercado':
          c.drawRect(Rect.fromCenter(center: p, width: 110, height: 60), _p(const Color(0xFFFFE0B2)));
          for (var k = 0; k < 5; k++) {
            c.drawRect(Rect.fromLTWH(p.dx - 55 + k * 22, p.dy - 50, 22, 18), _p(k.isEven ? const Color(0xFFE53935) : Colors.white));
          }
          dibujarEmoji(c, con ? '🧊' : '🥩', p.translate(-22, 6), 22);
          dibujarEmoji(c, con ? '🥛' : '🪰', p.translate(22, 6), 22);
        case 'casa':
          c.drawRect(Rect.fromCenter(center: p.translate(0, 10), width: 90, height: 70), _p(const Color(0xFFFFF3E0)));
          c.drawPath(
              Path()
                ..moveTo(p.dx - 55, p.dy - 24)
                ..lineTo(p.dx, p.dy - 64)
                ..lineTo(p.dx + 55, p.dy - 24)
                ..close(),
              _p(const Color(0xFF8D6E63)));
          dibujarEmoji(c, con ? '🫙' : '🍞', p.translate(-18, 14), 20);
          if (!con) moho(c, Rect.fromCenter(center: p.translate(-18, 14), width: 24, height: 24), 1, n: 3);
          dibujarEmoji(c, con ? '😀' : '😟', p.translate(20, 14), 22);
        case 'clinica':
          c.drawRect(Rect.fromCenter(center: p, width: 90, height: 80), _p(Colors.white));
          c.drawRect(Rect.fromCenter(center: p.translate(0, -20), width: 26, height: 8), _p(const Color(0xFFE53935)));
          c.drawRect(Rect.fromCenter(center: p.translate(0, -20), width: 8, height: 26), _p(const Color(0xFFE53935)));
          for (var k = 0; k < (con ? 1 : 4); k++) {
            dibujarEmoji(c, con ? '🙂' : '🤢', p.translate(-40 + k * 26.0, 58), 20);
          }
        case 'basurero':
          final alto = con ? 14.0 : 50.0;
          c.drawPath(
              Path()
                ..moveTo(p.dx - 50, p.dy + 20)
                ..quadraticBezierTo(p.dx, p.dy + 20 - alto * 2, p.dx + 50, p.dy + 20)
                ..close(),
              _p(const Color(0xFF6D4C41)));
          if (!con) {
            for (var k = 0; k < 5; k++) {
              dibujarEmoji(c, ['🍌', '🍞', '🍎', '🥛', '🐟'][k], p.translate(-36 + k * 18.0, -10 + (k % 2) * 10), 16);
            }
            for (var k = 0; k < 4; k++) {
              final a = t * 3 + k * 1.6;
              dibujarEmoji(c, '🪰', p.translate(math.cos(a) * 40, -40 + math.sin(a * 1.3) * 14), 12);
            }
            malOlor(c, p.translate(0, -50), t, 1);
          }
        case 'granero':
          c.drawRect(Rect.fromCenter(center: p.translate(0, 10), width: 70, height: 80), _p(const Color(0xFFD84315)));
          c.drawPath(
              Path()
                ..moveTo(p.dx - 44, p.dy - 30)
                ..lineTo(p.dx, p.dy - 62)
                ..lineTo(p.dx + 44, p.dy - 30)
                ..close(),
              _p(const Color(0xFF6D4C41)));
          if (con) {
            for (var k = 0; k < 4; k++) {
              dibujarEmoji(c, '🌶️', p.translate(-24 + k * 16.0, -14), 14);
            }
            dibujarEmoji(c, '🌽', p.translate(-12, 22), 18);
            dibujarEmoji(c, '🫙', p.translate(14, 22), 18);
          } else {
            textoEn(c, 'vacía', p.translate(0, 14), tam: 11, color: Colors.white);
          }
      }
      final visto = s.vistos.contains('${l.id}:$con');
      textoEn(c, '${visto ? '✅ ' : ''}${l.nombre}', p.translate(0, l.id == 'clinica' ? -58 : 46),
          tam: 11.5, color: Colors.white, fondo: s.lugar == i ? const Color(0xFF1E88E5) : const Color(0xCC37474F));
    }
    // Indicadores
    final ind = s.indicadores;
    for (var k = 0; k < ind.length; k++) {
      final r = Rect.fromLTWH(8 + k * 150.0, 8, 140, 30);
      c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(10)), _p(const Color(0xDDFFFFFF)));
      textoEn(c, ind[k].$1, Offset(r.center.dx, r.top + 9), tam: 10, color: const Color(0xFF37474F));
      final malo = ind[k].$1.contains('Desperdicio') ? ind[k].$2 > 0.5 : ind[k].$2 < 0.5;
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(r.left + 8, r.bottom - 10, (r.width - 16) * ind[k].$2, 6), const Radius.circular(3)),
          _p(malo ? const Color(0xFFE53935) : const Color(0xFF43A047)));
    }
    textoEn(c, con ? '✅ CON conservación' : '❌ SIN conservación', const Offset(304, 330),
        tam: 14, color: Colors.white, fondo: con ? const Color(0xFF2E7D32) : const Color(0xFFC62828));
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Paso 5: Técnicas de los pueblos y las culturas
// ===========================================================================

class TecnicaCultura {
  const TecnicaCultura(this.id, this.emoji, this.nombre, this.donde, this.como, this.principio, this.opciones, this.pos);
  final String id, emoji, nombre, donde, como, principio;
  final List<String> opciones;
  final Offset pos;
}

const tecnicasCulturas = [
  TecnicaCultura(
      'nixtamal',
      '🌽',
      'Nixtamalización',
      'Pueblos de Mesoamérica (México)',
      'Se cuece el maíz con agua y cal. Así se hace la masa de las tortillas: el maíz se ablanda, es más nutritivo y la masa dura más.',
      'Cocción con cal',
      ['Cocción con cal', 'Frío', 'Microbios buenos'],
      Offset(150, 140)),
  TecnicaCultura('cecina', '🥩', 'Cecina y charqui', 'México y los Andes', 'La carne se corta en tiras delgadas, se sala y se seca al sol.', 'Sal y secado',
      ['Sal y secado', 'Calor y humo', 'Frío'], Offset(178, 200)),
  TecnicaCultura(
      'chuno',
      '🥔',
      'Chuño',
      'Pueblos andinos (Perú y Bolivia)',
      'Las papas se congelan en las noches frías, se secan al sol y se pisan para sacarles el agua. ¡Duran años!',
      'Helada y secado',
      ['Helada y secado', 'Cocción con cal', 'Microbios buenos'],
      Offset(200, 262)),
  TecnicaCultura(
      'ahumado',
      '🐟',
      'Ahumado',
      'Pueblos de las costas del norte',
      'El pescado o la carne se cuelgan sobre el humo de la leña: el calor los seca y el humo frena a los microorganismos.',
      'Calor y humo',
      ['Calor y humo', 'Sal y secado', 'Helada y secado'],
      Offset(110, 70)),
  TecnicaCultura(
      'fermentado',
      '🥬',
      'Fermentación',
      'Corea (kimchi) y México (pozol, tesgüino)',
      'Microorganismos buenos transforman el alimento y producen ácido: así los microorganismos dañinos no pueden crecer.',
      'Microbios buenos',
      ['Microbios buenos', 'Calor y humo', 'Cocción con cal'],
      Offset(500, 110)),
  TecnicaCultura(
      'barbacoa',
      '🔥',
      'Horno de tierra',
      'México (barbacoa) y Polinesia',
      'La carne se envuelve en hojas y se cocina muchas horas en un hoyo con piedras calientes. Bien cocida dura más y es segura.',
      'Cocción lenta',
      ['Cocción lenta', 'Frío', 'Sal y secado'],
      Offset(560, 240)),
];

class TecnicasCulturas extends StatefulWidget {
  const TecnicasCulturas({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<TecnicasCulturas> createState() => TecnicasCulturasState();
}

class TecnicasCulturasState extends State<TecnicasCulturas> {
  int? sel;
  final resueltas = <int>{};
  String? pista;
  bool _fin = false;

  bool get listo => resueltas.length == tecnicasCulturas.length;

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      pista = null;
    });
  }

  void tocar(Offset p) {
    for (var i = 0; i < tecnicasCulturas.length; i++) {
      if ((p - tecnicasCulturas[i].pos).distance < 30) return elegir(i);
    }
  }

  void responder(String r) {
    final s = sel;
    if (s == null) return;
    final t = tecnicasCulturas[s];
    if (r == t.principio) {
      HapticFeedback.mediumImpact();
      setState(() {
        resueltas.add(s);
        pista = null;
      });
    } else {
      setState(() => pista = '🤔 Vuelve a leer cómo lo hacen: ${t.como}');
    }
  }

  void terminar() {
    if (_fin) return;
    _fin = true;
    terminarPaso(context,
        actividad: widget.actividad,
        estrellas: 3,
        titulo: '¡Sabiduría de los pueblos!',
        mensaje:
            'Desde hace miles de años los pueblos cocinan y conservan sus alimentos con calor, sal, sol, humo, heladas o microorganismos buenos: ¡ciencia que pasa de generación en generación!');
  }

  @override
  Widget build(BuildContext context) {
    final s = sel;
    final t = s == null ? null : tecnicasCulturas[s];
    return marcoQ3(
      seccion: '5. Culturas',
      titulo: 'Técnicas de los pueblos y las culturas',
      color: widget.color,
      zati: pista ??
          (t == null
              ? 'Muchos pueblos inventaron formas de cocinar y conservar sus alimentos. Toca cada 📍 del mapa para conocerlas.'
              : resueltas.contains(s)
                  ? '✅ ${t.nombre} (${t.donde}): ${t.principio.toLowerCase()}. ¡Elige otra técnica en el mapa!'
                  : '${t.emoji} ${t.nombre} · ${t.donde}. ${t.como} ¿Qué la hace funcionar?'),
      altoZati: 196,
      tituloPanel: 'Técnicas (${resueltas.length}/6)',
      icono: Icons.public_rounded,
      panel: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < tecnicasCulturas.length; i++)
          GestureDetector(
            onTap: () => elegir(i),
            child: filaResultado(tecnicasCulturas[i].emoji, tecnicasCulturas[i].nombre, resueltas.contains(i) ? '✅' : '?', widget.color),
          ),
      ]),
      centro: GestureDetector(
        onTapUp: (d) => tocar(d.localPosition),
        child: Reloj(builder: (_, tt) => CustomPaint(painter: _PintorCulturas(this, tt), size: Size.infinite)),
      ),
      abajo: Wrap(children: [
        if (t != null && !resueltas.contains(s))
          for (final o in [...t.opciones]..sort()) botonAccion(o, const Color(0xFF5E35B1), () => responder(o)),
        if (t == null || resueltas.contains(s))
          for (var i = 0; i < tecnicasCulturas.length; i++)
            if (!resueltas.contains(i)) botonAccion('📍 ${tecnicasCulturas[i].nombre}', widget.color, () => elegir(i)),
      ]),
      alTerminar: listo ? terminar : null,
    );
  }
}

class _PintorCulturas extends CustomPainter {
  _PintorCulturas(this.s, this.t);
  final TecnicasCulturasState s;
  final double t;
  @override
  void paint(Canvas c, Size z) {
    c.drawRect(Offset.zero & z, _p(const Color(0xFF4FC3F7)));
    final tierra = _p(const Color(0xFFA5D6A7));
    // Continentes estilizados
    c.drawPath(
        Path()
          ..moveTo(60, 40)
          ..quadraticBezierTo(170, 20, 220, 70)
          ..quadraticBezierTo(200, 130, 160, 160)
          ..quadraticBezierTo(140, 180, 175, 190)
          ..quadraticBezierTo(240, 210, 230, 260)
          ..quadraticBezierTo(210, 330, 195, 330)
          ..quadraticBezierTo(170, 280, 165, 230)
          ..quadraticBezierTo(120, 170, 90, 130)
          ..quadraticBezierTo(40, 90, 60, 40)
          ..close(),
        tierra);
    c.drawPath(
        Path()
          ..moveTo(300, 50)
          ..quadraticBezierTo(420, 20, 540, 60)
          ..quadraticBezierTo(560, 120, 510, 150)
          ..quadraticBezierTo(440, 160, 400, 150)
          ..quadraticBezierTo(380, 200, 400, 250)
          ..quadraticBezierTo(370, 320, 340, 290)
          ..quadraticBezierTo(300, 220, 310, 160)
          ..quadraticBezierTo(280, 110, 300, 50)
          ..close(),
        tierra);
    c.drawOval(const Rect.fromLTWH(500, 250, 70, 40), tierra);
    for (var k = 0; k < 6; k++) {
      c.drawCircle(Offset(470 + k * 22.0, 220 + (k % 2) * 10), 4, tierra);
    }
    for (var i = 0; i < tecnicasCulturas.length; i++) {
      final tc = tecnicasCulturas[i];
      final hecho = s.resueltas.contains(i);
      final elegido = s.sel == i;
      final salto = elegido ? math.sin(t * 6).abs() * 6 : 0.0;
      c.drawCircle(tc.pos.translate(0, -salto), elegido ? 24 : 18, _p(hecho ? const Color(0xFF43A047) : (elegido ? const Color(0xFFFFB300) : Colors.white)));
      dibujarEmoji(c, tc.emoji, tc.pos.translate(0, -salto), elegido ? 26 : 20);
      textoEn(c, tc.nombre, tc.pos.translate(0, 30), tam: 10, color: Colors.white, fondo: const Color(0xCC37474F));
    }
    // Animación de la técnica elegida
    final sel = s.sel;
    if (sel != null) {
      final tc = tecnicasCulturas[sel];
      const r = Rect.fromLTWH(232, 196, 196, 146);
      c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(16)), _p(const Color(0xF2FFFDE7)));
      textoEn(c, '${tc.emoji} ${tc.nombre}', Offset(r.center.dx, r.top + 14), tam: 12, color: Colors.white, fondo: const Color(0xFF5E35B1));
      final ce = r.center.translate(0, 14);
      switch (tc.id) {
        case 'nixtamal':
          c.drawOval(Rect.fromCenter(center: ce.translate(0, 20), width: 120, height: 40), _p(const Color(0xFF795548)));
          for (var k = 0; k < 10; k++) {
            c.drawCircle(ce.translate(-40 + k * 9.0, 12 + math.sin(t * 4 + k) * 3), 5, _p(const Color(0xFFFFD54F)));
          }
          for (var k = 0; k < 3; k++) {
            c.drawCircle(ce.translate(-30 + k * 30.0, -20 - (t * 20 + k * 10) % 30), 7, _p(const Color(0x88FFFFFF)));
          }
          textoEn(c, '+ cal', ce.translate(44, -24), tam: 11, color: const Color(0xFF5D4037), fondo: Colors.white);
        case 'cecina':
        case 'chuno':
          dibujarEmoji(c, '☀️', ce.translate(60, -34), 28);
          c.drawLine(
              ce.translate(-80, -20),
              ce.translate(40, -20),
              Paint()
                ..color = const Color(0xFF5D4037)
                ..strokeWidth = 3);
          for (var k = 0; k < 4; k++) {
            if (tc.id == 'cecina') {
              c.drawRect(Rect.fromLTWH(ce.dx - 70 + k * 28, ce.dy - 18, 14, 40 - math.sin(t + k).abs() * 6), _p(const Color(0xFFB71C1C)));
            } else {
              c.drawOval(Rect.fromCenter(center: ce.translate(-56 + k * 28.0, 22), width: 24 - (t % 4) * 2, height: 18 - (t % 4)), _p(const Color(0xFFBDBDBD)));
              dibujarEmoji(c, '❄️', ce.translate(-56 + k * 28.0, 0), 10);
            }
          }
          for (var k = 0; k < 4; k++) {
            c.drawCircle(ce.translate(-60 + k * 30.0, 30 + ((t * 30 + k * 9) % 20)), 3, _p(const Color(0xFF29B6F6)));
          }
        case 'ahumado':
          for (var k = 0; k < 3; k++) {
            dibujarEmoji(c, '🐟', ce.translate(-40 + k * 40.0, -18), 24);
          }
          for (var k = 0; k < 6; k++) {
            final f = (t * 0.6 + k / 6) % 1;
            c.drawCircle(ce.translate(-50 + k * 20.0 + math.sin(t * 2 + k) * 6, 40 - f * 70), 8 + f * 6, _p(Color.fromRGBO(120, 120, 120, 0.5 * (1 - f))));
          }
          dibujarEmoji(c, '🔥', ce.translate(0, 44), 22);
        case 'fermentado':
          c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: ce.translate(0, 10), width: 80, height: 90), const Radius.circular(14)),
              _p(const Color(0x88B2EBF2)));
          dibujarEmoji(c, '🥬', ce.translate(0, 14), 34);
          for (var k = 0; k < 6; k++) {
            c.drawCircle(ce.translate(-26 + k * 10.0, 50 - ((t * 25 + k * 11) % 80)), 3, _p(Colors.white));
          }
        case 'barbacoa':
          c.drawPath(
              Path()
                ..moveTo(ce.dx - 80, ce.dy - 10)
                ..lineTo(ce.dx - 60, ce.dy + 50)
                ..lineTo(ce.dx + 60, ce.dy + 50)
                ..lineTo(ce.dx + 80, ce.dy - 10)
                ..close(),
              _p(const Color(0xFF6D4C41)));
          for (var k = 0; k < 6; k++) {
            c.drawCircle(
                ce.translate(-50 + k * 20.0, 38), 9, _p(Color.lerp(const Color(0xFF616161), const Color(0xFFFF5722), 0.5 + 0.5 * math.sin(t * 3 + k))!));
          }
          c.drawOval(Rect.fromCenter(center: ce.translate(0, 12), width: 90, height: 34), _p(const Color(0xFF66BB6A)));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter o) => true;
}

// ===========================================================================
// Mini misión: crucigrama de la conservación
// ===========================================================================

class PalabraCruci {
  const PalabraCruci(this.palabra, this.fila, this.columna, this.vertical, this.pista);
  final String palabra, pista;
  final int fila, columna;
  final bool vertical;
  Iterable<(int, int)> get celdas sync* {
    for (var i = 0; i < palabra.length; i++) {
      yield vertical ? (fila + i, columna) : (fila, columna + i);
    }
  }
}

const palabrasCrucigrama = [
  PalabraCruci('CONSERVACION', 3, 0, false, 'Usar métodos para que los alimentos no se echen a perder.'),
  PalabraCruci('FRIO', 0, 1, true, 'El refrigerador usa el ___ para frenar a los microorganismos.'),
  PalabraCruci('SAL', 3, 3, true, 'Con ella se hacen la cecina y el pescado salado.'),
  PalabraCruci('VACIO', 3, 6, true, 'Envasado al ___: se saca el aire del empaque.'),
  PalabraCruci('SECAR', 1, 8, true, 'Quitarle el agua al sol, como a los chiles.'),
  PalabraCruci('CONGELAR', 1, 11, true, 'Guardar a −18 °C para que el agua se vuelva hielo.'),
];

class FaseCrucigrama extends StatefulWidget {
  const FaseCrucigrama({super.key, required this.onCompleto, required this.color, this.palabras = palabrasCrucigrama, this.filas = 9, this.columnas = 12});
  final ValueChanged<int> onCompleto;
  final Color color;
  final List<PalabraCruci> palabras;
  final int filas, columnas;
  @override
  State<FaseCrucigrama> createState() => FaseCrucigramaState();
}

class FaseCrucigramaState extends State<FaseCrucigrama> {
  late final Map<(int, int), String> solucion = {
    for (final p in widget.palabras)
      for (final (i, celda) in p.celdas.indexed) celda: p.palabra[i],
  };
  final escritas = <(int, int), String>{};
  int sel = 0, errores = 0;
  (int, int)? fallo;

  bool palabraLista(int i) => widget.palabras[i].celdas.every(escritas.containsKey);
  bool get completo => solucion.keys.every(escritas.containsKey);

  void elegir(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      fallo = null;
    });
  }

  void tocarCelda(int f, int c) {
    for (var i = 0; i < widget.palabras.length; i++) {
      if (i != sel && widget.palabras[i].celdas.contains((f, c)) && !palabraLista(i)) return elegir(i);
    }
    for (var i = 0; i < widget.palabras.length; i++) {
      if (widget.palabras[i].celdas.contains((f, c))) return elegir(i);
    }
  }

  void letra(String l) {
    if (completo || palabraLista(sel)) return;
    final celda = widget.palabras[sel].celdas.firstWhere((c) => !escritas.containsKey(c));
    if (solucion[celda] == l) {
      HapticFeedback.selectionClick();
      setState(() {
        escritas[celda] = l;
        fallo = null;
        if (palabraLista(sel)) {
          final sig = List.generate(widget.palabras.length, (i) => i).where((i) => !palabraLista(i));
          if (sig.isNotEmpty) sel = sig.first;
        }
      });
    } else {
      HapticFeedback.heavyImpact();
      setState(() {
        errores++;
        fallo = celda;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const lado = 27.0;
    final seleccion = widget.palabras[sel].celdas.toSet();
    final siguiente = palabraLista(sel) ? null : widget.palabras[sel].celdas.firstWhere((c) => !escritas.containsKey(c));
    return Positioned(
      left: 244,
      top: 60,
      width: 610,
      height: 410,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.color, width: 4)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: widget.columnas * lado,
            child: Column(children: [
              SizedBox(
                height: widget.filas * lado,
                child: Stack(children: [
                  for (final MapEntry(key: (f, c)) in solucion.entries)
                    Positioned(
                      left: c * lado,
                      top: f * lado,
                      width: lado - 1,
                      height: lado - 1,
                      child: GestureDetector(
                        onTap: () => tocarCelda(f, c),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: fallo == (f, c)
                                ? const Color(0xFFFFCDD2)
                                : siguiente == (f, c)
                                    ? const Color(0xFFFFEB3B)
                                    : seleccion.contains((f, c))
                                        ? aclarar(widget.color, 0.6)
                                        : const Color(0xFFF5F5F5),
                            border: Border.all(color: Colors.black54),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(escritas[(f, c)] ?? '', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
                        ),
                      ),
                    ),
                  for (final (i, p) in widget.palabras.indexed)
                    Positioned(
                      left: p.columna * lado + 1,
                      top: p.fila * lado,
                      child: IgnorePointer(child: Text('${i + 1}', style: const TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: Color(0xFF1565C0)))),
                    ),
                ]),
              ),
              const SizedBox(height: 4),
              Wrap(spacing: 3, runSpacing: 3, children: [
                for (final l in 'ABCDEFGHIJKLMNÑOPQRSTUVWXYZ'.split(''))
                  GestureDetector(
                    onTap: () => letra(l),
                    child: Container(
                      width: 33,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: aclarar(widget.color, 0.8), borderRadius: BorderRadius.circular(7)),
                      child: Text(l, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
                    ),
                  ),
              ]),
            ]),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('Pistas', style: TextStyle(fontWeight: FontWeight.w900, color: oscurecer(widget.color, 0.25))),
                    for (var i = 0; i < widget.palabras.length; i++)
                      GestureDetector(
                        onTap: () => elegir(i),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 3),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(color: i == sel ? aclarar(widget.color, 0.7) : null, borderRadius: BorderRadius.circular(6)),
                          child: Text('${palabraLista(i) ? '✅' : '${i + 1}.'} ${widget.palabras[i].vertical ? '⬇' : '➡'} ${widget.palabras[i].pista}',
                              style: TextStyle(fontSize: 11, height: 1.15, fontWeight: i == sel ? FontWeight.w900 : FontWeight.w600)),
                        ),
                      ),
                    if (fallo != null)
                      Text('🤔 Esa letra no va ahí. Lee la pista otra vez.',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: ColoresJuego.incorrecto)),
                  ]),
                ),
              ),
              if (completo)
                BotonJuego(
                    texto: 'Continuar', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: () => widget.onCompleto(errores ~/ 3)),
            ]),
          ),
        ]),
      ),
    );
  }
}
