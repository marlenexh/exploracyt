import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 5 · Misión 3: problemas ambientales, pérdida de biodiversidad,
/// efecto invernadero y cambio climático.

// ===========================================================================
// Simulación: el efecto invernadero
// ===========================================================================

/// (fuente de gases, emoji, cuánto aumenta)
const fuentesGases = [
  ('Autos', '🚗', 0.15),
  ('Fábricas', '🏭', 0.15),
  ('Quemar basura', '🔥', 0.1),
  ('Talar bosques', '🪓', 0.1),
];

class SimInvernadero extends StatefulWidget {
  const SimInvernadero({super.key, required this.actividad, this.color = const Color(0xFF3949AB)});
  final String actividad;
  final Color color;
  @override
  State<SimInvernadero> createState() => SimInvernaderoState();
}

class SimInvernaderoState extends State<SimInvernadero> {
  bool atmosfera = true;
  bool probadoSinAtmosfera = false;
  final fuentes = <int>{};

  /// 0 = gases naturales; 1 = muchísimos gases.
  double get gases => atmosfera ? fuentes.fold(0.0, (a, i) => a + fuentesGases[i].$3) / 0.5 : 0;
  int get temperatura => !atmosfera ? -18 : (15 + (gases * 4).round());
  bool get listo => probadoSinAtmosfera && fuentes.length == fuentesGases.length;

  void cambiarAtmosfera(bool v) => setState(() {
        atmosfera = v;
        if (!v) probadoSinAtmosfera = true;
      });

  void fuente(int i) => setState(() => fuentes.contains(i) ? fuentes.remove(i) : fuentes.add(i));

  @override
  Widget build(BuildContext context) {
    final texto = !atmosfera
        ? 'Sin atmósfera, el calor del Sol se escapa: la Tierra estaría a −18 °C y casi no habría vida. ¡El efecto invernadero natural nos ayuda!'
        : fuentes.isEmpty
            ? 'La atmósfera guarda un poco del calor del Sol, como una cobija: la Tierra está a unos 15 °C. Prueba quitar la atmósfera y agrega fuentes de gases.'
            : 'Los gases de autos, fábricas, basura quemada y bosques talados atrapan demasiado calor: el planeta se calienta (cambio climático).';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'El efecto invernadero', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 420,
          height: 356,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorInvernadero(atmosfera, gases, temperatura, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 668,
          top: 60,
          width: 186,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Expanded(child: Text('Atmósfera', style: TextStyle(fontWeight: FontWeight.w900))),
                Parpadeo(activo: !probadoSinAtmosfera, child: Switch(value: atmosfera, onChanged: cambiarAtmosfera)),
              ]),
              const Divider(),
              const Text('Fuentes de gases', style: TextStyle(fontWeight: FontWeight.w900)),
              for (var i = 0; i < fuentesGases.length; i++)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Parpadeo(
                    activo: !fuentes.contains(i) && atmosfera,
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: atmosfera ? () => fuente(i) : null,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: fuentes.contains(i) ? const Color(0xFFFFCDD2) : const Color(0xFFE8EAF6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(children: [
                          Emoji(fuentesGases[i].$2, tam: 20),
                          const SizedBox(width: 4),
                          Expanded(child: Text(fuentesGases[i].$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5))),
                        ]),
                      ),
                    ),
                  ),
                ),
              const Spacer(),
              Text('🌡️ ${temperatura > 0 ? '+' : ''}$temperatura °C',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: temperatura > 17 ? const Color(0xFFE53935) : const Color(0xFF1E88E5))),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(
                  accion: AccionControl.tocar, extra: 'el interruptor de la atmósfera y cada fuente de gases.', color: widget.color, tam: 12)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Entiendes el efecto invernadero!',
                mensaje:
                    'Es natural y permite la vida; pero el exceso de gases contamina el aire y causa el cambio climático: olas de calor, sequías y huracanes más fuertes.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorInvernadero extends CustomPainter {
  _PintorInvernadero(this.atmosfera, this.gases, this.temp, this.t);
  final bool atmosfera;
  final double gases, t;
  final int temp;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF0D1B3E));
    for (var i = 0; i < 25; i++) {
      c.drawCircle(Offset((i * 73.0) % s.width, (i * 41.0) % (s.height * 0.4)), 1.3, Paint()..color = Colors.white70);
    }
    final sol = Offset(s.width * 0.12, s.height * 0.12);
    c.drawCircle(sol, 30, Paint()..color = const Color(0xFFFFD54F));
    final tierra = Offset(s.width * 0.55, s.height * 0.72);
    final radio = s.width * 0.28;
    if (atmosfera) {
      c.drawCircle(tierra, radio + 30, Paint()..color = Color.lerp(const Color(0x334FC3F7), const Color(0x99FF7043), gases.clamp(0, 1))!);
    }
    final caliente = ((temp - 15) / 4).clamp(0.0, 1.0);
    c.drawCircle(tierra, radio, Paint()..color = temp < 0 ? const Color(0xFFE3F2FD) : Color.lerp(const Color(0xFF43A047), const Color(0xFFD7A86E), caliente)!);
    c.drawCircle(
        tierra + Offset(-radio * 0.3, -radio * 0.2), radio * 0.3, Paint()..color = Color.lerp(const Color(0xFF1E88E5), const Color(0xFF90CAF9), caliente)!);
    // Rayos del Sol que llegan y calor que rebota
    for (var i = 0; i < 4; i++) {
      final k = (t * 0.5 + i / 4) % 1;
      final llega = Offset.lerp(sol, tierra + Offset(-radio * 0.5 + i * 25.0, -radio * 0.8), k)!;
      c.drawCircle(llega, 4, Paint()..color = const Color(0xFFFFEB3B));
      final sale = tierra + Offset(-radio * 0.2 + i * 30.0, -radio) + Offset(0, -k * 110);
      final atrapado = atmosfera && k > 0.3 && i < (1 + gases * 3).round();
      final pos = atrapado ? tierra + Offset(-radio * 0.2 + i * 30.0, -radio - 20 + math.sin(t * 4 + i) * 8) : sale;
      c.drawCircle(pos, 4, Paint()..color = const Color(0xFFFF7043));
    }
    if (temp > 17) {
      dibujarEmoji(c, '🌀', Offset(s.width * 0.85, s.height * 0.35), 30);
      dibujarEmoji(c, '🧊', Offset(s.width * 0.2, s.height * 0.5), 22 * (1 - caliente) + 8);
    }
    textoEn(c, atmosfera ? 'Atmósfera' : 'Sin atmósfera', Offset(s.width * 0.55, s.height * 0.35),
        tam: 12, color: Colors.white, fondo: const Color(0x88000000));
  }

  @override
  bool shouldRepaint(_PintorInvernadero old) => true;
}

