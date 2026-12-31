import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../biology/tema1/comunes.dart' show Reloj;
import '../game_widgets.dart';
import 'explora_profesiones_screen.dart';

class _Respuesta {
  final String texto;
  final IconData icono;
  final List<String> areas;

  const _Respuesta({
    required this.texto,
    required this.icono,
    required this.areas,
  });
}

class _Pregunta {
  final String pregunta;
  final String descripcion;
  final List<_Respuesta> respuestas;

  const _Pregunta({
    required this.pregunta,
    required this.descripcion,
    required this.respuestas,
  });
}

const List<_Pregunta> preguntasIntereses = [
  _Pregunta(
    pregunta: '¿Qué aventura te gustaría vivir?',
    descripcion: 'Imagina que puedes explorar cualquier lugar.',
    respuestas: [
      _Respuesta(
        texto: 'Investigar animales y plantas en un bosque.',
        icono: Icons.forest,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Descubrir de qué están hechas las cosas.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Explorar planetas y fenómenos del universo.',
        icono: Icons.rocket_launch,
        areas: ['Física'],
      ),
      _Respuesta(
        texto: 'Crear un robot para explorar lugares.',
        icono: Icons.smart_toy,
        areas: ['Electrónica', 'Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué invento te gustaría crear?',
    descripcion: '¡Imagina que tienes un laboratorio a tu disposición!',
    respuestas: [
      _Respuesta(
        texto: 'Un dispositivo que ayude a cuidar plantas.',
        icono: Icons.eco,
        areas: ['Biología', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Un material nuevo y resistente.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Una máquina que funcione con energía solar.',
        icono: Icons.wb_sunny,
        areas: ['Física', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Un programa que resuelva problemas.',
        icono: Icons.code,
        areas: ['Programación', 'Inteligencia Artificial'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué te gustaría investigar?',
    descripcion: 'Elige el misterio que más curiosidad te dé.',
    respuestas: [
      _Respuesta(
        texto: 'Cómo viven y se comunican los seres vivos.',
        icono: Icons.pets,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Por qué algunas sustancias cambian de color.',
        icono: Icons.color_lens,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Cómo vuelan los aviones y cohetes.',
        icono: Icons.flight,
        areas: ['Física'],
      ),
      _Respuesta(
        texto: 'Cómo una computadora puede aprender.',
        icono: Icons.psychology,
        areas: ['Inteligencia Artificial'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: 'Si participaras en un equipo, ¿qué harías?',
    descripcion: 'Cada integrante puede aportar algo diferente.',
    respuestas: [
      _Respuesta(
        texto: 'Observar, cuidar y estudiar seres vivos.',
        icono: Icons.nature,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Realizar experimentos y mezclar materiales.',
        icono: Icons.colorize,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Construir mecanismos y probar cómo funcionan.',
        icono: Icons.settings,
        areas: ['Física', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Diseñar instrucciones para una computadora.',
        icono: Icons.terminal,
        areas: ['Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué herramienta elegirías?',
    descripcion: 'Tienes que resolver un desafío científico.',
    respuestas: [
      _Respuesta(
        texto: 'Un microscopio para observar cosas diminutas.',
        icono: Icons.biotech,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Tubos de ensayo para experimentar.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Un kit para construir circuitos eléctricos.',
        icono: Icons.electrical_services,
        areas: ['Electrónica', 'Física'],
      ),
      _Respuesta(
        texto: 'Una computadora para crear un proyecto.',
        icono: Icons.computer,
        areas: ['Programación', 'Inteligencia Artificial'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué problema te gustaría ayudar a resolver?',
    descripcion: 'Piensa en algo que podría mejorar nuestro mundo.',
    respuestas: [
      _Respuesta(
        texto: 'Proteger especies y cuidar los ecosistemas.',
        icono: Icons.pets,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Encontrar formas de limpiar el agua.',
        icono: Icons.water_drop,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Aprovechar mejor la energía.',
        icono: Icons.bolt,
        areas: ['Física', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Crear tecnología que ayude a las personas.',
        icono: Icons.smart_toy,
        areas: ['Inteligencia Artificial', 'Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué actividad te parece más emocionante?',
    descripcion: '¡Elige la misión que aceptarías primero!',
    respuestas: [
      _Respuesta(
        texto: 'Explorar un jardín y descubrir nuevas especies.',
        icono: Icons.local_florist,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Hacer experimentos para descubrir reacciones.',
        icono: Icons.bubble_chart,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Construir un pequeño vehículo eléctrico.',
        icono: Icons.electric_car,
        areas: ['Física', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Enseñarle tareas a un robot virtual.',
        icono: Icons.smart_toy,
        areas: ['Inteligencia Artificial', 'Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Cómo resolverías un desafío difícil?',
    descripcion: 'No existe una única forma de encontrar soluciones.',
    respuestas: [
      _Respuesta(
        texto: 'Observaría con atención y buscaría pistas.',
        icono: Icons.search,
        areas: ['Biología', 'Física'],
      ),
      _Respuesta(
        texto: 'Haría pruebas y compararía los resultados.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Construiría un modelo para probar mi idea.',
        icono: Icons.precision_manufacturing,
        areas: ['Electrónica', 'Física'],
      ),
      _Respuesta(
        texto: 'Crearía instrucciones paso a paso.',
        icono: Icons.code,
        areas: ['Programación', 'Inteligencia Artificial'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué lugar visitarías?',
    descripcion: '¡Puedes elegir cualquier lugar de exploración!',
    respuestas: [
      _Respuesta(
        texto: 'Una reserva natural llena de vida.',
        icono: Icons.forest,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Un laboratorio de investigación.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Un centro de investigación espacial.',
        icono: Icons.public,
        areas: ['Física'],
      ),
      _Respuesta(
        texto: 'Un laboratorio donde crean robots inteligentes.',
        icono: Icons.smart_toy,
        areas: ['Electrónica', 'Inteligencia Artificial'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué te gustaría aprender a hacer?',
    descripcion: 'Piensa en una habilidad que te gustaría desarrollar.',
    respuestas: [
      _Respuesta(
        texto: 'Identificar plantas, animales y sus características.',
        icono: Icons.eco,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Preparar mezclas y estudiar sus propiedades.',
        icono: Icons.colorize,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Armar circuitos y mecanismos.',
        icono: Icons.memory,
        areas: ['Electrónica', 'Física'],
      ),
      _Respuesta(
        texto: 'Crear videojuegos o aplicaciones.',
        icono: Icons.videogame_asset,
        areas: ['Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué proyecto elegirías para una feria?',
    descripcion: '¡Tu equipo necesita una idea original!',
    respuestas: [
      _Respuesta(
        texto: 'Un pequeño huerto para estudiar el crecimiento.',
        icono: Icons.grass,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Un experimento sobre materiales y sus cambios.',
        icono: Icons.science,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Una lámpara que funcione con un circuito.',
        icono: Icons.lightbulb,
        areas: ['Electrónica', 'Física'],
      ),
      _Respuesta(
        texto: 'Un juego que utilice inteligencia artificial.',
        icono: Icons.smart_toy,
        areas: ['Inteligencia Artificial', 'Programación'],
      ),
    ],
  ),
  _Pregunta(
    pregunta: '¿Qué te gustaría descubrir en el futuro?',
    descripcion: '¡Todo gran descubrimiento comienza con curiosidad!',
    respuestas: [
      _Respuesta(
        texto: 'Nuevas formas de proteger la vida en el planeta.',
        icono: Icons.public,
        areas: ['Biología'],
      ),
      _Respuesta(
        texto: 'Materiales que ayuden a mejorar nuestra vida.',
        icono: Icons.diamond,
        areas: ['Química'],
      ),
      _Respuesta(
        texto: 'Nuevas tecnologías para explorar el espacio.',
        icono: Icons.rocket,
        areas: ['Física', 'Electrónica'],
      ),
      _Respuesta(
        texto: 'Máquinas y programas que ayuden a resolver problemas.',
        icono: Icons.memory,
        areas: ['Inteligencia Artificial', 'Programación'],
      ),
    ],
  ),
];

// ===========================================================================
// El observatorio: cada respuesta enciende una estrella de su constelación.
// ===========================================================================

/// Clave donde se guarda el resultado del test.
const claveResultadoIntereses = 'resultado_test_intereses';

/// Cómo se le dice a cada área en el observatorio, su color y su ícono.
const areasIntereses = <String, (String, Color, IconData)>{
  'Biología': ('La vida y la naturaleza', Color(0xFF43A047), Icons.eco_rounded),
  'Química': ('Las sustancias y sus cambios', Color(0xFFAB47BC), Icons.science_rounded),
  'Física': ('El universo y la energía', Color(0xFF1E88E5), Icons.rocket_launch_rounded),
  'Electrónica': ('Los circuitos y las máquinas', Color(0xFFFFA000), Icons.memory_rounded),
  'Inteligencia Artificial': ('Las máquinas que aprenden', Color(0xFFEC407A), Icons.psychology_rounded),
  'Programación': ('Crear con código', Color(0xFF00ACC1), Icons.code_rounded),
};

Color colorInteres(String area) => areasIntereses[area]?.$2 ?? const Color(0xFFFFD54F);

/// Posiciones (de 0 a 1) de las 12 estrellas de la constelación.
const posicionesEstrellas = [
  Offset(0.06, 0.62),
  Offset(0.15, 0.3),
  Offset(0.25, 0.5),
  Offset(0.34, 0.18),
  Offset(0.43, 0.42),
  Offset(0.5, 0.75),
  Offset(0.58, 0.45),
  Offset(0.66, 0.2),
  Offset(0.74, 0.5),
  Offset(0.82, 0.28),
  Offset(0.89, 0.66),
  Offset(0.96, 0.36),
];

class TestInteresesScreen extends StatefulWidget {
  const TestInteresesScreen({super.key});
  @override
  State<TestInteresesScreen> createState() => TestInteresesScreenState();
}

class TestInteresesScreenState extends State<TestInteresesScreen> {
  int preguntaActual = 0;
  final List<int?> respuestasSeleccionadas = List<int?>.filled(preguntasIntereses.length, null);

  /// Área principal de cada respuesta: el color de su estrella.
  List<String?> get estrellas => [
        for (var i = 0; i < preguntasIntereses.length; i++)
          respuestasSeleccionadas[i] == null ? null : preguntasIntereses[i].respuestas[respuestasSeleccionadas[i]!].areas.first,
      ];

  void elegir(int i) => setState(() => respuestasSeleccionadas[preguntaActual] = i);

  Future<void> siguiente() async {
    if (respuestasSeleccionadas[preguntaActual] == null) return;
    if (preguntaActual < preguntasIntereses.length - 1) {
      setState(() => preguntaActual++);
    } else {
      await mostrarResultado();
    }
  }

  void anterior() {
    if (preguntaActual > 0) setState(() => preguntaActual--);
  }

  Future<void> mostrarResultado() async {
    final puntos = {for (final a in areasIntereses.keys) a: 0};
    for (var i = 0; i < preguntasIntereses.length; i++) {
      final s = respuestasSeleccionadas[i];
      if (s == null) continue;
      for (final a in preguntasIntereses[i].respuestas[s].areas) {
        puntos[a] = (puntos[a] ?? 0) + 1;
      }
    }
    final resultados = puntos.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final e = estrellas.map((x) => x ?? '').toList();
    final pref = await SharedPreferences.getInstance();
    await pref.setString(
      claveResultadoIntereses,
      jsonEncode({
        'resultados': [
          for (final r in resultados) {'area': r.key, 'puntos': r.value},
        ],
        'estrellas': e,
        'fecha': DateTime.now().toIso8601String(),
      }),
    );
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultadoInteresesScreen(resultados: resultados, estrellas: e)));
  }

  @override
  Widget build(BuildContext context) {
    final pregunta = preguntasIntereses[preguntaActual];
    final seleccion = respuestasSeleccionadas[preguntaActual];
    final total = preguntasIntereses.length;
    final encendidas = estrellas.whereType<String>().length;
    return Scaffold(
      backgroundColor: const Color(0xFF1B1038),
      body: Stack(fit: StackFit.expand, children: [
        const FondoObservatorio(),
        SafeArea(
          child: LayoutBuilder(builder: (context, cons) {
            final ancho = cons.maxWidth >= 760;
            final bajo = cons.maxHeight < 620;
            final cielo = SizedBox(
              height: bajo ? 90 : (ancho ? math.min(170, cons.maxHeight * 0.24) : 120),
              child: Column(children: [
                Expanded(child: Constelacion(estrellas: estrellas, siguiente: preguntaActual)),
                Text.rich(
                  TextSpan(children: [
                    const TextSpan(text: 'Tu constelación · '),
                    TextSpan(text: '$encendidas de $total', style: const TextStyle(color: Color(0xFFFFD54F))),
                  ]),
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14),
                ),
              ]),
            );
            final panel = _panelPregunta(pregunta, seleccion, ancho, bajo);
            if (bajo) {
              return ListView(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 10), children: [_encabezado(total, ancho), cielo, const SizedBox(height: 8), panel]);
            }
            return Padding(
              padding: EdgeInsets.fromLTRB(ancho ? 20 : 12, 8, ancho ? 20 : 12, 10),
              child: Column(children: [
                _encabezado(total, ancho),
                const SizedBox(height: 4),
                cielo,
                const SizedBox(height: 8),
                Expanded(
                  child: ancho
                      ? Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          SizedBox(
                            width: math.min(230, cons.maxWidth * 0.2),
                            child: const Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                              _Globo('Elige la que más te guste. ¡No hay respuestas malas!'),
                              SizedBox(height: 6),
                              Zati(size: 120),
                            ]),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 900), child: panel))),
                          SizedBox(width: math.min(230, cons.maxWidth * 0.2)),
                        ])
                      : panel,
                ),
              ]),
            );
          }),
        ),
      ]),
    );
  }

  Widget _encabezado(int total, bool ancho) => Row(children: [
        BotonRegresar(compacto: !ancho),
        const SizedBox(width: 8),
        const Expanded(
          child: Column(children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('EL OBSERVATORIO',
                  style: TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Colors.white, shadows: [Shadow(color: Colors.black54, blurRadius: 6)])),
            ),
            Text('Descubre tus intereses', style: TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.w900, fontSize: 14)),
          ]),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xCC1B1038),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0x55FFFFFF), width: 2),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text.rich(
              TextSpan(children: [
                if (ancho) const TextSpan(text: 'Pregunta '),
                TextSpan(text: '${preguntaActual + 1} de $total', style: const TextStyle(color: Color(0xFFFFD54F))),
              ]),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 5),
            SizedBox(
              width: ancho ? 130 : 60,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (preguntaActual + 1) / total,
                  minHeight: 8,
                  backgroundColor: Colors.white24,
                  color: const Color(0xFFFFC107),
                ),
              ),
            ),
          ]),
        ),
      ]);

  Widget _panelPregunta(_Pregunta pregunta, int? seleccion, bool ancho, bool bajo) {
    final ultima = preguntaActual == preguntasIntereses.length - 1;
    final respuestas = pregunta.respuestas;
    Widget tarjeta(int i) {
      final r = respuestas[i];
      final c = colorInteres(r.areas.first);
      final marcada = seleccion == i;
      return AnimatedScale(
        scale: marcada ? 1.03 : 1,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: Material(
          color: marcada ? Color.lerp(Colors.white, c, 0.16) : const Color(0xFFF7F5FF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: c, width: marcada ? 5 : 3)),
          elevation: marcada ? 8 : 2,
          shadowColor: c,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => elegir(i),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(children: [
                Container(
                  width: ancho ? 62 : 50,
                  height: ancho ? 62 : 50,
                  decoration: BoxDecoration(color: c.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(14)),
                  child: Icon(r.icono, color: Color.lerp(c, Colors.black, 0.15), size: ancho ? 36 : 30),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(r.texto, style: TextStyle(fontSize: ancho ? 17 : 15, fontWeight: FontWeight.w900, color: const Color(0xFF2A1B4E), height: 1.2)),
                ),
                if (marcada) Icon(Icons.auto_awesome_rounded, color: c),
              ]),
            ),
          ),
        ),
      );
    }

    final filas = bajo
        ? GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: respuestas.length,
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: ancho ? 2 : 1, mainAxisExtent: 76, crossAxisSpacing: 10, mainAxisSpacing: 10),
            itemBuilder: (_, i) => tarjeta(i),
          )
        : ancho
            ? Column(children: [
                for (var f = 0; f < 2; f++) ...[
                  if (f > 0) const SizedBox(height: 12),
                  Expanded(
                    child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Expanded(child: tarjeta(f * 2)),
                      const SizedBox(width: 12),
                      Expanded(child: tarjeta(f * 2 + 1)),
                    ]),
                  ),
                ],
              ])
            : Column(children: [
                for (var i = 0; i < respuestas.length; i++) ...[
                  if (i > 0) const SizedBox(height: 8),
                  Expanded(child: tarjeta(i)),
                ],
              ]);
    return TweenAnimationBuilder<double>(
      key: ValueKey(preguntaActual),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOut,
      builder: (_, v, h) => Opacity(opacity: v, child: Transform.translate(offset: Offset(0, (1 - v) * 24), child: h)),
      child: Container(
        padding: EdgeInsets.all(ancho ? 18 : 12),
        decoration: BoxDecoration(
          color: const Color(0xE62A1B4E),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0x66FFFFFF), width: 2),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('PREGUNTA ${preguntaActual + 1} DE ${preguntasIntereses.length}',
              style: const TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 0.5)),
          const SizedBox(height: 2),
          Text(pregunta.pregunta, style: TextStyle(fontFamily: 'LilitaOne', fontSize: ancho ? 30 : 23, color: Colors.white)),
          Text(pregunta.descripcion, style: const TextStyle(color: Color(0xFFD1C4E9), fontWeight: FontWeight.w700, fontSize: 14)),
          SizedBox(height: ancho ? 14 : 10),
          if (bajo) filas else Expanded(child: filas),
          SizedBox(height: ancho ? 14 : 10),
          Row(children: [
            if (preguntaActual > 0)
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: anterior,
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Anterior', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
            const Spacer(),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFFB300),
                foregroundColor: const Color(0xFF2A1B4E),
                disabledBackgroundColor: Colors.white24,
                disabledForegroundColor: Colors.white60,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              ),
              onPressed: seleccion == null ? null : siguiente,
              icon: Icon(ultima ? Icons.auto_awesome_rounded : Icons.arrow_forward_rounded),
              label: Text(ultima ? 'Ver mis resultados' : 'Siguiente', style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 18)),
            ),
          ]),
        ]),
      ),
    );
  }
}

