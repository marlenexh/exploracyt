import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'cazaerrores.dart';
import 'heroe.dart';
import 'fondos_pro.dart';
import 'ilustraciones_pro.dart';
import 'robot.dart';
import 'robot_ui.dart';

/// Programación · Tema 1: Piensa como programador.

Widget robot(String a,
        {required String seccion,
        required String titulo,
        required Color color,
        required List<NivelRobot> niveles,
        required String mensajeFinal,
        bool heroe = false}) =>
    ProgramaRobot(actividad: a, seccion: seccion, titulo: titulo, color: color, niveles: niveles, mensajeFinal: mensajeFinal, heroe: heroe);

Widget cazar(String a,
        {required String seccion, required String titulo, required Color color, required List<ProgramaConErrores> programas, required String mensajeFinal}) =>
    CazaErrores(actividad: a, seccion: seccion, titulo: titulo, color: color, programas: programas, mensajeFinal: mensajeFinal);

const movimiento = {TipoBloque.avanzar, TipoBloque.izquierda, TipoBloque.derecha};
const conGemas = {TipoBloque.avanzar, TipoBloque.izquierda, TipoBloque.derecha, TipoBloque.recoger};

const _c1 = Color(0xFF7E57C2);
const _c2 = Color(0xFF00897B);
const _c3 = Color(0xFFEF6C00);
const _ci = Color(0xFF5E35B1);