// ===========================================================================
// Laboratorio: investiga los problemas ambientales de tu comunidad
// ===========================================================================

class ProblemaComunidad {
  const ProblemaComunidad(this.emoji, this.lugar, this.pos, this.problema, this.causa, this.consecuencia, this.distractores);
  final String emoji, lugar, problema, causa, consecuencia;
  final Offset pos;
  final List<String> distractores;
}

const problemasComunidad = [
  ProblemaComunidad('🗑️', 'El río', Offset(0.3, 0.75), 'Basura y aguas sucias en el río', 'Se tiran desechos y drenaje al río',
      'Se enferman peces, aves y personas que usan esa agua', ['El agua se vuelve más limpia']),
  ProblemaComunidad('🏭', 'La fábrica', Offset(0.75, 0.25), 'Humo que contamina el aire', 'Quema de combustibles sin filtros',
      'Tos, asma y más gases de efecto invernadero', ['Hay más oxígeno']),
  ProblemaComunidad('🪓', 'El cerro', Offset(0.15, 0.25), 'Tala del bosque', 'Se cortan árboles para sembrar o construir',
      'Los animales pierden su hogar y hay deslaves', ['Llueve más en el pueblo']),
  ProblemaComunidad('🔥', 'El terreno baldío', Offset(0.55, 0.55), 'Quema de basura', 'No hay recolección ni separación de residuos',
      'Humo tóxico que daña los pulmones', ['La basura se vuelve abono']),
  ProblemaComunidad('🧪', 'El campo', Offset(0.85, 0.7), 'Muchos plaguicidas en los cultivos', 'Se usan químicos para matar insectos',
      'Mueren abejas y se contamina el suelo y el agua', ['Hay más mariposas']),
  ProblemaComunidad('🚰', 'La calle', Offset(0.5, 0.85), 'Fugas y desperdicio de agua', 'Tuberías rotas y llaves abiertas',
      'Falta agua para las familias y la naturaleza', ['Los pozos se llenan']),
];