/// Resultado del test: la constelación completa y las áreas donde más brilla.
class ResultadoInteresesScreen extends StatelessWidget {
  const ResultadoInteresesScreen({super.key, required this.resultados, this.estrellas});
  final List<MapEntry<String, int>> resultados;

  /// Área de cada estrella; si no se da, se reparten según los puntos.
  final List<String>? estrellas;

  List<String> get _estrellas {
    if (estrellas != null && estrellas!.isNotEmpty) return estrellas!;
    final l = <String>[];
    for (final r in resultados) {
      for (var i = 0; i < r.value && l.length < posicionesEstrellas.length; i++) {
        l.add(r.key);
      }
    }
    return l;
  }

  @override
  Widget build(BuildContext context) {
    final e = _estrellas;
    final conPuntos = resultados.where((r) => r.value > 0).toList();
    // Las 2 áreas que más brillan (o 3 si hay empate con la segunda).
    final principales = [
      for (var i = 0; i < conPuntos.length; i++)
        if (i < 2 || (i == 2 && conPuntos[2].value == conPuntos[1].value)) conPuntos[i],
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF1B1038),
      body: Stack(fit: StackFit.expand, children: [
        const FondoObservatorio(),
        SafeArea(
          child: LayoutBuilder(builder: (context, cons) {
            final ancho = cons.maxWidth >= 760;
            final cielo = Constelacion(estrellas: e, siguiente: -1, completa: true);
            final lista = Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xE62A1B4E),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x66FFFFFF), width: 2),
              ),
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const Text('Tu constelación brilla más en:', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 22, color: Color(0xFFFFD54F))),
                const SizedBox(height: 10),
                for (final r in principales) ...[
                  _FilaArea(area: r.key, estrellas: e.where((x) => x == r.key).length),
                  const SizedBox(height: 8),
                ],
                const SizedBox(height: 4),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFEF6C00),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ExploraProfesionesScreen())),
                  icon: const Icon(Icons.handyman_rounded),
                  label: const Text('Ver profesiones para ti', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 20)),
                ),
              ]),
            );
            const zati = Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Zati(size: 90),
              SizedBox(width: 8),
              Expanded(child: _Globo('¡Qué brillante! Ahora vamos al taller de profesiones.')),
            ]);
            return Padding(
              padding: EdgeInsets.fromLTRB(ancho ? 20 : 12, 8, ancho ? 20 : 12, 10),
              child: Column(children: [
                Row(children: [
                  BotonRegresar(compacto: !ancho),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Column(children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text('EL OBSERVATORIO', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Colors.white)),
                      ),
                      Text('¡Tu constelación está completa!', style: TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.w900, fontSize: 14)),
                    ]),
                  ),
                  SizedBox(width: ancho ? 130 : 48),
                ]),
                const SizedBox(height: 8),
                if (cons.maxHeight < 620)
                  Expanded(
                    child: ListView(children: [SizedBox(height: 220, child: cielo), const SizedBox(height: 8), lista, const SizedBox(height: 8), zati]),
                  )
                else
                  Expanded(
                    child: ancho
                        ? Row(children: [
                            Expanded(flex: 3, child: cielo),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 2,
                              child: SingleChildScrollView(child: Column(children: [lista, const SizedBox(height: 14), zati])),
                            ),
                          ])
                        : Column(children: [
                            Expanded(child: cielo),
                            const SizedBox(height: 8),
                            lista,
                            const SizedBox(height: 8),
                            zati,
                          ]),
                  ),
              ]),
            );
          }),
        ),
      ]),
    );
  }
}