final proTema1 = TemaBio(
  numero: 1,
  fuente: fuentesPro[1],
  mundo: 'pro',
  estilo: estiloPro(FondoPro.castillo),
  titulo: 'Piensa como programador',
  saludo: 'Programar es darle instrucciones a una computadora. ¡Pero antes hay que aprender a pensar como programador: paso a paso y sin saltarse nada!',
  misionDelTema:
      'El reino de los algoritmos necesita nuevos programadores. Descubre qué es programar, conoce el hardware y el software, entrena tu pensamiento computacional y crea a tu héroe.',
  color: _ci,
  insignia: 'Pensador Computacional',
  emojiInsignia: '🧠',
  emojisPanel: const ['💻', '🧩', '🤖', '📜', '💡'],
  videos: const {
    'programacion_1': 'assets/videos/programacion_que_es.mp4',
    'programacion_2': 'assets/videos/programacion_hardware.mp4',
    'programacion_3': 'assets/videos/programacion_problemas.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: '¿Qué es programar?',
      emoji: '💻',
      color: _c1,
      intro: 'Descubre qué es programar y piensa como programador: divide los problemas y crea algoritmos.',
      mensajeFinal: '¡Ya piensas como programador!',
      pasos: [
        PasoBio(
            '¿Qué es programar?',
            TipoPasoBio.explicacion,
            'p1_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Programar',
                  titulo: '¿Qué es programar?',
                  color: _c1,
                  il: ilProgramar,
                  textos: const [
                    'Un programa es una lista de instrucciones que una computadora sigue para hacer una tarea. Programar es escribir esas instrucciones.',
                    'Los programas hacen funcionar los videojuegos, las apps del celular, los semáforos y hasta las lavadoras. Sin programas, la computadora no sabría qué hacer.',
                    'El programador es la persona que piensa los pasos y los escribe en un lenguaje que la computadora entiende. Después, la computadora los hace uno por uno: los ejecuta.',
                  ],
                  izquierda: const [
                    Parte('programador', 'Programador', '(quien da las órdenes)', '🧑‍💻', _c1,
                        'Es la persona que piensa cómo resolver el problema y escribe el programa.'),
                    Parte('programa', 'Programa', '(instrucciones)', '📄', Color(0xFF4C97FF), 'Las instrucciones escritas en un lenguaje de programación.'),
                  ],
                  derecha: const [
                    Parte('algoritmo', 'Algoritmo', '(los pasos)', '📜', Color(0xFFFFAB19), 'La lista ordenada de pasos para resolver el problema.'),
                    Parte('resultado', 'Ejecución', '(la computadora lo hace)', '🤖', Color(0xFF59C059),
                        'La computadora sigue el programa, paso por paso, muy rápido.'),
                  ],
                  resaltar: const {
                    1: {'resultado'},
                    2: {'algoritmo', 'programa'},
                  },
                  mensajeFinal: '¡Ahora descubre dónde hay programas!',
                )),
        PasoBio(
            'Los 4 superpoderes',
            TipoPasoBio.explicacion,
            'p1_m3_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Pensamiento computacional',
                  titulo: 'Pensar como programador',
                  color: _c3,
                  il: ilPensamiento,
                  textos: const [
                    'Pensar como programador se llama pensamiento computacional. Sirve en la computadora… ¡y en la vida diaria!',
                    'Tiene 4 superpoderes. Descomponer: partir un problema grande en partes pequeñas (los programadores le dicen “divide y vencerás”). Patrones: encontrar lo que se repite.',
                    'Abstraer: quedarte solo con lo importante. Algoritmo: escribir los pasos en orden, una secuencia lógica que tiene un inicio y un final.',
                  ],
                  izquierda: const [
                    Parte('descomposicion', 'Descomponer', '(partir el problema)', '🧩', Color(0xFF1E88E5),
                        'Un problema grande se divide en problemas pequeños, más fáciles de resolver.'),
                    Parte('abstraccion', 'Abstraer', '(lo importante)', '🗺️', Color(0xFF43A047),
                        'Quedarse con lo importante, como un mapa que solo muestra las calles.'),
                  ],
                  derecha: const [
                    Parte('patrones', 'Patrones', '(lo que se repite)', '🔁', Color(0xFFEC407A), 'Encontrar lo que se repite ayuda a resolver más rápido.'),
                    Parte('algoritmo', 'Algoritmo', '(los pasos)', '📜', Color(0xFFFFAB19), 'Escribir la solución como pasos ordenados.'),
                  ],
                  resaltar: const {
                    1: {'descomposicion', 'patrones'},
                    2: {'abstraccion', 'algoritmo'},
                  },
                  mensajeFinal: '¡Ahora usa tus superpoderes!',
                )),
        PasoBio(
            'Algoritmo para ir a la escuela',
            TipoPasoBio.juego,
            'p1_m3_ord',
            (a) => ordenar(
                  a,
                  seccion: '4. Ordena',
                  titulo: 'Algoritmo para ir a la escuela',
                  color: _c3,
                  instruccion: 'Ordena los pasos del algoritmo para ir a la escuela.',
                  pasos: const [
                    ('⏰', 'Me despierto'),
                    ('🛏️', 'Me levanto de la cama'),
                    ('👕', 'Me visto'),
                    ('🥣', 'Desayuno'),
                    ('🪥', 'Me lavo los dientes'),
                    ('🎒', 'Tomo mi mochila'),
                    ('🚶', 'Camino a la escuela'),
                  ],
                  explicacion: 'Cada paso va en su lugar: así funciona un algoritmo.',
                  mensajeFinal: '¡Escribiste un algoritmo de la vida diaria!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p1_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilProgramar, const {'programador': 'Programador', 'algoritmo': 'Algoritmo', 'programa': 'Programa', 'resultado': 'Ejecución'},
                        color: _c1),
                    faseEtiquetar(
                        ilPensamiento, const {'descomposicion': 'Descomponer', 'patrones': 'Patrones', 'abstraccion': 'Abstraer', 'algoritmo': 'Algoritmo'},
                        color: _c3, instruccion: 'Nombra cada superpoder del pensamiento computacional.'),
                  ],
                  mensajeFinal: 'Sabes qué es un programa y qué hace un programador.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Hardware y software',
      emoji: '🖥️',
      color: _c2,
      intro: 'Una computadora tiene una parte que puedes tocar y otra que no. ¡Descubre cómo trabajan en equipo!',
      mensajeFinal: '¡Ya distingues el hardware del software!',
      pasos: [
        PasoBio(
            'Las dos partes',
            TipoPasoBio.explicacion,
            'p1_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. La computadora',
                  titulo: 'Hardware y software',
                  color: _c2,
                  il: ilComputadora,
                  textos: const [
                    'Una computadora tiene dos partes que trabajan en equipo: el hardware y el software.',
                    'El hardware es todo lo que puedes tocar. Por los dispositivos de entrada, como el teclado y el ratón, le das datos; por los de salida, como la pantalla y la bocina, te muestra resultados. En el gabinete están el procesador, el “cerebro” que hace las cuentas, y la memoria, que guarda la información.',
                    'El software son los programas: no se pueden tocar, ¡pero le dicen al hardware qué hacer! Hay dos tipos: el sistema operativo, que organiza toda la computadora, y las aplicaciones, como los juegos, el navegador o el programa de dibujo.',
                  ],
                  izquierda: const [
                    Parte('monitor', 'Pantalla', '(hardware)', '🖥️', Color(0xFF1E88E5), 'Muestra imágenes, letras y videos.'),
                    Parte('teclado', 'Teclado', '(hardware)', '⌨️', Color(0xFF546E7A), 'Para escribir letras y números.'),
                    Parte('raton', 'Ratón', '(hardware)', '🖱️', Color(0xFF78909C), 'Para señalar y hacer clic.'),
                  ],
                  derecha: const [
                    Parte('software', 'Programas', '(software)', '🎮', Color(0xFF8E24AA), 'Los juegos y las apps: no se tocan, pero dan las órdenes.'),
                    Parte('cpu', 'Gabinete', '(hardware)', '🧠', Color(0xFF455A64),
                        'Ahí están el procesador, el “cerebro” que hace los cálculos, y la memoria, que guarda los datos.'),
                    Parte('bocina', 'Bocina', '(hardware)', '🔊', Color(0xFF263238), 'Por aquí sale el sonido.'),
                  ],
                  resaltar: const {
                    1: {'monitor', 'teclado', 'raton', 'cpu', 'bocina'},
                    2: {'software'},
                  },
                  mensajeFinal: '¡Ahora encuéntralos a tu alrededor!',
                )),
        PasoBio(
            '¿Hardware o software?',
            TipoPasoBio.laboratorio,
            'p1_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Hardware o software?',
                  color: _c2,
                  instruccion: 'Arrastra cada cosa a su grupo. Pista: ¿se puede tocar?',
                  grupos: const [
                    GrupoClasificar('Hardware (se toca)', '🖐️', Color(0xFF1E88E5)),
                    GrupoClasificar('Software (programas)', '💾', Color(0xFF8E24AA))
                  ],
                  items: const [
                    ItemClasificar('⌨️', 'Teclado', 0, 'Lo puedes tocar: es hardware.'),
                    ItemClasificar('🖥️', 'Pantalla', 0, 'Es una pieza de la computadora.'),
                    ItemClasificar('🖨️', 'Impresora', 0, 'Es un aparato: hardware.'),
                    ItemClasificar('🔋', 'Batería', 0, 'Es una pieza que guarda energía.'),
                    ItemClasificar('🎮', 'Un videojuego', 1, 'Es un programa: software.'),
                    ItemClasificar('🧮', 'App de calculadora', 1, 'Es un programa dentro del celular.'),
                    ItemClasificar('🎨', 'Programa de dibujo', 1, 'Lo usas, pero no lo puedes tocar.'),
                    ItemClasificar('🌐', 'Navegador de internet', 1, 'Es un programa para ver páginas.'),
                  ],
                  mensajeFinal: 'Hardware: lo que se toca. Software: los programas que le dicen qué hacer.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p1_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(
                        ilComputadora, const {'monitor': 'Pantalla', 'teclado': 'Teclado', 'raton': 'Ratón', 'cpu': 'Gabinete', 'software': 'Software'},
                        color: _c2, instruccion: 'Nombra las partes de la computadora.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'Tu videojuego favorito, ¿es hardware o software?',
                        opciones: ['Software: es un programa', 'Hardware: se puede tocar', 'Ninguno de los dos'],
                        correcta: 0,
                        explicacion: 'Los juegos son programas: software.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué pasa si una computadora tiene hardware pero ningún software?',
                        opciones: ['No sabe qué hacer', 'Funciona igual', 'Se hace más rápida'],
                        correcta: 0,
                        explicacion: 'El software le da las órdenes al hardware.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Cuando escribes con el teclado, ¿qué tipo de dispositivo usas?',
                        opciones: ['De entrada: le das datos a la computadora', 'De salida: te muestra resultados', 'Es software'],
                        correcta: 0,
                        explicacion: 'Teclado y ratón son de entrada; pantalla, bocina e impresora, de salida.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes qué es el hardware y qué es el software.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'Crea tu héroe',
      emoji: '🏆',
      color: Color(0xFFC2185B),
      intro: '¡Último desafío! Crea al héroe que te acompañará en todo el reino y guíalo con tus primeras instrucciones.',
      mensajeFinal: '¡Tu héroe ya conoce la primera aldea!',
      pasos: [
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'p1_m3_video',
            (a) => video(a,
                clave: 'programacion_3',
                titulo: 'Video: resolver problemas',
                tema: 'cómo resolver problemas paso a paso',
                siguiente: '¡Último reto de la misión!')),
        PasoBio('Crea a tu héroe', TipoPasoBio.juego, 'p1_int_heroe', (a) => CrearHeroe(actividad: a, color: const Color(0xFFC2185B))),
        PasoBio(
            'La primera aldea',
            TipoPasoBio.simulacion,
            'p1_int_robot',
            (a) => robot(
                  a,
                  seccion: 'Integradora',
                  titulo: 'La primera aldea',
                  color: const Color(0xFFC2185B),
                  heroe: true,
                  mensajeFinal: '¡Tu héroe siguió tus instrucciones una por una! Así trabaja una computadora: hace exactamente lo que le dices.',
                  niveles: const [
                    NivelRobot(
                      titulo: 'Hasta la meta',
                      instruccion: 'Lleva a tu héroe a la bandera 🏁. Toca “avanzar” para agregar bloques y luego “Ejecutar”.',
                      mapa: ['S...M'],
                      logro: 'Tu héroe siguió tus instrucciones una por una.',
                      pista: 'Cuenta cuántos cuadros hay hasta la meta.',
                    ),
                    NivelRobot(
                      titulo: 'El camino',
                      instruccion: 'Ahora hay que girar. Fíjate hacia dónde mira tu héroe (la flecha naranja) antes de girar.',
                      mapa: ['S.#', '#.#', '#.M'],
                      logro: 'Tu secuencia llevó a tu héroe paso a paso hasta la meta.',
                      pista: 'Avanza 1, gira a la derecha, avanza 2, gira a la izquierda, avanza 1.',
                    ),
                    NivelRobot(
                      titulo: 'Da la vuelta',
                      instruccion: 'El último camino de la aldea. ¡Planea todos los pasos antes de ejecutar!',
                      mapa: ['S..#', '##.#', '##.M'],
                      logro: '¡Instrucciones precisas! Tu héroe cruzó la aldea.',
                      pista: 'Avanza 2, gira a la derecha, avanza 2, gira a la izquierda y avanza 1.',
                    ),
                  ],
                )),
        PasoBio(
            'Supercerebro del programador',
            TipoPasoBio.reto,
            'p1_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFC2185B),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es un programa?',
                        opciones: ['Instrucciones que sigue una computadora', 'Un dibujo', 'Una computadora nueva'],
                        correcta: 0,
                        explicacion: 'Lo escribe un programador.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuál es hardware?',
                        opciones: ['El teclado', 'Un videojuego', 'Una app'],
                        correcta: 0,
                        explicacion: 'El hardware se puede tocar.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué superpoder es quedarse solo con lo importante?',
                        opciones: ['Abstraer', 'Descomponer', 'Patrones'],
                        correcta: 0,
                        explicacion: 'Abstraer quita los detalles que no importan.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Si tu héroe choca con una pared, ¿qué haces?',
                        opciones: ['Busco el paso equivocado y lo corrijo', 'Me rindo', 'Apago la computadora'],
                        correcta: 0,
                        explicacion: '¡Cada error es una pista para encontrar la solución!',
                      ),
                    ], color: const Color(0xFFC2185B), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Pensador Computacional»!',
                )),
      ],
    ),
  ],
);
