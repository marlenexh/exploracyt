import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 5 · Misión 4: consumo responsable, estilos de vida sustentables y el
/// reto final “Comunidad sustentable”.

// ===========================================================================
// Simulación: mi casa sustentable
// ===========================================================================

/// (problema, emoji del problema, emoji arreglado, acción, recurso 0 agua · 1 energía · 2 residuos, posición)
const problemasCasa = [
  ('Llave abierta al lavarse los dientes', '🚰', '💧', 'Cerrar la llave mientras te cepillas.', 0, Offset(0.15, 0.3)),
  ('Fuga en el baño', '💦', '🔧', 'Reparar las fugas ahorra muchísima agua.', 0, Offset(0.3, 0.72)),
  ('Focos encendidos sin nadie', '💡', '🌑', 'Apagar la luz al salir del cuarto.', 1, Offset(0.55, 0.22)),
  ('Aparatos conectados sin usar', '🔌', '✅', 'Desconectar cargadores y aparatos.', 1, Offset(0.8, 0.35)),
  ('Basura revuelta', '🗑️', '♻️', 'Separar orgánicos, reciclables y no reciclables.', 2, Offset(0.75, 0.75)),
  ('Bolsas y popotes de plástico', '🛍️', '👜', 'Usar bolsa de tela y no pedir popote.', 2, Offset(0.5, 0.6)),
  ('Comida que se tira', '🍞', '🥫', 'Comprar solo lo necesario y aprovechar la comida.', 2, Offset(0.15, 0.6)),
  ('Ropa en buen estado en la basura', '👕', '🎁', 'Reparar, donar o intercambiar la ropa.', 2, Offset(0.9, 0.6)),
];

class CasaSustentable extends StatefulWidget {
  const CasaSustentable({super.key, required this.actividad, this.color = const Color(0xFF2E7D32)});
  final String actividad;
  final Color color;
  @override
  State<CasaSustentable> createState() => CasaSustentableState();
}

class CasaSustentableState extends State<CasaSustentable> {
  final arreglados = <int>{};
  int? ultimo;

  bool get listo => arreglados.length == problemasCasa.length;
  double nivel(int recurso) {
    final total = problemasCasa.where((p) => p.$5 == recurso).length;
    final hechos = [for (final i in arreglados) problemasCasa[i].$5].where((r) => r == recurso).length;
    return hechos / total;
  }

