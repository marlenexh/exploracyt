import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../game_widgets.dart' show Zati;
import 'mis_descubrimientos_screen.dart' show FondoPodio;
import 'test_intereses_screen.dart' show BotonRegresar;

/// Respuestas del cuestionario final (postest de interés y motivación).
const clavePostest = 'postest_vocacion';

/// Las afirmaciones del cuestionario final. Se contestan con 5 caritas.
const preguntasPostest = [
  'Me gusta aprender ciencia.',
  'Me gusta aprender sobre tecnología.',
  'Me gustaría estudiar una carrera de ciencia o tecnología.',
  'Creo que puedo ser científica o científico cuando sea grande.',
  'Las actividades de la plataforma me parecieron divertidas.',
  'Ahora sé más de lo que hacen las personas que trabajan en ciencia.',
  'Quiero seguir explorando la ciencia en mi comunidad.',
  'Le recomendaría la plataforma a mis amigas y amigos.',
];

/// Las 5 respuestas, de menos a más.
const caritasPostest = [
  ('Nada', Icons.sentiment_very_dissatisfied_rounded, Color(0xFFE53935)),
  ('Poco', Icons.sentiment_dissatisfied_rounded, Color(0xFFFF7043)),
  ('Más o menos', Icons.sentiment_neutral_rounded, Color(0xFFFFB300)),
  ('Mucho', Icons.sentiment_satisfied_rounded, Color(0xFF7CB342)),
  ('¡Muchísimo!', Icons.sentiment_very_satisfied_rounded, Color(0xFF2E7D32)),
];

const mundosPostest = ['Biología', 'Química', 'Física', 'Electrónica', 'Inteligencia Artificial', 'Programación'];

/// «Última misión: ¿qué te pareció el viaje?»
class PostestScreen extends StatefulWidget {
  const PostestScreen({super.key});
  @override
  State<PostestScreen> createState() => PostestScreenState();
}

class PostestScreenState extends State<PostestScreen> {
  /// Respuesta de cada afirmación (1 a 5).
  final respuestas = List<int?>.filled(preguntasPostest.length, null);
  String? mundo;

  /// Pregunta que se ve (la última es la del mundo favorito).
  int actual = 0;
  bool enviado = false;

  int get total => preguntasPostest.length + 1;
  bool get esMundo => actual == preguntasPostest.length;
  bool get contestada => esMundo ? mundo != null : respuestas[actual] != null;

  void responder(int valor) => setState(() => respuestas[actual] = valor);
  void elegirMundo(String m) => setState(() => mundo = m);
  void anterior() => setState(() => actual = (actual - 1).clamp(0, total - 1));

  Future<void> siguiente() async {
    if (!contestada) return;
    if (actual < total - 1) return setState(() => actual++);
    final p = await SharedPreferences.getInstance();
    await p.setString(
        clavePostest, jsonEncode({'respuestas': respuestas, 'preguntas': preguntasPostest, 'mundo': mundo, 'fecha': DateTime.now().toIso8601String()}));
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
                  constraints: const BoxConstraints(maxWidth: 900),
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
                    if (enviado) _gracias() else _pregunta(ancho),
                  ]),
                ),
              ),
            );
          }),
        ),
      ]),
    );
  }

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

  Widget _pregunta(bool ancho) {
    return Column(children: [
      Text('Pregunta ${actual + 1} de $total', style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: LinearProgressIndicator(value: (actual + 1) / total, minHeight: 10, backgroundColor: Colors.white24, color: const Color(0xFFFFD54F)),
      ),
      const SizedBox(height: 14),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFFFD54F), width: 4),
        ),
        child: Column(children: [
          Text(esMundo ? '¿Qué mundo te gustó más?' : preguntasPostest[actual],
              textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'LilitaOne', fontSize: 26, color: Color(0xFF3B1F6E))),
          if (!esMundo)
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text('¿Qué tanto estás de acuerdo?', style: TextStyle(color: Color(0xFF6D5A8A), fontWeight: FontWeight.w700)),
            ),
          const SizedBox(height: 16),
          if (esMundo)
            Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: [
              for (final m in mundosPostest)
                ChoiceChip(
                  label: Text(m, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  selected: mundo == m,
                  onSelected: (_) => elegirMundo(m),
                ),
            ])
          else
            Wrap(spacing: ancho ? 14 : 4, runSpacing: 10, alignment: WrapAlignment.center, children: [
              for (var i = 0; i < caritasPostest.length; i++)
                Tooltip(
                  message: caritasPostest[i].$1,
                  child: GestureDetector(
                    onTap: () => responder(i + 1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: ancho ? 120 : 56,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: respuestas[actual] == i + 1 ? caritasPostest[i].$3.withValues(alpha: 0.18) : const Color(0xFFF5F3FA),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: respuestas[actual] == i + 1 ? caritasPostest[i].$3 : Colors.black12, width: 3),
                      ),
                      child: Column(children: [
                        AnimatedScale(
                          scale: respuestas[actual] == i + 1 ? 1.2 : 1,
                          duration: const Duration(milliseconds: 200),
                          child: Icon(caritasPostest[i].$2, color: caritasPostest[i].$3, size: ancho ? 54 : 38),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(caritasPostest[i].$1,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontWeight: FontWeight.w900, fontSize: ancho ? 14 : 11, color: const Color(0xFF3B1F6E))),
                        ),
                      ]),
                    ),
                  ),
                ),
            ]),
          const SizedBox(height: 18),
          Row(children: [
            if (actual > 0) TextButton.icon(onPressed: anterior, icon: const Icon(Icons.arrow_back_rounded), label: const Text('Anterior')),
            const Spacer(),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFF7C4DFF), padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
              onPressed: contestada ? siguiente : null,
              icon: Icon(actual == total - 1 ? Icons.send_rounded : Icons.arrow_forward_rounded),
              label: Text(actual == total - 1 ? 'Enviar' : 'Siguiente', style: const TextStyle(fontWeight: FontWeight.w900)),
            ),
          ]),
        ]),
      ),
    ]);
  }
}