class _FilaArea extends StatelessWidget {
  const _FilaArea({required this.area, required this.estrellas});
  final String area;
  final int estrellas;
  @override
  Widget build(BuildContext context) {
    final d = areasIntereses[area]!;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: const Color(0x22FFFFFF), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: d.$2, borderRadius: BorderRadius.circular(12)),
          child: Icon(d.$3, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(d.$1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
            Text('$area · $estrellas ${estrellas == 1 ? 'estrella' : 'estrellas'}',
                style: const TextStyle(color: Color(0xFFD1C4E9), fontWeight: FontWeight.w700, fontSize: 13)),
          ]),
        ),
      ]),
    );
  }
}

class _Globo extends StatelessWidget {
  const _Globo(this.texto);
  final String texto;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(0, 3))],
        ),
        child: Text(texto, style: const TextStyle(color: Color(0xFF2A1B4E), fontWeight: FontWeight.w900, fontSize: 15, height: 1.25)),
      );
}

/// Botón amarillo de regresar, igual que en el camino de Vocación.
class BotonRegresar extends StatelessWidget {
  const BotonRegresar({super.key, this.compacto = false});
  final bool compacto;
  @override
  Widget build(BuildContext context) => Tooltip(
        message: 'Volver',
        child: Material(
          color: const Color(0xFFFFC107),
          shape: StadiumBorder(side: const BorderSide(color: Colors.white, width: 3)),
          elevation: 4,
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () => Navigator.maybePop(context),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: compacto ? 8 : 12, vertical: 6),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.chevron_left_rounded, color: Color(0xFFEF6C00), size: 28),
                ),
                if (!compacto) ...[
                  const SizedBox(width: 6),
                  const Text('Regresar', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 18, color: Color(0xFF5D2E00))),
                ],
              ]),
            ),
          ),
        ),
      );
}

