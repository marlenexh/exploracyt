import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../game_widgets.dart' show Zati;
import 'explora_profesiones_screen.dart' show ExploraProfesionesScreen;
import 'mis_descubrimientos_screen.dart' show FondoPodio;
import 'profesiones_datos.dart';
import 'test_intereses_screen.dart' show BotonRegresar;

/// Respuestas de la última misión (SUS adaptada y postest de interés).
const clavePostest = 'postest_vocacion';

/// Escala SUS adaptada para Explora Ciencia y Tecnología (10 afirmaciones, orden original).
const preguntasSus = [
  'Me gustaría utilizar esta plataforma muchas veces.',
  'Me pareció que esta plataforma era más difícil de usar de lo necesario.',
  'Me pareció fácil utilizar esta plataforma.',
  'Necesité ayuda de alguien para poder utilizar esta plataforma.',
  'Las actividades y los botones de la plataforma funcionaban bien juntos.',
  'Algunas partes de la plataforma eran diferentes y me costó entender cómo funcionaban.',
  'Creo que otros niños aprenderían a utilizar esta plataforma rápidamente.',
  'Me pareció difícil utilizar esta plataforma.',
  'Me sentí seguro al utilizar esta plataforma.',
  'Necesité aprender muchas cosas antes de poder comenzar a utilizar esta plataforma.',
];

const respuestasSus = ['No estoy nada de acuerdo', 'No estoy de acuerdo', 'No estoy seguro', 'Estoy de acuerdo', 'Estoy muy de acuerdo'];

/// Postest de interés y motivación hacia la ciencia y la tecnología.
const preguntasInteres = [
  'Conocí profesiones relacionadas con la ciencia y la tecnología que antes no conocía.',
  'Conocer a científicos y personajes del museo despertó mi curiosidad por sus descubrimientos.',
  'Después de utilizar la plataforma, tengo más interés por aprender sobre ciencia y tecnología.',
  'Las actividades de la plataforma me dieron ganas de seguir aprendiendo y explorando.',
  'Me siento capaz de aprender cosas nuevas sobre ciencia y tecnología.',
];

const respuestasInteres = ['Totalmente en desacuerdo', 'En desacuerdo', 'Ni de acuerdo ni en desacuerdo', 'De acuerdo', 'Totalmente de acuerdo'];

/// Caritas de apoyo visual para los valores 1 a 5.
const caritas = [
  (Icons.sentiment_very_dissatisfied_rounded, Color(0xFFE53935)),
  (Icons.sentiment_dissatisfied_rounded, Color(0xFFFF7043)),
  (Icons.sentiment_neutral_rounded, Color(0xFFFFB300)),
  (Icons.sentiment_satisfied_rounded, Color(0xFF7CB342)),
  (Icons.sentiment_very_satisfied_rounded, Color(0xFF2E7D32)),
];

/// Opciones para «¿Qué fue lo que más te gustó?».
const opcionesGusto = [
  ('El observatorio y mi constelación', Icons.auto_awesome_rounded),
  ('El taller de profesiones', Icons.home_repair_service_rounded),
  ('El juego de la banda del taller', Icons.sports_esports_rounded),
  ('Caminar por el museo', Icons.museum_rounded),
  ('La máquina del tiempo', Icons.history_rounded),
  ('Mi diploma', Icons.workspace_premium_rounded),
  ('Zati, mi guía', Icons.pets_rounded),
  ('Otra cosa', Icons.edit_rounded),
];

/// Puntuación SUS de 0 a 100: impares (valor − 1), pares (5 − valor), suma × 2.5.
double puntajeSus(List<int> r) {
  var s = 0;
  for (var i = 0; i < r.length; i++) {
    s += i.isEven ? r[i] - 1 : 5 - r[i];
  }
  return s * 2.5;
}

enum _Tipo { intro, sus, interes, profesion, gusto }

/// «Última misión: ¿qué te pareció el viaje?»
class PostestScreen extends StatefulWidget {
  const PostestScreen({super.key});
  @override
  State<PostestScreen> createState() => PostestScreenState();
}

class PostestScreenState extends State<PostestScreen> {
  final sus = List<int?>.filled(preguntasSus.length, null);
  final interes = List<int?>.filled(preguntasInteres.length, null);
  String? profesion, gusto;
  final otraCosa = TextEditingController();
  List<String> favoritas = const [];

  /// Pantalla que se ve (0 = presentación).
  int actual = 0;
  bool enviado = false;

  static final _pasos = [
    (_Tipo.intro, 0),
    for (var i = 0; i < preguntasSus.length; i++) (_Tipo.sus, i),
    for (var i = 0; i < preguntasInteres.length; i++) (_Tipo.interes, i),
    (_Tipo.profesion, 0),
    (_Tipo.gusto, 0),
  ];

