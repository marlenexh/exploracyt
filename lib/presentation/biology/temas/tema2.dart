import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/juego_celula_viva.dart' show JuegoCelulaViva;
import '../../minijuegos/minijuegos.dart' show juegoPlataformaCelulas;
import 'fabrica.dart';
import 'celulas_3d.dart';
import 'ejemplos_unipluri.dart';
import 'ilustraciones.dart';
import 'intro_celula_tejido.dart';
import 'juegos_celulas.dart';
import 'motor.dart';
import 'simulaciones.dart';

/// Tema 2 · El mundo de las células.

const _c1 = Color(0xFFE0608B);
const _c2 = Color(0xFF43A047);
const _c3 = Color(0xFF7E57C2);
const _ci = Color(0xFF00897B);

final tema2 = TemaBio(
  numero: 2,
  titulo: 'El mundo de las células',
  saludo:
      'Todos los seres vivos están hechos de pedacitos tan pequeños que no los vemos a simple vista: las células. ¡Vamos a descubrir qué son, cómo son y por qué son tan importantes!',
  misionDelTema:
      'El Laboratorio de la Vida recibió muestras misteriosas. Usa el microscopio y descubre de qué están hechos los seres vivos para resolver el misterio.',
  color: _ci,
  estilo: estiloBio(FondoBio.celulas),
  insignia: 'Explorador de las Células',
  emojiInsignia: '🔬',
  emojisPanel: const ['🦠', '🧫', '🌿', '🧅', '🧬'],
  videos: const {
    'celulas_1': 'assets/videos/celulas_que_son.mp4',
    'celulas_2': 'assets/videos/celulas_animal_vegetal.mp4',
    'celulas_3': 'assets/videos/celulas_importancia.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: '¿Qué es una célula?',
      emoji: '🧫',
      color: _c1,
      intro: '¡Las muestras del laboratorio están hechas de algo muy pequeño! Descubramos qué es una célula.',
      mensajeFinal: '¡Ya sabes qué es una célula y cuáles son sus partes!',
      pasos: [
        PasoBio(
            '¿Qué es una célula?',
            TipoPasoBio.explicacion,
            't2_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. La célula',
                  titulo: '¿Qué es una célula?',
                  color: _c1,
                  il: ilCelulaAnimal,
                  textos: const [
                    'La célula es la parte más pequeña de un ser vivo que tiene vida. Es como un ladrillito: todos los seres vivos están formados por una o muchas células.',
                    'Cada célula hace las funciones de la vida: se nutre (toma alimento), crece, se reproduce (forma nuevas células) y responde a lo que pasa a su alrededor.',
                    'La membrana deja entrar el alimento y el oxígeno y saca los desechos. En el citoplasma ocurren muchas tareas, y el núcleo es el centro de control que da las órdenes.',
                  ],
                  izquierda: const [
                    Parte('membrana', 'Membrana', '(la envoltura)', '🫧', _c1,
                        'Es como la piel de la célula: la protege y decide qué entra y qué sale, como el alimento, el agua y el oxígeno.'),
                    Parte('citoplasma', 'Citoplasma', '(el relleno)', '💧', Color(0xFF29B6F6),
                        'Es un líquido parecido a una gelatina donde flotan las demás partes y donde se hacen muchas tareas de la célula.'),
                  ],
                  derecha: const [
                    Parte('nucleo', 'Núcleo', '(el centro de control)', '🧠', _c3,
                        'Guarda la información de la célula (el ADN) y controla todo lo que hace, como cuándo crecer o dividirse.'),
                    Parte('mitocondria', 'Mitocondrias', '(fábricas de energía)', '⚡', Color(0xFFFF7043),
                        'Usan el alimento y el oxígeno para producir la energía que la célula necesita.'),
                    Parte('vacuola', 'Vacuolas', '(bodeguitas)', '🫙', Color(0xFF26C6DA), 'Pequeñas bolsitas que guardan agua, alimento o desechos.'),
                  ],
                  resaltar: const {
                    1: {'mitocondria'},
                    2: {'membrana', 'nucleo', 'citoplasma'},
                  },
                  mensajeFinal: '¡Conociste las partes de la célula! Ahora veamos sus características.',
                  introduccion: (seguir) => IntroCelulaTejido(seguir: seguir, color: _c1),
                )),
        PasoBio(
            'Atrapa lo que tiene células',
            TipoPasoBio.juego,
            't2_m1_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa lo que tiene células',
                  instrucciones: 'Mueve la lupa con tu dedo. Atrapa solo los seres vivos (¡están hechos de células!) y deja caer las cosas sin vida.',
                  color: _c1,
                  recolector: '🔍',
                  cosas: const [
                    CosaQueCae('🐶', true),
                    CosaQueCae('🌻', true),
                    CosaQueCae('🍄', true),
                    CosaQueCae('🐟', true),
                    CosaQueCae('🌳', true),
                    CosaQueCae('🐞', true),
                    CosaQueCae('🪨', false, mensaje: 'Una piedra no es un ser vivo: no tiene células.'),
                    CosaQueCae('☁️', false, mensaje: 'Una nube es agua, no un ser vivo.'),
                    CosaQueCae('🪙', false, mensaje: 'Una moneda es de metal: no tiene células.'),
                    CosaQueCae('🧸', false, mensaje: 'Un juguete no está vivo.'),
                  ],
                  mensajeFinal: '¡Todos los seres vivos están formados por células!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't2_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilCelulaAnimal, const {'membrana': 'Membrana', 'citoplasma': 'Citoplasma', 'nucleo': 'Núcleo', 'mitocondria': 'Mitocondria'},
                        color: _c1),
                    faseRelacionar(const [
                      ('Membrana', 'Protege a la célula y decide qué entra y qué sale.'),
                      ('Citoplasma', 'Líquido donde flotan las partes de la célula.'),
                      ('Núcleo', 'Centro de control que guarda la información.'),
                      ('Mitocondria', 'Produce la energía que necesita la célula.'),
                    ], color: _c1),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es una célula?',
                        opciones: ['La parte más pequeña de un ser vivo que tiene vida', 'Un tipo de piedra', 'Un órgano del cuerpo'],
                        correcta: 0,
                        explicacion: 'Todos los seres vivos están formados por células.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué necesitamos un microscopio para ver las células?',
                        opciones: ['Porque son de colores', 'Porque son muy pequeñas', 'Porque están escondidas'],
                        correcta: 1,
                        explicacion: 'La mayoría de las células son microscópicas.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Nombraste las partes de la célula, conoces su función y sabes qué es una célula.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Tipos de células',
      emoji: '🌿',
      color: _c2,
      intro: 'Hay células animales y vegetales, y seres de una o de muchas células. ¡Obsérvalas!',
      mensajeFinal: '¡Conoces los tipos de células!',
      pasos: [
        PasoBio('Diferencias en 3D', TipoPasoBio.simulacion, 't2_m2_clas', (a) => SimCelulas3D(actividad: a, color: _c2)),
        PasoBio('Observa al microscopio', TipoPasoBio.laboratorio, 't2_m2_micro', (a) => SimMicroscopioCelulas(actividad: a, animalVegetal: true)),
        PasoBio(
            '¿Una o muchas?',
            TipoPasoBio.juego,
            't2_m3_clas',
            (a) => EjemplosUniPluri(
                  color: _c3,
                  juego: clasificar(
                    a,
                    seccion: '2. Clasifica',
                    titulo: '¿Una o muchas células?',
                    color: _c3,
                    instruccion: 'Ahora analiza otros seres vivos. Arrastra cada uno al grupo correcto.',
                    grupos: const [GrupoClasificar('Unicelulares', '🦠', Color(0xFF8E24AA)), GrupoClasificar('Pluricelulares', '🌳', _c2)],
                    items: const [
                      ItemClasificar('🟢', 'Euglena', 0, 'La euglena es una sola célula verde que nada en el agua.'),
                      ItemClasificar('🥛', 'Bacteria del yogur', 0, 'Las bacterias son unicelulares.'),
                      ItemClasificar('💠', 'Diatomea', 0, 'Es un alga diminuta de una sola célula con una cubierta de vidrio.'),
                      ItemClasificar('🧫', 'Bacteria de la tos', 0, 'Aunque cause enfermedades, sigue siendo una sola célula.'),
                      ItemClasificar('🪱', 'Lombriz', 1, 'La lombriz tiene muchísimas células.'),
                      ItemClasificar('🐟', 'Pez', 1, 'Los animales son pluricelulares.'),
                      ItemClasificar('🌹', 'Rosal', 1, 'Las plantas tienen muchas células.'),
                      ItemClasificar('🐸', 'Rana', 1, 'La rana tiene tejidos y órganos: es pluricelular.'),
                    ],
                    mensajeFinal: 'Hay seres vivos de una sola célula y otros de muchísimas.',
                  ),
                )),
        PasoBio('Pon a prueba lo que aprendiste', TipoPasoBio.reto, 't2_m2_mini', (a) => RompecabezasCelulas(actividad: a, color: _c2)),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La feria de ciencias',
      emoji: '🏆',
      color: Color(0xFFFF8A00),
      intro: '¡Último desafío! Primero mantén vivas una célula animal y una vegetal; después ayuda a Mateo con su proyecto de la feria de ciencias.',
      mensajeFinal: '¡Resolviste el misterio de las muestras!',
      pasos: [
        PasoBio('¡Mantén viva tu célula!', TipoPasoBio.juego, 't2_int_celula', (a) => JuegoCelulaViva(actividad: a)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't2_m3_video',
            (a) => video(a,
                clave: 'celulas_3',
                titulo: 'Video: la importancia de las células',
                tema: 'por qué las células son importantes',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Supercerebro de células',
            TipoPasoBio.reto,
            't2_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFFF8A00),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué parte de la célula es su centro de control?',
                        opciones: ['El núcleo', 'La membrana', 'La vacuola'],
                        correcta: 0,
                        explicacion: 'El núcleo guarda la información y da las órdenes.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuál de estos es un ser unicelular?',
                        opciones: ['Un gato', 'Una bacteria', 'Un árbol'],
                        correcta: 1,
                        explicacion: 'Las bacterias tienen una sola célula.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué forma un grupo de células iguales que trabajan juntas?',
                        opciones: ['Un sistema', 'Un tejido', 'Un organismo'],
                        correcta: 1,
                        explicacion: 'Las células forman tejidos.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué tienen las células vegetales que les da una forma firme?',
                        opciones: ['La pared celular', 'Las mitocondrias', 'El núcleo'],
                        correcta: 0,
                        explicacion: 'La pared celular da forma y soporte.',
                      ),
                    ], color: const Color(0xFFFF8A00), instruccion: 'Demuestra todo lo que sabes de las células.'),
                  ],
                  mensajeFinal: '¡Ya sabes muchísimo de las células!',
                )),
      ],
    ),
  ],
);