class LabComunidad extends StatefulWidget {
  const LabComunidad({super.key, required this.actividad, this.color = const Color(0xFF3949AB)});
  final String actividad;
  final Color color;
  @override
  State<LabComunidad> createState() => LabComunidadState();
}

class LabComunidadState extends State<LabComunidad> {
  int? sel;
  final registrados = <int>{};
  int errores = 0;
  String? aviso;

  bool get listo => registrados.length == problemasComunidad.length;

  void investigar(int i) => setState(() {
        sel = i;
        aviso = null;
      });

  void elegirConsecuencia(String c) {
    final p = problemasComunidad[sel!];
    setState(() {
      if (c == p.consecuencia) {
        HapticFeedback.mediumImpact();
        registrados.add(sel!);
        aviso = '✅ Registrado: ${p.problema}.';
        sel = null;
      } else {
        HapticFeedback.heavyImpact();
        errores++;
        aviso = '🤔 Piensa en cómo afecta a la salud de las personas y de la naturaleza.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = sel == null ? null : problemasComunidad[sel!];
    final opciones = p == null ? <String>[] : ([p.consecuencia, ...p.distractores]..sort());
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Investiga tu comunidad', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: listo
                ? 'Investigaste ${problemasComunidad.length} problemas. La salud ambiental depende de un agua, un aire y un suelo limpios: ¡y eso afecta nuestra salud!'
                : (aviso ?? 'Recorre la comunidad. Toca cada lugar con un problema, descubre su causa y elige su consecuencia.'),
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 186,
            tamLetra: 13.5,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 356,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LayoutBuilder(
              builder: (_, cons) => Stack(children: [
                Positioned.fill(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorComunidad(registrados, t)))),
                for (var i = 0; i < problemasComunidad.length; i++)
                  Positioned(
                    left: problemasComunidad[i].pos.dx * cons.maxWidth - 30,
                    top: problemasComunidad[i].pos.dy * cons.maxHeight - 30,
                    child: Rebote(
                      onTap: registrados.contains(i) ? null : () => investigar(i),
                      child: Parpadeo(
                        activo: !registrados.contains(i),
                        periodo: const Duration(milliseconds: 1300),
                        child: Column(children: [
                          Emoji(registrados.contains(i) ? '✅' : problemasComunidad[i].emoji, tam: 30),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(color: const Color(0xAA000000), borderRadius: BorderRadius.circular(6)),
                            child: Text(problemasComunidad[i].lugar, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                          ),
                        ]),
                      ),
                    ),
                  ),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: p == null
                ? SingleChildScrollView(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('📋 Mi bitácora (${registrados.length}/${problemasComunidad.length})', style: const TextStyle(fontWeight: FontWeight.w900)),
                      for (final i in registrados)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text('${problemasComunidad[i].emoji} ${problemasComunidad[i].problema}',
                              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                        ),
                    ]),
                  )
                : SingleChildScrollView(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Text('${p.emoji} ${p.problema}', style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text('Causa: ${p.causa}', style: const TextStyle(fontSize: 12.5)),
                      const SizedBox(height: 6),
                      const Text('¿Qué consecuencia tiene?', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5)),
                      for (final o in opciones)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: OutlinedButton(onPressed: () => elegirConsecuencia(o), child: Text(o, style: const TextStyle(fontSize: 12))),
                        ),
                    ]),
                  ),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250, top: 428, child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada lugar con un problema.', color: widget.color, tam: 12.5)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 2 ? 2 : 1),
                titulo: '¡Investigación completa!',
                mensaje: 'Los problemas ambientales tienen causas humanas y afectan la salud de las personas, la biodiversidad y los ecosistemas.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorComunidad extends CustomPainter {
  _PintorComunidad(this.resueltos, this.t);
  final Set<int> resueltos;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFC5E1A5));
    // Río
    c.drawPath(
        Path()
          ..moveTo(0, s.height * 0.65)
          ..quadraticBezierTo(s.width * 0.4, s.height * 0.55, s.width * 0.45, s.height * 0.95),
        Paint()
          ..color = resueltos.contains(0) ? const Color(0xFF29B6F6) : const Color(0xFF6D8B74)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 22);
    // Calles
    c.drawRect(Rect.fromLTWH(0, s.height * 0.45, s.width, 14), Paint()..color = const Color(0xFFBDBDBD));
    c.drawRect(Rect.fromLTWH(s.width * 0.62, 0, 14, s.height), Paint()..color = const Color(0xFFBDBDBD));
    for (var i = 0; i < 5; i++) {
      dibujarEmoji(c, '🏡', Offset(s.width * (0.35 + i * 0.12), s.height * 0.38), 26);
    }
    for (var i = 0; i < 4; i++) {
      dibujarEmoji(c, resueltos.contains(2) || i > 1 ? '🌳' : '🪵', Offset(s.width * (0.05 + i * 0.08), s.height * 0.12), 26);
    }
    if (!resueltos.contains(1)) {
      for (var i = 0; i < 4; i++) {
        final k = (t * 0.3 + i / 4) % 1;
        c.drawCircle(Offset(s.width * 0.75 + k * 30, s.height * (0.18 - k * 0.15)), 10 + k * 8, Paint()..color = const Color(0x77616161));
      }
    }
  }

  @override
  bool shouldRepaint(_PintorComunidad old) => true;
}

