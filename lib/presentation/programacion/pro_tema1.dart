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
      intro: 'Las computadoras son muy rápidas, pero no piensan solas: hacen exactamente lo que alguien les ordena. ¡Descubre quién les da las órdenes!',
      mensajeFinal: '¡Ya sabes qué es programar!',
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
                    'Un buen programa es claro, no tiene pasos de sobra y cumple su objetivo. ¡Así lo hacen los programadores de verdad!',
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
            '¿Dónde hay programas?',
            TipoPasoBio.explicacion,
            'p1_m1_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '2. A tu alrededor',
                  titulo: '¿Dónde hay programas?',
                  color: _c1,
                  textoZati: 'Los programas están en muchos aparatos que usas todos los días. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('En casa', Color(0xFFEF6C00), Icons.home_rounded, [
                      TarjetaInfo(Icons.tv_rounded, 'Televisión', 'Un programa cambia de canal cuando presionas el control.'),
                      TarjetaInfo(Icons.local_laundry_service_rounded, 'Lavadora', 'Su programa decide cuánto tiempo lavar y enjuagar.'),
                      TarjetaInfo(Icons.microwave_rounded, 'Microondas', 'Cuenta el tiempo y se apaga solo.'),
                    ]),
                    GrupoTarjetas('En tu mano', _c1, Icons.smartphone_rounded, [
                      TarjetaInfo(Icons.sports_esports_rounded, 'Videojuegos', 'Cada movimiento del personaje está programado.'),
                      TarjetaInfo(Icons.apps_rounded, 'Apps', 'Mapas, mensajes y cámara son programas.'),
                      TarjetaInfo(Icons.calculate_rounded, 'Calculadora', 'Sigue instrucciones para hacer operaciones.'),
                    ]),
                    GrupoTarjetas('En la ciudad', Color(0xFF00897B), Icons.location_city_rounded, [
                      TarjetaInfo(Icons.traffic_rounded, 'Semáforos', 'Un programa cambia las luces a tiempo.'),
                      TarjetaInfo(Icons.atm_rounded, 'Cajero', 'Revisa tu tarjeta y entrega el dinero.'),
                      TarjetaInfo(Icons.elevator_rounded, 'Elevador', 'Decide a qué piso ir primero.'),
                    ]),
                  ],
                  mensajeFinal: '¡Hay programas en todas partes!',
                )),
        PasoBio(
            '¿Sigue un programa?',
            TipoPasoBio.laboratorio,
            'p1_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Sigue un programa?',
                  color: _c1,
                  instruccion: 'Arrastra cada objeto al grupo correcto.',
                  grupos: const [GrupoClasificar('Sigue un programa', '💻', _c1), GrupoClasificar('No tiene programa', '🪨', Color(0xFF8D6E63))],
                  items: const [
                    ItemClasificar('📱', 'Celular', 0, 'Todo en el celular funciona con programas.'),
                    ItemClasificar('🚦', 'Semáforo', 0, 'Un programa controla sus luces.'),
                    ItemClasificar('🎮', 'Videoconsola', 0, 'Los juegos son programas.'),
                    ItemClasificar('🤖', 'Robot', 0, 'Un robot sigue su programa.'),
                    ItemClasificar('✏️', 'Lápiz', 1, 'El lápiz no tiene circuitos ni programas.'),
                    ItemClasificar('🪑', 'Silla', 1, 'Una silla no sigue instrucciones.'),
                    ItemClasificar('📕', 'Libro de papel', 1, 'El libro de papel no tiene programa.'),
                    ItemClasificar('⚽', 'Balón', 1, 'Un balón no tiene programa.'),
                  ],
                  mensajeFinal: 'Los aparatos electrónicos siguen programas que alguien escribió.',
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
                    faseRelacionar(const [
                      ('Programa', 'Instrucciones que sigue la computadora.'),
                      ('Programador', 'Persona que escribe el programa.'),
                      ('Lenguaje de programación', 'Reglas para escribir instrucciones a la computadora.'),
                      ('Ejecutar', 'Cuando la computadora sigue el programa.'),
                    ], color: _c1, instruccion: 'Relaciona cada palabra con su significado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Puede una computadora hacer algo que nadie le programó?',
                        opciones: ['No, solo sigue las instrucciones de su programa', 'Sí, piensa sola', 'Solo si está encendida mucho tiempo'],
                        correcta: 0,
                        explicacion: 'La computadora hace exactamente lo que dice su programa.',
                      ),
                    ], color: _c1),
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
                    'Es como tú: tu cuerpo es el hardware y lo que sabes hacer, como leer o jugar, es el software. Uno sin el otro no sirve.',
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
            'A tu alrededor',
            TipoPasoBio.explicacion,
            'p1_m2_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '2. Ejemplos',
                  titulo: 'Hardware y software a tu alrededor',
                  color: _c2,
                  textoZati: 'Muchos aparatos tienen hardware y software. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Hardware: se toca', Color(0xFF1E88E5), Icons.memory_rounded, [
                      TarjetaInfo(Icons.mouse_rounded, 'Ratón', 'Lo mueves con la mano para señalar en la pantalla.'),
                      TarjetaInfo(Icons.print_rounded, 'Impresora', 'Pasa a papel lo que ves en la pantalla.'),
                      TarjetaInfo(Icons.headphones_rounded, 'Audífonos', 'Te dejan escuchar el sonido.'),
                    ]),
                    GrupoTarjetas('Software: no se toca', Color(0xFF8E24AA), Icons.apps_rounded, [
                      TarjetaInfo(Icons.sports_esports_rounded, 'Videojuegos', 'Son programas: alguien escribió sus reglas.'),
                      TarjetaInfo(Icons.map_rounded, 'App de mapas', 'Un programa que te dice por dónde ir.'),
                      TarjetaInfo(Icons.brush_rounded, 'Programa de dibujo', 'Te deja pintar en la pantalla.'),
                    ]),
                    GrupoTarjetas('Trabajan juntos', Color(0xFF00897B), Icons.handshake_rounded, [
                      TarjetaInfo(Icons.smart_toy_rounded, 'Robots', 'Su cuerpo es hardware y su programa es software.'),
                      TarjetaInfo(Icons.smartphone_rounded, 'Celular', 'La pantalla y la batería son hardware; las apps, software.'),
                      TarjetaInfo(Icons.local_laundry_service_rounded, 'Lavadora', 'El tambor es hardware; el programa que elige el tiempo, software.'),
                    ]),
                  ],
                  mensajeFinal: '¡El hardware y el software siempre trabajan en equipo!',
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
      titulo: 'Misión 3',
      subtitulo: 'Pensamiento computacional',
      emoji: '🧩',
      color: _c3,
      intro: 'Los programadores tienen una forma especial de pensar para resolver problemas. ¡Conoce sus superpoderes y escribe tu primer algoritmo!',
      mensajeFinal: '¡Ya piensas como programador!',
      pasos: [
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
                    'Abstraer: quedarte solo con lo importante. Algoritmo: escribir los pasos en orden.',
                    'Para organizar una fiesta: la partes (comida, música, invitaciones), ves que todas las invitaciones son iguales, no te preocupas por el color del lápiz y haces una lista de pasos.',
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
            '¿Qué superpoder es?',
            TipoPasoBio.laboratorio,
            'p1_m3_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Clasifica',
                  titulo: '¿Qué superpoder usas?',
                  color: _c3,
                  instruccion: 'Arrastra cada ejemplo al superpoder que usa.',
                  grupos: const [
                    GrupoClasificar('Descomponer', '🧩', Color(0xFF1E88E5)),
                    GrupoClasificar('Patrones', '🔁', Color(0xFFEC407A)),
                    GrupoClasificar('Abstraer', '🗺️', Color(0xFF43A047)),
                    GrupoClasificar('Algoritmo', '📜', Color(0xFFFFAB19)),
                  ],
                  items: const [
                    ItemClasificar('🧹', 'Dividir la limpieza del salón por equipos', 0, 'Partes un problema grande en tareas pequeñas.'),
                    ItemClasificar('🍕', 'Separar una pizza en rebanadas para repartir', 0, 'Partes el todo en partes.'),
                    ItemClasificar('🎵', 'Notar que el coro de la canción se repite', 1, 'Encuentras lo que se repite.'),
                    ItemClasificar('🔢', 'Ver que 2, 4, 6, 8 aumenta de 2 en 2', 1, 'Descubres un patrón.'),
                    ItemClasificar('🚌', 'Usar un mapa de la ruta sin dibujar las casas', 2, 'Solo importan las calles y las paradas.'),
                    ItemClasificar('⚽', 'Para jugar fútbol no importa el color de los tenis', 2, 'Ignoras detalles que no cambian el problema.'),
                    ItemClasificar('🍳', 'Escribir la receta paso a paso', 3, 'Una receta es un algoritmo.'),
                    ItemClasificar('🧭', 'Dar instrucciones para llegar a la escuela', 3, 'Son pasos ordenados.'),
                  ],
                  mensajeFinal: '¡Usas los 4 superpoderes del pensamiento computacional!',
                )),
        PasoBio(
            '¿Qué es un algoritmo?',
            TipoPasoBio.explicacion,
            'p1_m3_alg',
            (a) => explicacion(
                  a,
                  seccion: '3. Algoritmos',
                  titulo: '¿Qué es un algoritmo?',
                  color: _c3,
                  il: ilAlgoritmo,
                  textos: const [
                    'Un algoritmo es una lista de pasos, en orden, para resolver un problema. Su nombre viene de al-Juarismi, un matemático que hace más de mil años escribió los pasos para sumar, restar, multiplicar y dividir.',
                    'Un buen algoritmo es preciso: cada paso es claro y va en su orden (“avanza 3 pasos” sí se entiende; “camina un poco”, no). Es definido: si lo sigues dos veces, da el mismo resultado. Y es finito: empieza en “Inicio” y termina en “Fin”.',
                    'Todo algoritmo tiene entrada, proceso y salida. En una receta, los ingredientes son la entrada, cocinar es el proceso y el platillo listo es la salida.',
                    'Tu camino a la escuela es un algoritmo: me despierto, me visto, desayuno, me lavo los dientes y salgo. ¡Ordénalo tú!',
                  ],
                  izquierda: const [
                    Parte('inicio', 'Inicio', '(el comienzo)', '🟢', Color(0xFF43A047), 'Todo algoritmo comienza con “Inicio”.'),
                    Parte('paso', 'Preciso', '(pasos claros)', '🎯', Color(0xFF1E88E5),
                        'Cada paso dice exactamente qué hacer. Si lo sigues dos veces, da el mismo resultado.'),
                  ],
                  derecha: const [
                    Parte('orden', 'Orden', '(uno tras otro)', '🔢', Color(0xFFFFAB19), 'Los pasos se hacen en orden.'),
                    Parte('fin', 'Fin', '(finito: termina)', '🔴', Color(0xFFE53935), 'Todo algoritmo termina: tiene un número de pasos que se acaba.'),
                  ],
                  resaltar: const {
                    1: {'paso', 'orden', 'fin'},
                    2: {'inicio', 'fin'},
                  },
                  mensajeFinal: '¡Ahora ordena un algoritmo!',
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
            'Video del tema',
            TipoPasoBio.video,
            'p1_m3_video',
            (a) => video(a,
                clave: 'programacion_3',
                titulo: 'Video: resolver problemas',
                tema: 'cómo resolver problemas paso a paso',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p1_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseEtiquetar(
                        ilPensamiento, const {'descomposicion': 'Descomponer', 'patrones': 'Patrones', 'abstraccion': 'Abstraer', 'algoritmo': 'Algoritmo'},
                        color: _c3, instruccion: 'Nombra cada superpoder del pensamiento computacional.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Cuál instrucción entiende mejor una computadora?',
                        opciones: ['Avanza 3 pasos', 'Camina un poco', 'Ve por ahí'],
                        correcta: 0,
                        explicacion: 'Un paso claro no deja dudas.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Vas a hacer un álbum de 30 páginas y lo divides en 5 partes con un compañero. ¿Qué superpoder usas?',
                        opciones: ['Descomponer', 'Abstraer', 'Patrones'],
                        correcta: 0,
                        explicacion: 'Partes un problema grande en partes pequeñas.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Un algoritmo que nunca llega a “Fin”, ¿es un buen algoritmo?',
                        opciones: ['No: un algoritmo debe terminar', 'Sí: entre más largo, mejor', 'Sí, si tiene colores'],
                        correcta: 0,
                        explicacion: 'Todo algoritmo debe ser finito: tiene que terminar.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Conoces el pensamiento computacional y los algoritmos.',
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