/// La constelación del test: estrellas apagadas, encendidas (con el color de
/// su área) y la siguiente que parpadea.
class Constelacion extends StatelessWidget {
  const Constelacion({super.key, required this.estrellas, required this.siguiente, this.completa = false});
  final List<String?> estrellas;
  final int siguiente;
  final bool completa;
  @override
  Widget build(BuildContext context) =>
      Reloj(builder: (_, t) => CustomPaint(painter: _PintorConstelacion(estrellas, siguiente, t, completa), child: const SizedBox.expand()));
}

class _PintorConstelacion extends CustomPainter {
  _PintorConstelacion(this.estrellas, this.siguiente, this.t, this.completa);
  final List<String?> estrellas;
  final int siguiente;
  final double t;
  final bool completa;

  /// En la pantalla de resultado las estrellas forman un círculo más grande.
  List<Offset> _pos(Size s) {
    if (!completa) return [for (final p in posicionesEstrellas) Offset(p.dx * s.width, p.dy * s.height)];
    final c = Offset(s.width / 2, s.height / 2);
    final r = math.min(s.width, s.height) * 0.38;
    return [
      for (var i = 0; i < posicionesEstrellas.length; i++)
        c +
            Offset(math.cos(i * 2 * math.pi / posicionesEstrellas.length - math.pi / 2), math.sin(i * 2 * math.pi / posicionesEstrellas.length - math.pi / 2)) *
                r *
                (i.isEven ? 1 : 0.78),
    ];
  }

  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final pos = _pos(s);
    final n = pos.length;
    String? area(int i) => i < estrellas.length ? estrellas[i] : null;
    if (completa) {
      c.drawCircle(Offset(s.width / 2, s.height / 2), math.min(s.width, s.height) * 0.45,
          Paint()..shader = const RadialGradient(colors: [Color(0x553F1F8C), Color(0x003F1F8C)]).createShader(Offset.zero & s));
    }
    for (var i = 0; i < n - (completa ? 0 : 1); i++) {
      final a = pos[i], b = pos[(i + 1) % n];
      final on = area(i) != null && area((i + 1) % n) != null && area(i)!.isNotEmpty && area((i + 1) % n)!.isNotEmpty;
      final p = Paint()
        ..color = on ? const Color(0xCCFFFFFF) : const Color(0x44FFFFFF)
        ..strokeWidth = on ? 2.5 : 1.5;
      if (on) {
        c.drawLine(a, b, p);
      } else {
        final d = b - a;
        final pasos = (d.distance / 10).floor();
        for (var k = 0; k < pasos; k += 2) {
          c.drawLine(a + d * (k / pasos), a + d * ((k + 1) / pasos), p);
        }
      }
    }
    final tam = math.min(s.height * (completa ? 0.07 : 0.13), 22.0);
    for (var i = 0; i < n; i++) {
      final ar = area(i);
      final on = ar != null && ar.isNotEmpty;
      final esSig = i == siguiente;
      final pul = esSig ? 1 + 0.15 * math.sin(t * 5) : 1.0;
      final r = tam * (on ? 1.1 : 0.85) * pul;
      if (on) {
        final col = colorInteres(ar);
        c.drawCircle(
            pos[i],
            r * 1.9,
            Paint()
              ..shader = RadialGradient(colors: [col.withValues(alpha: 0.7), col.withValues(alpha: 0)])
                  .createShader(Rect.fromCircle(center: pos[i], radius: r * 1.9)));
      } else if (esSig) {
        c.drawCircle(pos[i], r * 1.7, Paint()..color = const Color(0x33FFFFFF));
      }
      c.drawPath(
        _estrella(pos[i], r),
        Paint()..color = on ? const Color(0xFFFFE066) : (esSig ? const Color(0xCCFFFFFF) : const Color(0x66B0A8C8)),
      );
      if (on) c.drawPath(_estrella(pos[i], r * 0.45), Paint()..color = Colors.white);
    }
  }

  Path _estrella(Offset o, double r) {
    final p = Path();
    for (var i = 0; i < 10; i++) {
      final a = -math.pi / 2 + i * math.pi / 5;
      final rr = i.isEven ? r : r * 0.45;
      final q = o + Offset(math.cos(a), math.sin(a)) * rr;
      i == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
    }
    return p..close();
  }

  @override
  bool shouldRepaint(_PintorConstelacion old) => true;
}