  void arreglar(int i) {
    HapticFeedback.lightImpact();
    setState(() {
      arreglados.add(i);
      ultimo = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    final texto = listo
        ? '¡Tu casa es sustentable! Cuidar el agua, la energía y lo que compras y tiras ayuda a la biodiversidad y al bienestar de todos.'
        : (ultimo == null ? 'Encuentra en la casa lo que desperdicia agua, energía o genera basura, y tócalo para arreglarlo.' : problemasCasa[ultimo!].$4);
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Mi casa sustentable', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 440,
          height: 356,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LayoutBuilder(
              builder: (_, cons) => Stack(children: [
                Positioned.fill(child: CustomPaint(painter: _PintorCasa(arreglados.length / problemasCasa.length))),
                for (var i = 0; i < problemasCasa.length; i++)
                  Positioned(
                    left: problemasCasa[i].$6.dx * cons.maxWidth - 28,
                    top: problemasCasa[i].$6.dy * cons.maxHeight - 28,
                    child: Semantics(
                      button: true,
                      label: problemasCasa[i].$1,
                      child: Rebote(
                        onTap: arreglados.contains(i) ? null : () => arreglar(i),
                        child: Parpadeo(
                          activo: !arreglados.contains(i),
                          periodo: const Duration(milliseconds: 1200),
                          child: Container(
                            width: 56,
                            height: 56,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: arreglados.contains(i) ? const Color(0xAAC8E6C9) : const Color(0xAAFFCDD2),
                            ),
                            child: Emoji(arreglados.contains(i) ? problemasCasa[i].$3 : problemasCasa[i].$2, tam: 30),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 688,
          top: 60,
          width: 166,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('Ahorro', style: TextStyle(fontWeight: FontWeight.w900)),
              for (final (r, nombre, color) in const [
                (0, '💧 Agua', Color(0xFF29B6F6)),
                (1, '⚡ Energía', Color(0xFFFFB300)),
                (2, '♻️ Residuos', Color(0xFF43A047))
              ]) ...[
                const SizedBox(height: 8),
                Text(nombre, style: const TextStyle(fontWeight: FontWeight.w800)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(value: nivel(r), minHeight: 12, color: color, backgroundColor: const Color(0xFFEEEEEE)),
                ),
              ],
              const Spacer(),
              Text('Arreglados: ${arreglados.length}/${problemasCasa.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'lo que se puede mejorar en la casa.', color: widget.color, tam: 12.5)),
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
                titulo: '¡Casa sustentable!',
                mensaje: 'Ahorrar agua y energía, separar residuos y comprar solo lo necesario son hábitos de consumo responsable.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorCasa extends CustomPainter {
  _PintorCasa(this.avance);
  final double avance;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = Color.lerp(const Color(0xFFFFE0B2), const Color(0xFFE8F5E9), avance)!);
    // Cuartos
    final linea = Paint()
      ..color = const Color(0xFF8D6E63)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    c.drawRect(Rect.fromLTWH(6, 6, s.width - 12, s.height - 12), linea);
    c.drawLine(Offset(s.width * 0.45, 6), Offset(s.width * 0.45, s.height - 6), linea);
    c.drawLine(Offset(6, s.height * 0.48), Offset(s.width - 6, s.height * 0.48), linea);
    textoEn(c, 'Baño', Offset(s.width * 0.1, 22), tam: 11, color: Colors.white, fondo: const Color(0xAA5D4037));
    textoEn(c, 'Recámara', Offset(s.width * 0.6, 22), tam: 11, color: Colors.white, fondo: const Color(0xAA5D4037));
    textoEn(c, 'Cocina', Offset(s.width * 0.1, s.height * 0.52), tam: 11, color: Colors.white, fondo: const Color(0xAA5D4037));
    textoEn(c, 'Sala', Offset(s.width * 0.6, s.height * 0.52), tam: 11, color: Colors.white, fondo: const Color(0xAA5D4037));
    dibujarEmoji(c, '🛁', Offset(s.width * 0.3, s.height * 0.3), 36);
    dibujarEmoji(c, '🛏️', Offset(s.width * 0.68, s.height * 0.32), 40);
    dibujarEmoji(c, '🍳', Offset(s.width * 0.3, s.height * 0.85), 30);
    dibujarEmoji(c, '🛋️', Offset(s.width * 0.62, s.height * 0.85), 36);
  }

  @override
  bool shouldRepaint(_PintorCasa old) => old.avance != avance;
}

// ===========================================================================
// Laboratorio: mi huella de consumo
// ===========================================================================

/// (categoría, [(opción, emoji, puntos de huella)])
const categoriasHuella = [
  ('¿Cómo vas a la escuela?', [('Caminando o en bici', '🚲', 0), ('En transporte público', '🚌', 1), ('En auto', '🚗', 3)]),
  ('¿Cuánto dura tu baño?', [('5 minutos', '🚿', 0), ('10 minutos', '⏱️', 2), ('20 minutos o más', '🛁', 3)]),
  ('¿Qué bebes en el recreo?', [('Agua en mi termo', '🥤', 0), ('Agua en botella nueva', '🧴', 2), ('Refresco en lata', '🥫', 3)]),
  ('¿Qué pasa con la comida que sobra?', [('Se aprovecha o se hace composta', '🌱', 0), ('A veces se tira', '🗑️', 2), ('Casi siempre se tira', '🚮', 3)]),
  ('¿Qué haces con tus útiles del año pasado?', [('Los reutilizo', '✏️', 0), ('Los regalo', '🎁', 0), ('Compro todo nuevo', '🛒', 3)]),
  ('¿Separas la basura?', [('Sí, siempre', '♻️', 0), ('A veces', '🤔', 1), ('Nunca', '🗑️', 3)]),
];

class LabHuella extends StatefulWidget {
  const LabHuella({super.key, required this.actividad, this.color = const Color(0xFF2E7D32)});
  final String actividad;
  final Color color;
  @override
  State<LabHuella> createState() => LabHuellaState();
}

class LabHuellaState extends State<LabHuella> {
  final respuestas = <int, int>{};
  bool comparado = false;
  final metas = <int>{};

  int get huella => respuestas.entries.fold(0, (a, e) => a + categoriasHuella[e.key].$2[e.value].$3);
  bool get respondido => respuestas.length == categoriasHuella.length;

  /// Planetas que se necesitarían si todos vivieran así (de 0.8 a 3).
  double get planetas => 0.8 + huella / 18 * 2.2;

  void responder(int cat, int op) => setState(() => respuestas[cat] = op);

  void meta(int cat) => setState(() {
        metas.add(cat);
        respuestas[cat] = 0;
      });

  @override
  Widget build(BuildContext context) {
    final mejorables = [
      for (final e in respuestas.entries)
        if (categoriasHuella[e.key].$2[e.value].$3 > 0) e.key
    ];
    final listo = respondido && comparado && mejorables.isEmpty;
    final texto = !respondido
        ? 'Responde con sinceridad cómo vives un día normal. Calcularemos tu huella: cuántos recursos del planeta usas.'
        : (!comparado
            ? 'Si todas las personas vivieran como tú, se necesitarían ${planetas.toStringAsFixed(1)} planetas. ¡Pero solo tenemos uno! Toca “Comparar”.'
            : (mejorables.isEmpty
                ? '¡Lo lograste! Con tus metas, tu huella bajó a ${planetas.toStringAsFixed(1)} planetas. El consumo responsable cuida la biodiversidad.'
                : 'Elige metas para mejorar: toca cada hábito marcado en rojo para cambiarlo por uno sustentable.'));
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Mi huella de consumo', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 440,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (var cat = 0; cat < categoriasHuella.length; cat++) ...[
                  Text(categoriasHuella[cat].$1, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
                  Wrap(spacing: 4, runSpacing: 2, children: [
                    for (var op = 0; op < categoriasHuella[cat].$2.length; op++)
                      ChoiceChip(
                        visualDensity: VisualDensity.compact,
                        avatar: Text(categoriasHuella[cat].$2[op].$2),
                        label: Text(categoriasHuella[cat].$2[op].$1, style: const TextStyle(fontSize: 11.5)),
                        selected: respuestas[cat] == op,
                        selectedColor: comparado && categoriasHuella[cat].$2[op].$3 > 0 ? const Color(0xFFFFCDD2) : const Color(0xFFC8E6C9),
                        onSelected: (_) => comparado ? meta(cat) : responder(cat, op),
                      ),
                  ]),
                  const SizedBox(height: 4),
                ],
              ]),
            ),
          ),
        ),
        Positioned(
          left: 688,
          top: 60,
          width: 166,
          height: 356,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration:
                BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(children: [
              const Text('Mi huella', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              const SizedBox(height: 6),
              Wrap(alignment: WrapAlignment.center, children: [
                for (var i = 0; i < (respondido ? planetas.ceil() : 1); i++)
                  Opacity(
                      opacity: respondido && i == planetas.ceil() - 1 && planetas % 1 > 0 ? 0.4 + 0.6 * (planetas % 1) : 1, child: const Emoji('🌎', tam: 42)),
              ]),
              Text(respondido ? '${planetas.toStringAsFixed(1)} planetas' : '…', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
              const Spacer(),
              if (respondido && !comparado)
                Parpadeo(
                    child:
                        BotonJuego(texto: 'Comparar', icono: Icons.compare_arrows_rounded, color: widget.color, onTap: () => setState(() => comparado = true))),
              if (comparado) Text('Metas: ${metas.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
            ]),
          ),
        ),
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
                titulo: '¡Huella más pequeña!',
                mensaje: 'Con pequeñas acciones de consumo responsable en la escuela, la familia y la comunidad, todos vivimos mejor.',
              ),
            ),
          ),
      ],
    );
  }
}

// ===========================================================================
// Reto final: comunidad sustentable (estrategia por turnos)
// ===========================================================================

class Decision {
  const Decision(this.texto, this.emoji, this.efectos, this.explicacion, {this.protege});
  final String texto, emoji, explicacion;