  int get total => _pasos.length;
  _Tipo get tipo => _pasos[actual].$1;
  int get indice => _pasos[actual].$2;

  int? get valorActual => switch (tipo) {
        _Tipo.sus => sus[indice],
        _Tipo.interes => interes[indice],
        _ => null,
      };

  bool get contestada => switch (tipo) {
        _Tipo.intro => true,
        _Tipo.sus || _Tipo.interes => valorActual != null,
        _Tipo.profesion => profesion != null,
        _Tipo.gusto => gusto != null && (gusto != 'Otra cosa' || otraCosa.text.trim().isNotEmpty),
      };

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => favoritas = p.getStringList(ExploraProfesionesScreen.claveFavoritas) ?? const []);
    });
  }

  @override
  void dispose() {
    otraCosa.dispose();
    super.dispose();
  }

  void responder(int valor) => setState(() => tipo == _Tipo.sus ? sus[indice] = valor : interes[indice] = valor);
  void elegirProfesion(String p) => setState(() => profesion = p);
  void elegirGusto(String g) => setState(() => gusto = g);
  void anterior() => setState(() => actual = (actual - 1).clamp(0, total - 1));

  Future<void> siguiente() async {
    if (!contestada) return;
    if (actual < total - 1) return setState(() => actual++);
    final p = await SharedPreferences.getInstance();
    final s = [for (final v in sus) v!];
    await p.setString(
      clavePostest,
      jsonEncode({
        'sus': s,
        'susPuntaje': puntajeSus(s),
        'interes': [for (final v in interes) v!],
        'profesion': profesion,
        'gusto': gusto == 'Otra cosa' ? otraCosa.text.trim() : gusto,
        'fecha': DateTime.now().toIso8601String(),
      }),
    );
    if (mounted) setState(() => enviado = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B3D),
      body: Stack(fit: StackFit.expand, children: [
        const FondoPodio(),
        SafeArea(
          child: LayoutBuilder(builder: (context, c) {
            final ancho = c.maxWidth >= 700;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Column(children: [
                    Row(children: [
                      BotonRegresar(compacto: !ancho),
                      const Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('ÚLTIMA MISIÓN', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 28, color: Color(0xFFFFD54F))),
                        ),
                      ),
                      SizedBox(width: ancho ? 120 : 44),
                    ]),
                    const SizedBox(height: 12),
                    if (enviado) _gracias() else if (tipo == _Tipo.intro) _intro(ancho) else _pregunta(ancho),
                  ]),
                ),
              ),
            );
          }),
        ),
      ]),
    );
  }

  Widget _caja(Widget hijo) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFFFD54F), width: 4)),
        child: hijo,
      );

  Widget _intro(bool ancho) => _caja(Column(children: [
        const Zati(size: 130),
        const SizedBox(height: 8),
        const Text('Explora Ciencia y Tecnología',
            textAlign: TextAlign.center, style: TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Color(0xFF5E35B1))),
        const SizedBox(height: 8),
        const Text(
          '¡Llegaste a la última misión! Esta plataforma se llama Explora Ciencia y Tecnología, '
          'donde viajaste conmigo por el observatorio, el taller de profesiones y el museo.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF3B1F6E), height: 1.3),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16)),
          child: const Text(
            'Lee cada frase y toca la carita que diga qué tan de acuerdo estás. '
            'No es un examen: no hay respuestas buenas ni malas.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF6D4C00)),
          ),
        ),
        const SizedBox(height: 16),
        _botonSiguiente('¡Empezar!', Icons.play_arrow_rounded),
      ]));

  Widget _gracias() => Column(children: [
        const Zati(size: 150),
        const SizedBox(height: 10),
        const Text('¡Gracias por contarnos!', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'LilitaOne', fontSize: 30, color: Colors.white)),
        const SizedBox(height: 6),
        const Text('Tus respuestas ayudan a que más niñas y niños de la Sierra descubran la ciencia.',
            textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2DB84C), padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14)),
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.emoji_events_rounded),
          label: const Text('Volver a mis logros', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
        ),
      ]);

  Widget _botonSiguiente(String texto, IconData icono) => FilledButton.icon(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF7C4DFF), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
        onPressed: contestada ? siguiente : null,
        icon: Icon(icono),
        label: Text(texto, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
      );

  Widget _pregunta(bool ancho) {
    final escala = tipo == _Tipo.sus || tipo == _Tipo.interes;
    final titulo = switch (tipo) {
      _Tipo.sus => preguntasSus[indice],
      _Tipo.interes => preguntasInteres[indice],
      _Tipo.profesion => '¿Qué profesión relacionada con la ciencia o la tecnología te llamó más la atención?',
      _ => '¿Qué fue lo que más te gustó de Explora Ciencia y Tecnología?',
    };
    return Column(children: [
      Text('Pregunta $actual de ${total - 1}', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: LinearProgressIndicator(value: actual / (total - 1), minHeight: 10, backgroundColor: Colors.white24, color: const Color(0xFFFFD54F)),
      ),
      const SizedBox(height: 14),
      _caja(Column(children: [
        Text(titulo, textAlign: TextAlign.center, style: TextStyle(fontFamily: 'LilitaOne', fontSize: ancho ? 26 : 22, color: const Color(0xFF3B1F6E))),
        const SizedBox(height: 16),
        if (escala) _escala(ancho, tipo == _Tipo.sus ? respuestasSus : respuestasInteres),
        if (tipo == _Tipo.profesion) _profesiones(),
        if (tipo == _Tipo.gusto) _gustos(),
        const SizedBox(height: 18),
        Row(children: [
          if (actual > 1) TextButton.icon(onPressed: anterior, icon: const Icon(Icons.arrow_back_rounded), label: const Text('Anterior')),
          const Spacer(),
          _botonSiguiente(actual == total - 1 ? 'Enviar' : 'Siguiente', actual == total - 1 ? Icons.send_rounded : Icons.arrow_forward_rounded),
        ]),
      ])),
    ]);
  }

  Widget _escala(bool ancho, List<String> textos) {
    Widget opcion(int i) {
      final sel = valorActual == i + 1;
      final (icono, color) = caritas[i];
      final carita = AnimatedScale(scale: sel ? 1.15 : 1, duration: const Duration(milliseconds: 200), child: Icon(icono, color: color, size: ancho ? 52 : 40));
      final texto = Text(textos[i],
          textAlign: ancho ? TextAlign.center : TextAlign.start,
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: ancho ? 14.5 : 16, color: const Color(0xFF3B1F6E), height: 1.1));
      return Tooltip(
        message: textos[i],
        child: GestureDetector(
          onTap: () => responder(i + 1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: sel ? color.withValues(alpha: 0.18) : const Color(0xFFF5F3FA),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: sel ? color : Colors.black12, width: 3),
            ),
            child: ancho
                ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [carita, const SizedBox(height: 6), texto])
                : Row(children: [carita, const SizedBox(width: 12), Expanded(child: texto)]),
          ),
        ),
      );
    }

    return ancho
        ? IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (var i = 0; i < 5; i++) Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 5), child: opcion(i))),
            ]),
          )
        : Column(children: [for (var i = 0; i < 5; i++) Padding(padding: const EdgeInsets.only(bottom: 8), child: opcion(i))]);
  }

  Widget _profesiones() {
    final orden = [
      for (final n in favoritas)
        for (final p in profesiones)
          if (p.nombre == n) p,
      for (final p in profesiones)
        if (!favoritas.contains(p.nombre)) p,
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (favoritas.isNotEmpty)
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text('Las primeras son las de tu caja de herramientas.', style: TextStyle(color: Color(0xFF6D5A8A), fontWeight: FontWeight.w700)),
        ),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final p in orden)
          ChoiceChip(
            avatar: Text(p.emoji),
            label: Text(p.nombre, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF3B1F6E))),
            backgroundColor: const Color(0xFFF5F3FA),
            checkmarkColor: const Color(0xFF3B1F6E),
            selected: profesion == p.nombre,
            selectedColor: p.color.withValues(alpha: 0.3),
            side: BorderSide(color: favoritas.contains(p.nombre) ? const Color(0xFFFFB300) : Colors.black12, width: 2),
            onSelected: (_) => elegirProfesion(p.nombre),
          ),
      ]),
    ]);
  }

  Widget _gustos() => Column(children: [
        Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
          for (final (t, i) in opcionesGusto)
            ChoiceChip(
              avatar: Icon(i, size: 20, color: const Color(0xFF7C4DFF)),
              label: Text(t, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF3B1F6E))),
              backgroundColor: const Color(0xFFF5F3FA),
              selectedColor: const Color(0xFFFFE082),
              checkmarkColor: const Color(0xFF3B1F6E),
              side: const BorderSide(color: Colors.black12, width: 2),
              selected: gusto == t,
              onSelected: (_) => elegirGusto(t),
            ),
        ]),
        if (gusto == 'Otra cosa')
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: TextField(
              controller: otraCosa,
              maxLength: 120,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(hintText: 'Escribe qué te gustó', border: OutlineInputBorder()),
            ),
          ),
      ]);
}
