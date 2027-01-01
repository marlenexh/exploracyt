import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'fondos_ia.dart';
import 'ilustraciones_ia.dart';
import 'sims_ia.dart';

/// Inteligencia Artificial · Tema 2: Encuentra el patrón.

const _c1 = Color(0xFFF57C00);
const _c2 = Color(0xFF00897B);
const _c3 = Color(0xFF1E88E5);
const _ci = Color(0xFFEF6C00);

final iaTema2 = TemaBio(
  numero: 2,
  fuente: fuentesIa[2],
  mundo: 'ia',
  estilo: estiloIA(FondoIA.patrones),
  titulo: 'Encuentra el patrón',
  saludo:
      'Reconoces a tu mejor amigo aunque lleve gorra o lentes. ¡Tu cerebro es experto en encontrar patrones! Vamos a descubrir cómo observamos características, semejanzas y patrones… y cómo lo hacen las máquinas.',
  misionDelTema:
      'El museo de la ciudad perdió las fichas de sus colecciones. Usa tu ojo de detective para encontrar características, semejanzas y patrones, y enséñale a la computadora del museo a reconocerlos.',
  color: _ci,
  insignia: 'Detective de Patrones',
  emojiInsignia: '🔍',
  emojisPanel: const ['🔺', '🔵', '🔍', '🧩', '🖼️'],
  videos: const {
    'patrones_1': 'assets/videos/patrones_caracteristicas.mp4',
    'patrones_2': 'assets/videos/patrones_secuencias.mp4',
    'patrones_3': 'assets/videos/patrones_maquinas.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Características y patrones',
      emoji: '🔺',
      color: _c1,
      intro: 'Descubre en qué se parecen las cosas y qué sigue en una secuencia.',
      mensajeFinal: '¡Eres un detective de patrones!',
      pasos: [
        PasoBio(
            'Características',
            TipoPasoBio.explicacion,
            'i2_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Rasgos',
                  titulo: 'Características y semejanzas',
                  color: _c1,
                  il: ilPatrones,
                  textos: const [
                    'Una característica (o rasgo) es algo que podemos observar o medir de un objeto: su forma, su color, su tamaño, su textura, el sonido que hace…',
                    'Las características nos sirven para comparar: encontrar semejanzas (en qué se parecen) y diferencias (en qué no se parecen), y así agrupar las cosas.',
                    'Para agrupar, elegimos una característica y juntamos lo que la comparte: todos los rojos, todos los redondos… Las computadoras hacen lo mismo con números: miden rasgos y los comparan.',
                  ],
                  izquierda: const [
                    Parte('forma', 'Forma', '(redondo, cuadrado…)', '🔺', Color(0xFFE53935), 'Su figura o contorno.'),
                    Parte('tamano', 'Tamaño', '(grande, chico…)', '📏', Color(0xFF6D4C41), 'Qué tan grande es.'),
                  ],
                  derecha: const [
                    Parte('color', 'Color', '(rojo, azul…)', '🎨', Color(0xFF1E88E5), 'Cómo se ve con la luz.'),
                    Parte('textura', 'Textura', '(liso, rugoso…)', '🧶', Color(0xFF8E24AA), 'Cómo se siente al tocarlo.'),
                    Parte('lupa', 'Observar', '(comparar)', '🔍', Color(0xFFF57C00), 'Buscar semejanzas y diferencias.'),
                  ],
                  resaltar: const {
                    1: {'lupa'},
                    2: {'forma', 'color'},
                  },
                  mensajeFinal: '¡Ahora agrupa por características!',
                )),
        PasoBio(
            'Agrupa por forma',
            TipoPasoBio.juego,
            'i2_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Clasifica',
                  titulo: '¿Redondo o con esquinas?',
                  color: _c1,
                  instruccion: 'Fíjate solo en la FORMA (no en el color) y arrastra cada objeto a su grupo.',
                  grupos: const [GrupoClasificar('Redondo', '⚪', Color(0xFFF57C00)), GrupoClasificar('Con esquinas', '🟥', Color(0xFF5E35B1))],
                  items: const [
                    ItemClasificar('⚽', 'Balón', 0, 'Es redondo.'),
                    ItemClasificar('🍊', 'Naranja', 0, 'Es redonda.'),
                    ItemClasificar('🪙', 'Moneda', 0, 'Es redonda.'),
                    ItemClasificar('📦', 'Caja', 1, 'Tiene esquinas.'),
                    ItemClasificar('📘', 'Libro', 1, 'Tiene esquinas.'),
                    ItemClasificar('🧀', 'Queso', 1, 'Tiene forma de triángulo.'),
                  ],
                  mensajeFinal: 'Elegiste una característica (la forma) y agrupaste: ¡así clasifica una IA!',
                )),
        PasoBio('Detective de patrones', TipoPasoBio.simulacion, 'i2_m2_sim', (a) => SimPatrones(actividad: a, color: _c2)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'i2_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué tienen en común 🍌, 🌻 y 🐥?',
                          opciones: ['Son amarillos', 'Son frutas', 'Vuelan'],
                          correcta: 0,
                          explicacion: 'Su semejanza es el color.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué es una característica?',
                          opciones: ['Algo que podemos observar o medir de un objeto', 'El nombre del dueño', 'El precio'],
                          correcta: 0,
                          explicacion: 'Forma, color, tamaño, textura…'),
                    ], color: _c1),
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué sigue? 🟡 🟣 🟣 🟡 🟣 🟣 🟡 …',
                          opciones: ['🟣', '🟡', '🔴'],
                          correcta: 0,
                          explicacion: 'Se repite: amarillo, morado, morado.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué número sigue? 5, 10, 15, 20, …', opciones: ['25', '21', '30'], correcta: 0, explicacion: 'Se suma 5 cada vez.'),
                      PreguntaQuiz(
                          pregunta: '¿Cuál no pertenece? 🍎 🍌 🥕 🍇', opciones: ['🥕', '🍌', '🍇'], correcta: 0, explicacion: 'La zanahoria es verdura.'),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes comparar por características.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Las máquinas reconocen patrones',
      emoji: '🖼️',
      color: _c3,
      intro: '¿Cómo “ve” una computadora una imagen? ¡En números!',
      mensajeFinal: '¡Sabes cómo reconoce patrones una máquina!',
      pasos: [
        PasoBio(
            'Así ve una computadora',
            TipoPasoBio.explicacion,
            'i2_m3_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Pixeles',
                  titulo: 'Así ve una computadora',
                  color: _c3,
                  il: ilPixeles,
                  textos: const [
                    'Para una computadora, una foto es una cuadrícula de muchísimos cuadritos llamados pixeles. Cada pixel es un número que dice qué color tiene.',
                    'Con esos números, una IA puede reconocer rostros, leer letras escritas a mano, encontrar enfermedades en radiografías o vigilar bosques desde satélites.',
                    'La IA busca patrones en los números: bordes, formas y colores que se repiten. Compara lo que ve con los patrones que aprendió y elige el más parecido.',
                  ],
                  izquierda: const [
                    Parte('foto', 'Imagen', '(lo que vemos)', '🐱', Color(0xFFF57C00), 'Una foto de un gato.'),
                    Parte('camara', 'Cámara', '(captura)', '📸', Color(0xFF546E7A), 'Convierte la luz en números.'),
                  ],
                  derecha: const [
                    Parte('computadora', 'Computadora', '(busca patrones)', '💻', Color(0xFF1E88E5), 'Compara los números con lo que aprendió.'),
                  ],
                  resaltar: const {
                    0: {'foto', 'camara'},
                    2: {'computadora'},
                  },
                  mensajeFinal: '¡Ahora dibuja con pixeles!',
                )),
        PasoBio('La máquina reconoce figuras', TipoPasoBio.simulacion, 'i2_m3_sim', (a) => SimPixeles(actividad: a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'i2_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué es un pixel?',
                          opciones: ['Un cuadrito de una imagen digital', 'Un tipo de robot', 'Una cámara'],
                          correcta: 0,
                          explicacion: 'Las imágenes están hechas de pixeles.'),
                      PreguntaQuiz(
                          pregunta: '¿Cómo reconoce una IA una figura?',
                          opciones: ['La compara con los patrones que aprendió', 'La adivina sin datos', 'Le pregunta a una persona'],
                          correcta: 0,
                          explicacion: 'Elige el patrón más parecido.'),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes cómo ven las máquinas.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El museo de los patrones',
      emoji: '🏆',
      color: Color(0xFFBF360C),
      intro: '¡Último desafío! Ayuda al museo a ordenar sus colecciones.',
      mensajeFinal: '¡El museo quedó ordenado!',
      pasos: [
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'i2_m3_video',
            (a) => video(a,
                clave: 'patrones_3', titulo: 'Video: las máquinas ven', tema: 'pixeles y reconocimiento de patrones', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'El museo de los patrones',
            TipoPasoBio.reto,
            'i2_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'El museo de los patrones',
                  color: const Color(0xFFBF360C),
                  escenas: const [
                    EscenaBio(
                      titulo: 'Las vasijas',
                      narracion: 'Hay vasijas antiguas con dibujos de grecas que se repiten.',
                      emojis: '🏺🔁',
                      pregunta: '¿Qué forman los dibujos que se repiten?',
                      opciones: ['Un patrón', 'Un error', 'Un pixel'],
                      correcta: 0,
                      explicacion: 'Las grecas mexicanas son patrones.',
                    ),
                    EscenaBio(
                      titulo: 'La colección de minerales',
                      narracion: 'Hay que separar las piedras en vitrinas.',
                      emojis: '💎🪨',
                      pregunta: '¿Qué conviene hacer primero?',
                      opciones: ['Elegir una característica, como el color o el brillo', 'Ponerlas al azar', 'Tirar las feas'],
                      correcta: 0,
                      explicacion: 'Agrupar es juntar lo que comparte una característica.',
                    ),
                    EscenaBio(
                      titulo: 'La cámara del museo',
                      narracion: 'La computadora del museo reconoce las pinturas con su cámara.',
                      emojis: '📸🖼️',
                      pregunta: '¿Qué ve la computadora en realidad?',
                      opciones: ['Números de los pixeles', 'Colores como nosotros', 'Nada'],
                      correcta: 0,
                      explicacion: 'Cada pixel es un número.',
                    ),
                  ],
                  mensajeFinal: '¡Misión cumplida!',
                )),
        PasoBio(
            'Supercerebro de patrones',
            TipoPasoBio.reto,
            'i2_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFBF360C),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué sigue? 🔺 🔺 🟦 🔺 🔺 🟦 🔺 …',
                          opciones: ['🔺', '🟦', '🟢'],
                          correcta: 0,
                          explicacion: 'Dos triángulos y un cuadro.'),
                      PreguntaQuiz(
                          pregunta: '¿Por qué a una computadora le cuesta reconocer a alguien con lentes?',
                          opciones: ['Porque cambian los números de los pixeles', 'Porque no le gustan los lentes', 'Porque se apaga'],
                          correcta: 0,
                          explicacion: 'Para la máquina, la imagen es diferente.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué es una semejanza?',
                          opciones: ['En qué se parecen dos cosas', 'En qué son diferentes', 'Su precio'],
                          correcta: 0,
                          explicacion: 'Comparar es buscar semejanzas y diferencias.'),
                    ], color: const Color(0xFFBF360C), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Detective de Patrones»!',
                )),
      ],
    ),
  ],
);
