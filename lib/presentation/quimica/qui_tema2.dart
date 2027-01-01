import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'fondos_qui.dart';
import 'ilustraciones_qui.dart';
import 'q2_aire.dart';
import 'q2_masa_calor.dart';
import 'sim_3d_estados.dart';

/// Química · Tema 2: Los gases y sus propiedades.

const _c1 = Color(0xFF039BE5);
const _c2 = Color(0xFF7E57C2);
const _c3 = Color(0xFF00897B);
const _c4 = Color(0xFFEF6C00);
const _ci = Color(0xFF0277BD);

final quiTema2 = TemaBio(
  numero: 2,
  fuente: fuentesQui[2],
  mundo: 'qui',
  estilo: estiloQui(FondoQui.gases),
  titulo: 'Los gases y sus propiedades',
  saludo:
      'No los vemos, pero los gases están en todas partes: el aire que respiras, el gas de la estufa, las burbujas del refresco. ¡Vamos a descubrir cómo se comportan!',
  misionDelTema: 'La feria del pueblo necesita inflar su globo aerostático. Investiga las propiedades de los gases para lograr que se eleve.',
  color: _ci,
  insignia: 'Explorador de los Gases',
  emojiInsignia: '🎈',
  emojisPanel: const ['💨', '🫧', '🛞', '🌬️', '☁️'],
  videos: const {
    'gases_1': 'assets/videos/gases_que_son.mp4',
    'gases_2': 'assets/videos/gases_propiedades.mp4',
    'gases_3': 'assets/videos/gases_vida_diaria.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'El aire es un gas',
      emoji: '🌬️',
      color: _c1,
      intro:
          'No lo vemos, pero nos rodea. El aire es una mezcla de gases: casi todo es nitrógeno y oxígeno, el gas que respiramos. ¿De qué color es? ¿Se puede agarrar? ¡Usa tus sentidos!',
      mensajeFinal: '¡Comprobaste que el aire es un gas!',
      pasos: [
        PasoBio('¿Cómo es el aire?', TipoPasoBio.explicacion, 'q2_m1_exp', (a) => CaracteristicasAire(actividad: a, color: _c1)),
        PasoBio('El vaso que no se moja', TipoPasoBio.simulacion, 'q2_m1_sim', (a) => SimVasoAgua(actividad: a, color: _c1)),
        PasoBio('Las partículas en 3D', TipoPasoBio.simulacion, 'q2_m2_3d', (a) => SimEstados3D(actividad: a, color: _c2)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q2_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Por qué decimos que el aire es incoloro?',
                        opciones: ['Porque no tiene color', 'Porque es azul', 'Porque no existe'],
                        correcta: 0,
                        explicacion: 'Lo vemos transparente aunque esté en todas partes.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué no puedes agarrar el aire con la mano?',
                        opciones: ['Porque es un gas sin forma propia y se escapa', 'Porque es muy pesado', 'Porque está caliente'],
                        correcta: 0,
                        explicacion: 'Los gases no tienen forma propia: no se pueden asir.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Dónde podemos guardar aire?',
                        opciones: ['En un globo o una llanta', 'En la palma de la mano', 'En ningún lugar'],
                        correcta: 0,
                        explicacion: 'El aire ocupa espacio dentro de los recipientes cerrados.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Describes las características del aire.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Los gases tienen masa y se expanden',
      emoji: '⚖️',
      color: _c3,
      intro: '¿El aire pesa? ¿Qué le pasa cuando lo calientas? ¡Experimenta!',
      mensajeFinal: '¡Sabes que los gases tienen masa y se expanden con el calor!',
      pasos: [
        PasoBio('La balanza', TipoPasoBio.simulacion, 'q2_m3_sim', (a) => SimBalanza(actividad: a, color: _c3)),
        PasoBio(
            'La expansión',
            TipoPasoBio.explicacion,
            'q2_m4_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Expansión',
                  titulo: 'El calor y los gases',
                  color: _c4,
                  il: ilGases,
                  textos: const [
                    'Cuando un gas se calienta, sus partículas se mueven más rápido, chocan con más fuerza y se separan: el gas ocupa más espacio. A esto se le llama expansión.',
                    'Cuando el gas se enfría, sus partículas se mueven más lento y se acercan: el gas ocupa menos espacio. Se contrae.',
                    '¡Ojo! Al expandirse NO aparece más gas: la cantidad de materia (las partículas y su masa) es la misma. Solo cambia el espacio que ocupa.',
                    'La temperatura nos dice qué tan caliente o frío está algo. Se mide en grados Celsius (°C): el agua se congela a 0 °C y hierve a 100 °C.',
                  ],
                  izquierda: const [
                    Parte('expansion', 'Expansión', '(con calor)', '🎈', Color(0xFFFF7043), 'Las partículas se separan y el gas ocupa más espacio.'),
                    Parte('masa', 'Misma masa', '(misma materia)', '⚖️', Color(0xFF00897B), 'No entra ni sale aire: solo se expande.'),
                  ],
                  derecha: const [
                    Parte('volumen', 'Contracción', '(con frío)', '🫙', Color(0xFF29B6F6), 'Las partículas se juntan y el gas ocupa menos espacio.'),
                  ],
                  resaltar: const {
                    0: {'expansion'},
                    1: {'volumen'},
                    2: {'masa'},
                  },
                  mensajeFinal: '¡Calienta la botella!',
                )),
        PasoBio('La botella y el globo', TipoPasoBio.simulacion, 'q2_m4_sim', (a) => SimExpansion(actividad: a, color: _c4)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q2_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Con qué instrumento medimos la masa?',
                        opciones: ['Con una balanza', 'Con un termómetro', 'Con una regla'],
                        correcta: 0,
                        explicacion: 'La balanza o báscula mide la masa en gramos o kilogramos.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Un balón desinflado pesa 420 g. Si lo inflas, ¿cuánto podría pesar?',
                        opciones: ['431 g', '420 g', '400 g'],
                        correcta: 0,
                        explicacion: 'El aire que entra tiene masa, por eso pesa un poco más.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes que los gases tienen masa.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El globo de la feria',
      emoji: '🏆',
      color: _c4,
      intro: '¿Qué le pasa a un gas cuando lo calientas o lo enfrías? ¿Aparece más aire? ¡Experimenta!',
      mensajeFinal: '¡Eres Explorador de los Gases!',
      pasos: [
        PasoBio('Video del tema', TipoPasoBio.video, 'q2_m1_video',
            (a) => video(a, clave: 'gases_3', titulo: 'Video: gases en casa', tema: 'los gases que nos rodean', siguiente: '¡A jugar!')),
        PasoBio('Reto final: el globo de la feria', TipoPasoBio.reto, 'q2_m4_reto', (a) => RetoGloboFeria(actividad: a, color: _ci)),
      ],
    ),
  ],
);