  /// biodiversidad, salud ambiental, bienestar, agua
  final List<int> efectos;

  /// Evento contra el que esta decisión protege (por ejemplo, 'huracan').
  final String? protege;
}

class Ronda {
  const Ronda(this.titulo, this.situacion, this.opciones, {this.evento, this.textoEvento});
  final String titulo, situacion;
  final List<Decision> opciones;

  /// Evento natural que llega después de decidir (se suaviza si se protegió).
  final String? evento;
  final String? textoEvento;
}

const rondasComunidad = [
  Ronda('Año 1 · La comunidad crece', 'Llegan nuevas familias y necesitan casas.', [
    Decision('Talar el bosque para construir', '🪓', [-25, -10, 10, -10], 'Hay casas, pero se pierde el hogar de muchas especies y el agua.'),
    Decision('Construir en terrenos ya usados y hacer un parque', '🏘️', [5, 10, 10, 0], 'Crecen sin destruir el bosque y ganan un lugar verde.'),
  ]),
  Ronda('Año 2 · La basura', 'Se junta mucha basura en la orilla del pueblo.', [
    Decision('Quemarla en un terreno', '🔥', [-10, -20, 0, -5], 'El humo daña la salud y contamina el aire.'),
    Decision('Separarla, reciclar y hacer composta', '♻️', [5, 15, 5, 5], 'Menos basura y abono para los huertos.'),
  ]),
  Ronda(
      'Año 3 · La costa',
      'Una empresa quiere un hotel donde está el manglar.',
      [
        Decision('Talar el manglar para el hotel', '🏨', [-20, -5, 10, -5], 'Hay trabajo, pero se pierde la protección contra huracanes.'),
        Decision('Ecoturismo comunitario cuidando el manglar', '🛶', [10, 5, 10, 5], 'Hay trabajo y el manglar sigue protegiendo la costa.',
            protege: 'huracan'),
      ],
      evento: 'huracan',
      textoEvento: '🌀 ¡Llega un huracán!'),
  Ronda('Año 4 · El campo', 'Los agricultores quieren más cosecha.', [
    Decision('Un solo cultivo con muchos plaguicidas', '🧪', [-20, -15, 5, -10], 'Desaparecen las abejas y se contamina el agua.'),
    Decision('Milpa con maíz, frijol y calabaza', '🌽', [10, 10, 10, 5], 'Cultivos variados que cuidan el suelo y a los polinizadores.'),
  ]),
  Ronda(
      'Año 5 · El agua',
      'En temporada de secas falta agua.',
      [
        Decision('Hacer más pozos sin control', '🕳️', [-5, 0, 5, -20], 'El agua del subsuelo se agota.'),
        Decision('Captar agua de lluvia y reparar fugas', '🌧️', [5, 5, 5, 20], 'Hay agua para las familias y para la naturaleza.', protege: 'sequia'),
      ],
      evento: 'sequia',
      textoEvento: '☀️ ¡Llega una sequía!'),
  Ronda('Año 6 · La energía', 'El pueblo necesita más electricidad.', [
    Decision('Una planta que quema combustóleo', '🏭', [-10, -20, 10, -5], 'Más gases de efecto invernadero y aire sucio.'),
    Decision('Paneles solares en techos y escuela', '☀️', [5, 10, 10, 0], 'Energía limpia y ahorro para las familias.'),
  ]),
];

class RetoComunidadSustentable extends StatefulWidget {
  const RetoComunidadSustentable({super.key, required this.actividad, this.color = const Color(0xFF5E35B1)});
  final String actividad;
  final Color color;
  @override
  State<RetoComunidadSustentable> createState() => RetoComunidadSustentableState();
}

class RetoComunidadSustentableState extends State<RetoComunidadSustentable> {
  int ronda = 0;
  final indicadores = [60, 60, 60, 60];
  final elecciones = <int>[];
  String? resultado;
  bool mostrandoResultado = false;

