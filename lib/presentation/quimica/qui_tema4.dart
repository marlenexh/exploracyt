import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../biology/temas/aventura_cuidado.dart' show AfirmacionVF, FaseVerdaderoFalso;
import 'fondos_qui.dart';
import 'q4_cocina.dart';
import 'q4_coccion.dart';
import 'q4_conservacion.dart';
import 'q4_conservacion_juegos.dart';
import 'q4_descomposicion.dart';
import 'q4_manzana.dart';

/// Química · Tema 4: Cocción y descomposición de los alimentos.

const _c1 = Color(0xFFFB8C00);
const _c2 = Color(0xFF7CB342);
const _c3 = Color(0xFF1E88E5);
const _ci = Color(0xFFE65100);

final quiTema4 = TemaBio(
  numero: 4,
  fuente: fuentesQui[4],
  mundo: 'qui',
  estilo: estiloQui(FondoQui.cocina),
  titulo: 'Cocción y descomposición de los alimentos',
  saludo:
      'En la cocina ocurren muchas transformaciones: cocinamos los alimentos para que sean seguros y sabrosos, y los conservamos para que no se echen a perder. ¡Ponte el mandil de científico!',
  misionDelTema:
      'El comedor de la escuela necesita un Chef Científico que sepa cocinar con seguridad y conservar los alimentos. Investiga el efecto de la temperatura y el tiempo.',
  color: _ci,
  insignia: 'Chef Científico',
  emojiInsignia: '👩‍🍳',
  emojisPanel: const ['🍲', '🍞', '🧊', '🧂', '🦠'],
  videos: const {
    'coccion_1': 'assets/videos/coccion_alimentos.mp4',
    'coccion_2': 'assets/videos/coccion_descomposicion.mp4',
    'coccion_3': 'assets/videos/coccion_conservacion.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'La cocción',
      emoji: '🍲',
      color: _c1,
      intro: '¿Por qué cocinamos los alimentos? ¡El calor y el tiempo los transforman!',
      mensajeFinal: '¡Cocinas con ciencia!',
      pasos: [
        PasoBio('¿Qué sucede al cocinar?', TipoPasoBio.explicacion, 'q4_m1_exp', (a) => ExplicaCoccion(actividad: a, color: _c1)),
        PasoBio('Experimentando con el calor', TipoPasoBio.laboratorio, 'q4_m1_lab', (a) => LabCalor(actividad: a, color: _c1)),
        PasoBio('Chef a tiempo', TipoPasoBio.juego, 'q4_m1_juego', (a) => juegoChefTiempo(a, color: _c1)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q4_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    FaseMini(
                      'Adivina la palabra de la cocina: toca las letras. ¡No dejes que la olla se desborde!',
                      (fin) => FaseAhorcado(palabras: palabrasCoccion, onCompleto: fin, color: _c1),
                    ),
                    FaseMini(
                      'Lee cada frase y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c1,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF(
                              'Cocinar es aplicar calor a un alimento durante un tiempo.', true, 'Así se transforman su color, textura, olor y sabor.', '🔥🍲'),
                          AfirmacionVF('La temperatura se mide en kilogramos.', false, 'Se mide en grados Celsius (°C) con un termómetro.', '🌡️⚖️'),
                          AfirmacionVF('Derretir mantequilla es un cambio químico.', false, 'Es físico: solo pasa de sólido a líquido.', '🧈🔥'),
                          AfirmacionVF('Al tostar pan se forman sustancias nuevas.', true, 'Cambian su color, olor y sabor: es un cambio químico.', '🍞🔥'),
                          AfirmacionVF(
                              'Cortar los alimentos en trozos chicos hace que se cocinen más rápido.', true, 'El calor llega antes al centro.', '🔪🥔'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Sabes qué pasa al cocinar los alimentos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Descomposición y conservación',
      emoji: '🦠',
      color: _c2,
      intro: '¿Por qué se echan a perder los alimentos? ¿Cómo los conservamos? ¡Investiga!',
      mensajeFinal: '¡Sabes por qué se descomponen los alimentos y cómo conservarlos!',
      pasos: [
        PasoBio('¿Qué es la descomposición?', TipoPasoBio.explicacion, 'q4_m2_exp', (a) => MaquinaTiempo(actividad: a, color: _c2)),
        PasoBio('La manzana que se oxida', TipoPasoBio.laboratorio, 'q4_m2_manzana', (a) => LabManzanaOxidada(actividad: a, color: _c2)),
        PasoBio('Las cámaras experimentales', TipoPasoBio.laboratorio, 'q4_m3_lab', (a) => labCamaras(a, color: _c3)),
        PasoBio('La fábrica de conservación', TipoPasoBio.juego, 'q4_m3_juego', (a) => juegoFabricaConservacion(a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q4_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    FaseMini(
                      'Sopa de letras: toca la primera y la última letra de cada palabra escondida.',
                      (fin) => FaseSopaLetras(onCompleto: fin, color: _c2),
                    ),
                    FaseMini(
                      'Crucigrama: elige una pista y escribe la palabra con las letras.',
                      (fin) => FaseCrucigrama(onCompleto: fin, color: _c3),
                    ),
                  ],
                  mensajeFinal: 'Entiendes la descomposición y cómo evitarla.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La cocina comunitaria',
      emoji: '🏆',
      color: Color(0xFF6A1B9A),
      intro: '¡Explorador! Hoy prepararemos una deliciosa comida para nuestra comunidad. Tenemos muchos ingredientes, pero debemos descubrir '
          'cuáles podemos utilizar, cómo cocinarlos y cómo conservar los que nos sobren. ¡Utiliza tus conocimientos de química para que ningún '
          'alimento se desperdicie!',
      mensajeFinal: '¡La comunidad comió delicioso y nada se desperdició!',
      pasos: [
        PasoBio('La cocina comunitaria', TipoPasoBio.juego, 'q4_int_juego', (a) => juegoCocinaComunitaria(a)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'q4_m3_video',
            (a) =>
                video(a, clave: 'coccion_3', titulo: 'Video: conservar alimentos', tema: 'métodos de conservación', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Supercerebro de la cocina',
            TipoPasoBio.reto,
            'q4_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF6A1B9A),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué hace que un alimento se descomponga?',
                          opciones: ['Microorganismos como bacterias y hongos', 'La luz de la luna', 'El color del plato'],
                          correcta: 0,
                          explicacion: 'Se alimentan de él.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué acelera la descomposición?',
                          opciones: ['Calor y humedad', 'Frío y sequedad', 'Sal'],
                          correcta: 0,
                          explicacion: 'Los microbios crecen rápido así.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué método usa la cecina?',
                          opciones: ['Salado y secado', 'Congelación', 'Enlatado'],
                          correcta: 0,
                          explicacion: 'La sal le quita el agua.'),
                      PreguntaQuiz(
                          pregunta: '¿La cocción es un cambio…?',
                          opciones: ['Permanente', 'Temporal', 'De estado'],
                          correcta: 0,
                          explicacion: 'El alimento no vuelve a estar crudo.'),
                    ], color: const Color(0xFF6A1B9A), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Chef Científico»!',
                )),
      ],
    ),
  ],
);