// ===========================================================================
// Juego: causa y consecuencia
// ===========================================================================

/// (causa, emoji, consecuencia)
const paresCausa = [
  ('Talar la selva', '🪓', 'El jaguar pierde su hogar'),
  ('Tirar basura al mar', '🥤', 'Las tortugas comen plástico'),
  ('Usar muchos plaguicidas', '🧪', 'Desaparecen las abejas'),
  ('Quemar combustibles', '🚗', 'Más gases y cambio climático'),
  ('Secar los humedales', '🏗️', 'Las aves migratorias no tienen dónde descansar'),
  ('Soltar peces de pecera en un lago', '🐟', 'Las especies nativas compiten y desaparecen'),
];

class JuegoCausaConsecuencia extends StatefulWidget {
  const JuegoCausaConsecuencia({super.key, required this.actividad, this.color = const Color(0xFF3949AB)});
  final String actividad;
  final Color color;
  @override
  State<JuegoCausaConsecuencia> createState() => JuegoCausaConsecuenciaState();
}

class JuegoCausaConsecuenciaState extends State<JuegoCausaConsecuencia> {
  int? causa;
  final unidos = <int>{};
  int errores = 0;
  late final orden = List.generate(paresCausa.length, (i) => i)..shuffle(math.Random(7));

  void elegirCausa(int i) => setState(() => causa = i);

  void elegirConsecuencia(int j) {
    if (causa == null) return;
    setState(() {
      if (causa == j) {
        HapticFeedback.lightImpact();
        unidos.add(j);
      } else {
        HapticFeedback.heavyImpact();
        errores++;
      }
      causa = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final listo = unidos.length == paresCausa.length;
    Widget tarjeta(String texto, String? emoji, bool hecho, bool activo, VoidCallback onTap, Color color) => Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Rebote(
            onTap: hecho ? null : onTap,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: hecho ? const Color(0xFFC8E6C9) : (activo ? const Color(0xFFFFE082) : Colors.white),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color, width: 2),
              ),
              child: Row(children: [
                if (emoji != null) ...[Emoji(emoji, tam: 22), const SizedBox(width: 4)],
                Expanded(child: Text(texto, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5))),
                if (hecho) const Icon(Icons.link_rounded, color: ColoresJuego.correcto, size: 18),
              ]),
            ),
          ),
        );
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Juego', 'Causa y consecuencia', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: listo
                ? '¡Muy bien! Cada acción humana tiene consecuencias en la biodiversidad y en nuestra salud.'
                : 'Toca una causa (izquierda) y luego su consecuencia (derecha).',
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 150,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 245,
          top: 60,
          width: 290,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var i = 0; i < paresCausa.length; i++)
              tarjeta(paresCausa[i].$1, paresCausa[i].$2, unidos.contains(i), causa == i, () => elegirCausa(i), const Color(0xFFE53935)),
          ]),
        ),
        Positioned(
          left: 560,
          top: 60,
          width: 294,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final j in orden) tarjeta(paresCausa[j].$3, null, unidos.contains(j), false, () => elegirConsecuencia(j), const Color(0xFF1E88E5)),
          ]),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'una causa y después su consecuencia.', color: widget.color, tam: 12.5)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 2 ? 2 : 1),
                titulo: '¡Conectaste causas y consecuencias!',
                mensaje: 'Las actividades humanas pueden dañar la biodiversidad, pero también podemos cambiarlas.',
              ),
            ),
          ),
      ],
    );
  }
}