  static const nombres = [
    ('Biodiversidad', '🦋', Color(0xFF43A047)),
    ('Salud ambiental', '🍃', Color(0xFF00ACC1)),
    ('Bienestar', '😊', Color(0xFFFFA726)),
    ('Agua', '💧', Color(0xFF1E88E5))
  ];

  bool get terminado => ronda >= rondasComunidad.length;
  int get sustentables => [for (var i = 0; i < elecciones.length; i++) elecciones[i] == 1].where((x) => x).length;

  void decidir(int op) {
    if (mostrandoResultado || terminado) return;
    final r = rondasComunidad[ronda];
    final d = r.opciones[op];
    HapticFeedback.mediumImpact();
    setState(() {
      for (var k = 0; k < 4; k++) {
        indicadores[k] = (indicadores[k] + d.efectos[k]).clamp(0, 100);
      }
      var texto = d.explicacion;
      if (r.evento != null) {
        if (d.protege == r.evento) {
          texto += '\n${r.textoEvento} Gracias a tu decisión, la comunidad resistió.';
        } else {
          for (var k = 0; k < 4; k++) {
            indicadores[k] = (indicadores[k] - 12).clamp(0, 100);
          }
          texto += '\n${r.textoEvento} Sin protección natural, la comunidad sufrió daños.';
        }
      }
      elecciones.add(op);
      resultado = texto;
      mostrandoResultado = true;
    });
  }