/// El interior del observatorio: la cúpula abierta al cielo, el telescopio y una mesa.
class FondoObservatorio extends StatelessWidget {
  const FondoObservatorio({super.key});
  @override
  Widget build(BuildContext context) => const RepaintBoundary(child: CustomPaint(painter: _PintorObservatorio(), child: SizedBox.expand()));
}

class _PintorObservatorio extends CustomPainter {
  const _PintorObservatorio();
  @override
  void paint(Canvas c, Size s) {
    if (s.isEmpty) return;
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF2B1D52));
    // Cúpula con la abertura al cielo
    final cx = w / 2, base = h * 0.82;
    final rx = math.min(w * 0.46, h * 0.9), ry = base - h * 0.08;
    final cupula = Path()
      ..moveTo(cx - rx, base)
      ..lineTo(cx - rx, h * 0.48)
      ..arcToPoint(Offset(cx + rx, h * 0.48), radius: Radius.elliptical(rx, ry * 0.5))
      ..lineTo(cx + rx, base)
      ..close();
    c.drawPath(
        cupula,
        Paint()
          ..shader =
              const RadialGradient(center: Alignment(0, -0.3), radius: 0.9, colors: [Color(0xFF4A2A9A), Color(0xFF1A1046)]).createShader(Offset.zero & s));
    c.drawPath(
        cupula,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10
          ..color = const Color(0xFF6A55A8));
    final r = math.Random(5);
    final punto = Paint()..color = const Color(0xCCFFFFFF);
    for (var i = 0; i < 120; i++) {
      final p = Offset(r.nextDouble() * w, r.nextDouble() * h * 0.8);
      if (cupula.contains(p)) c.drawCircle(p, r.nextDouble() * 1.6 + 0.3, punto);
    }
    // Rieles de la cúpula
    final riel = Paint()
      ..color = const Color(0x55A090D0)
      ..strokeWidth = 3;
    c.drawLine(Offset(cx - rx * 0.55, h * 0.35), Offset(cx - rx * 0.55, base), riel);
    c.drawLine(Offset(cx + rx * 0.55, h * 0.35), Offset(cx + rx * 0.55, base), riel);
    // Piso
    c.drawRect(Rect.fromLTWH(0, base, w, h - base), Paint()..color = const Color(0xFF3B2A63));
    c.drawRect(Rect.fromLTWH(0, base, w, 4), Paint()..color = const Color(0xFF5B4A88));
    // Telescopio a la izquierda
    final tx = w * 0.2, ty = base;
    final hu = math.min(h, w * 0.9);
    final pata = Paint()
      ..color = const Color(0xFF37474F)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    final cabeza = Offset(tx, ty - hu * 0.22);
    c.drawLine(cabeza, Offset(tx - hu * 0.08, ty), pata);
    c.drawLine(cabeza, Offset(tx + hu * 0.08, ty), pata);
    c.drawLine(cabeza, Offset(tx, ty), pata);
    c.save();
    c.translate(cabeza.dx, cabeza.dy);
    c.rotate(-0.75);
    final tubo = RRect.fromRectAndRadius(Rect.fromLTWH(-hu * 0.06, -hu * 0.035, hu * 0.3, hu * 0.07), Radius.circular(hu * 0.02));
    c.drawRRect(
        tubo,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFFFFF), Color(0xFF9EA7B3)])
              .createShader(tubo.outerRect));
    c.drawRect(Rect.fromLTWH(hu * 0.06, -hu * 0.035, hu * 0.03, hu * 0.07), Paint()..color = const Color(0xFFFFB300));
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(hu * 0.22, -hu * 0.045, hu * 0.07, hu * 0.09), Radius.circular(hu * 0.015)),
        Paint()..color = const Color(0xFF37474F));
    c.restore();
    // Mesa con un mapa de estrellas a la derecha
    final mx = w * 0.84;
    c.drawRect(Rect.fromLTWH(mx - w * 0.07, base - h * 0.12, w * 0.14, h * 0.018), Paint()..color = const Color(0xFF8D6E63));
    c.drawRect(Rect.fromLTWH(mx - w * 0.06, base - h * 0.1, 6, h * 0.1), Paint()..color = const Color(0xFF6D4C41));
    c.drawRect(Rect.fromLTWH(mx + w * 0.06 - 6, base - h * 0.1, 6, h * 0.1), Paint()..color = const Color(0xFF6D4C41));
    final mapa = Rect.fromCenter(center: Offset(mx, base - h * 0.135), width: w * 0.08, height: h * 0.025);
    c.drawOval(mapa, Paint()..color = const Color(0xFF1A1046));
    c.drawOval(
        mapa,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = const Color(0xFFFFD54F));
  }

  @override
  bool shouldRepaint(_PintorObservatorio old) => false;
}