  void seguir() => setState(() {
        ronda++;
        mostrandoResultado = false;
        resultado = null;
      });

  void reiniciar() => setState(() {
        ronda = 0;
        for (var k = 0; k < 4; k++) {
          indicadores[k] = 60;
        }
        elecciones.clear();
        mostrandoResultado = false;
        resultado = null;
      });

  @override
  Widget build(BuildContext context) {
    final r = terminado ? null : rondasComunidad[ronda];
    final promedio = indicadores.reduce((a, b) => a + b) / 4;
    return Escenario(
      velo: 0.04,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Reto final', 'Comunidad sustentable', widget.color),
        // La comunidad (cambia con los indicadores)
        Positioned(
          left: 8,
          top: 56,
          width: 470,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorPueblo(indicadores, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 8,
          top: 362,
          width: 470,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Wrap(spacing: 8, runSpacing: 2, children: [
              for (var k = 0; k < 4; k++)
                SizedBox(
                  width: 222,
                  child: Row(children: [
                    Text(nombres[k].$2),
                    const SizedBox(width: 3),
                    SizedBox(width: 96, child: Text(nombres[k].$1, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800))),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(end: indicadores[k] / 100),
                          duration: const Duration(milliseconds: 600),
                          builder: (_, v, __) => LinearProgressIndicator(
                              value: v,
                              minHeight: 10,
                              color: indicadores[k] < 35 ? const Color(0xFFE53935) : nombres[k].$3,
                              backgroundColor: const Color(0xFFEEEEEE)),
                        ),
                      ),
                    ),
                  ]),
                ),
            ]),
          ),
        ),
        // Decisiones
        Positioned(
          left: 486,
          top: 56,
          width: 368,
          height: 360,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
            child: terminado
                ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Text('🏆 ¡Seis años de decisiones!', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                    const SizedBox(height: 6),
                    Text('Decisiones sustentables: $sustentables de ${rondasComunidad.length}', style: const TextStyle(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(
                      promedio >= 70
                          ? 'Tu comunidad vive en armonía con el medio ambiente: hay biodiversidad, aire y agua limpios, y bienestar para todas las personas.'
                          : 'Tu comunidad tiene problemas ambientales. Recuerda: cuidar la naturaleza también es cuidar el bienestar común. ¡Inténtalo de nuevo!',
                      style: const TextStyle(fontSize: 13.5, height: 1.3),
                    ),
                    const Spacer(),
                    if (promedio < 70) BotonJuego(texto: 'Jugar otra vez', icono: Icons.replay_rounded, color: const Color(0xFF7C4DFF), onTap: reiniciar),
                  ])
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(r!.titulo, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: oscurecer(widget.color, 0.1))),
                    Text(r.situacion, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    if (!mostrandoResultado)
                      for (var op = 0; op < r.opciones.length; op++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Parpadeo(
                            periodo: const Duration(milliseconds: 1500),
                            child: Rebote(
                              onTap: () => decidir(op),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color: const Color(0xFFEDE7F6), borderRadius: BorderRadius.circular(14), border: Border.all(color: widget.color, width: 2)),
                                child: Row(children: [
                                  Emoji(r.opciones[op].emoji, tam: 28),
                                  const SizedBox(width: 6),
                                  Expanded(child: Text(r.opciones[op].texto, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5))),
                                ]),
                              ),
                            ),
                          ),
                        ),
                    if (mostrandoResultado) ...[
                      Text(resultado!, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, height: 1.3)),
                      const Spacer(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: BotonJuego(
                            texto: ronda == rondasComunidad.length - 1 ? 'Ver resultado' : 'Siguiente año',
                            icono: Icons.arrow_forward_rounded,
                            color: const Color(0xFF2DB84C),
                            onTap: seguir),
                      ),
                    ],
                    if (!mostrandoResultado) ...[
                      const Spacer(),
                      IndicacionControl(accion: AccionControl.tocar, extra: 'la decisión que tomarías.', color: widget.color, tam: 12),
                    ],
                  ]),
          ),
        ),
        if (terminado && promedio >= 70)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: sustentables == rondasComunidad.length ? 3 : (sustentables >= 4 ? 2 : 1),
                titulo: '¡Comunidad sustentable!',
                mensaje: 'Tus decisiones cuidaron la biodiversidad, la salud ambiental y el bienestar común. ¡Así se protege el planeta!',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorPueblo extends CustomPainter {
  _PintorPueblo(this.ind, this.t);
  final List<int> ind;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final bio = ind[0] / 100, salud = ind[1] / 100, agua = ind[3] / 100;
    c.drawRect(Offset.zero & s, Paint()..color = Color.lerp(const Color(0xFFB0BEC5), const Color(0xFF81D4FA), salud)!);
    c.drawCircle(Offset(s.width * 0.88, s.height * 0.14), 24, Paint()..color = const Color(0xFFFFD54F));
    c.drawRect(
        Rect.fromLTWH(0, s.height * 0.62, s.width, s.height * 0.38), Paint()..color = Color.lerp(const Color(0xFFBCAAA4), const Color(0xFF7CB342), bio)!);
    // Río
    c.drawPath(
        Path()
          ..moveTo(s.width * 0.62, s.height * 0.62)
          ..quadraticBezierTo(s.width * 0.75, s.height * 0.8, s.width * 0.7, s.height),
        Paint()
          ..color = Color.lerp(const Color(0xFF8D6E63), const Color(0xFF29B6F6), agua)!
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6 + 14 * agua);
    final arboles = (bio * 9).round();
    for (var i = 0; i < 9; i++) {
      dibujarEmoji(c, i < arboles ? '🌳' : '🪵', Offset(s.width * (0.05 + i * 0.065), s.height * (0.5 + (i % 2) * 0.06)), i < arboles ? 40 : 22);
    }
    for (var i = 0; i < 4; i++) {
      dibujarEmoji(c, '🏡', Offset(s.width * (0.66 + i * 0.08), s.height * 0.55), 30);
    }
    if (bio > 0.6) {
      dibujarEmoji(c, '🦋', Offset(s.width * 0.3 + math.cos(t) * 60, s.height * 0.3 + math.sin(t * 2) * 20), 22);
      dibujarEmoji(c, '🐦', Offset(s.width * 0.5 + math.sin(t * 0.7) * 80, s.height * 0.2), 22);
    }
    if (salud < 0.5) {
      for (var i = 0; i < 5; i++) {
        final k = (t * 0.2 + i / 5) % 1;
        c.drawCircle(Offset(s.width * (0.1 + i * 0.2), s.height * (0.35 - k * 0.2)), 18 + k * 12, Paint()..color = const Color(0x55616161));
      }
    }
    dibujarEmoji(c, ind.reduce((a, b) => a + b) / 4 >= 60 ? '😊' : '😷', Offset(s.width * 0.45, s.height * 0.82), 34);
  }

  @override
  bool shouldRepaint(_PintorPueblo old) => true;
}
