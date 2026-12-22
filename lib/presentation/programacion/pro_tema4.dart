import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../minijuegos/minijuegos.dart';
import 'fondos_pro.dart';
import 'ilustraciones_pro.dart';
import 'pro_tema1.dart' show robot;
import 'robot.dart';
import 'sim_3d_robot.dart';

/// Programación · Tema 4: Repite (ciclos).

const _c1 = Color(0xFFFFAB19);
const _c2 = Color(0xFF00897B);
const _c3 = Color(0xFF7E57C2);
const _ci = Color(0xFF00838F);

final proTema4 = TemaBio(
  numero: 4,
  mundo: 'pro',
  estilo: estiloPro(FondoPro.bucles),
  titulo: 'Repite',
  saludo: '¿Te imaginas escribir 100 veces “avanzar”? ¡Qué cansado! Con un ciclo le dices a la computadora: “repite esto” y listo.',
  misionDelTema: 'Tu héroe debe cruzar un laberinto muy largo. Aprende a repetir instrucciones para que tus programas sean cortos y poderosos.',
  color: _ci,
  insignia: 'Maestro de los Bucles',
  emojiInsignia: '🔁',
  emojisPanel: const ['🔁', '🔄', '💃', '⭐', '🌀'],
  videos: const {
    'repite_1': 'assets/videos/repite_ciclos.mp4',
    'repite_2': 'assets/videos/repite_mientras.mp4',
    'repite_3': 'assets/videos/repite_combina.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Repetir varias veces',
      emoji: '🔁',
      color: _c1,
      intro: 'Si una instrucción se repite, ¡no la escribas muchas veces! Usa “repetir”.',
      mensajeFinal: '¡Tus programas son cortos y poderosos!',
      pasos: [
        PasoBio(
            'Los ciclos',
            TipoPasoBio.explicacion,
            'p4_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Ciclos',
                  titulo: 'Repite sin cansarte',
                  color: _c1,
                  il: ilCiclo,
                  textos: const [
                    'Un ciclo (también se llama bucle) hace las mismas instrucciones varias veces.',
                    'Con “repetir 10 veces: saltar”, tu personaje salta 10 veces y tú solo escribiste dos bloques.',
                    'Cada vuelta se llama iteración. Antes de cada vuelta, el ciclo revisa si debe seguir; cuando termina, el programa continúa con lo que sigue. Si nunca termina, es un ciclo infinito.',
                    'Los ciclos también cuentan y suman: “repetir 5 veces: puntos = puntos + 1” junta un punto en cada vuelta. Dar 10 vueltas a la cancha o lavar cada plato… ¡son ciclos de la vida diaria!',
                  ],
                  izquierda: const [
                    Parte('regreso', 'Otra vuelta', '(regresa)', '🔁', Color(0xFF7E57C2), 'Después de las instrucciones, regresa al inicio del ciclo.'),
                    Parte('cuerpo', 'Lo que se repite', '(instrucciones)', '📦', Color(0xFFEF6C00), 'Los pasos que se hacen en cada vuelta.'),
                  ],
                  derecha: const [
                    Parte('condicion', '¿Sigo?', '(se revisa)', '❓', Color(0xFF00897B), 'Antes de cada vuelta revisa si ya terminó.'),
                    Parte('salida', 'Salida', '(ya terminé)', '🚪', Color(0xFF1E88E5), 'Cuando termina, el programa sigue con lo demás.'),
                  ],
                  resaltar: const {
                    1: {'cuerpo'},
                    2: {'condicion', 'regreso', 'salida'},
                  },
                  mensajeFinal: '¡Ahora programa con ciclos!',
                )),
        PasoBio(
            'Repite y ahorra bloques',
            TipoPasoBio.simulacion,
            'p4_m1_robot',
            (a) => robot(
                  a,
                  seccion: 'Simulación',
                  titulo: 'Repite y ahorra bloques',
                  color: _c1,
                  mensajeFinal: 'Con “repetir” usaste menos bloques y el robot hizo lo mismo.',
                  niveles: [
                    const NivelRobot(
                      titulo: 'El pasillo largo',
                      instruccion: 'Llega a la meta usando máximo 2 bloques. Toca el número de “repetir” para cambiar las veces.',
                      mapa: ['S......M'],
                      bloques: {TipoBloque.avanzar, TipoBloque.repetir},
                      maxBloques: 2,
                      logro: 'Un ciclo reemplazó 7 bloques.',
                      pista: '¿Cuántos cuadros hay hasta la meta? Ese es el número de vueltas.',
                    ),
                    const NivelRobot(
                      titulo: 'Escalera de piedra',
                      instruccion: 'Busca el pedazo que se repite y ponlo dentro de “repetir”. Máximo 7 bloques.',
                      mapa: ['S.####', '#..###', '##..##', '###..M'],
                      bloques: {TipoBloque.avanzar, TipoBloque.izquierda, TipoBloque.derecha, TipoBloque.repetir},
                      maxBloques: 7,
                      logro: 'Encontraste el patrón de la escalera.',
                      pista: '¿Qué pasa si repites 3 veces: avanzar, girar a la derecha, avanzar, girar a la izquierda?',
                    ),
                    NivelRobot(
                      titulo: 'Cuadrado con repetir',
                      instruccion: 'Dibuja el cuadrado con máximo 4 bloques.',
                      mapa: const ['.....', '.....', '.....', '.....'],
                      dir: Dir.arriba,
                      bloques: const {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.repetir},
                      maxBloques: 4,
                      dibujo: figura(const [(0, 3), (0, 1), (2, 1), (2, 3), (0, 3)]),
                      logro: '¡El mismo cuadrado con solo 4 bloques!',
                      pista: 'Un cuadrado tiene 4 lados iguales. ¿Qué haces en cada lado?',
                    ).conInicio(0, 3),
                  ],
                )),
        PasoBio('Plataformas con bloques', TipoPasoBio.juego, 'p4_m1_flame', (a) => juegoPlataformas(a, color: _c1)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p4_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilCiclo, const {'condicion': '¿Sigo?', 'cuerpo': 'Lo que se repite', 'regreso': 'Otra vuelta', 'salida': 'Salida'},
                        color: _c1),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Cuántas veces dice “Hola” tu héroe con: repetir 3 veces: decir “Hola”?',
                        opciones: ['3', '1', '30'],
                        correcta: 0,
                        explicacion: 'El ciclo da 3 vueltas.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Sabes usar “repetir”.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Repetir hasta que',
      emoji: '🔄',
      color: _c2,
      intro: 'A veces no sabes cuántas veces repetir. Entonces repites… ¡hasta que pase algo!',
      mensajeFinal: '¡Tus ciclos saben cuándo parar!',
      pasos: [
        PasoBio(
            'Hasta llegar',
            TipoPasoBio.simulacion,
            'p4_m2_robot',
            (a) => robot(
                  a,
                  seccion: 'Simulación',
                  titulo: 'Repite hasta llegar',
                  color: _c2,
                  mensajeFinal: 'Con “mientras” no tuviste que contar: el robot se detuvo solo al llegar.',
                  niveles: const [
                    NivelRobot(
                      titulo: 'Mientras no llegue',
                      instruccion: 'Usa “mientras no he llegado a la meta → avanzar”. ¡No necesitas contar los cuadros! Máximo 2 bloques.',
                      mapa: ['S.......M'],
                      bloques: {TipoBloque.avanzar, TipoBloque.mientras},
                      condiciones: [Cond.noMeta, Cond.camino],
                      maxBloques: 2,
                      logro: 'El ciclo se detuvo solo al llegar.',
                      pista: '¿Qué bloque repite mientras algo siga pasando?',
                    ),
                    NivelRobot(
                      titulo: 'Recolector automático',
                      instruccion: 'Mientras no llegues a la meta: avanza y, si hay una gema, recógela. Máximo 4 bloques.',
                      mapa: ['SG.GG.G.M'],
                      bloques: {TipoBloque.avanzar, TipoBloque.recoger, TipoBloque.mientras, TipoBloque.si},
                      condiciones: [Cond.noMeta, Cond.gema, Cond.camino],
                      maxBloques: 4,
                      logro: 'Tu programa funciona sin importar cuántas gemas haya.',
                      pista: '¿Qué hace el robot en cada cuadro? Avanza y revisa si hay gema.',
                    ),
                  ],
                )),
        PasoBio('Robot en 3D', TipoPasoBio.simulacion, 'p4_m2_3d', (a) => SimRobot3D(actividad: a, color: _c2)),
        PasoBio(
            'El ciclo de los zapatos',
            TipoPasoBio.juego,
            'p4_m2_ord',
            (a) => ordenar(
                  a,
                  seccion: 'Ordena',
                  titulo: 'Comprar zapatos',
                  color: _c2,
                  instruccion: 'Ordena los pasos: repites hasta encontrar los zapatos que te quedan.',
                  pasos: const [
                    ('🟢', 'Llego a la zapatería'),
                    ('🔄', 'Repito hasta encontrar los zapatos:'),
                    ('👟', 'Elijo unos zapatos'),
                    ('🦶', 'Me los pruebo'),
                    ('🛍️', 'Si me quedan, los compro'),
                    ('🔴', 'Me voy feliz a casa'),
                  ],
                  explicacion: 'Los pasos de en medio se repiten hasta comprar los zapatos.',
                  mensajeFinal: '¡Ordenaste un ciclo de la vida diaria!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p4_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Cuándo usas “repetir hasta que” en lugar de “repetir 5 veces”?',
                        opciones: ['Cuando no sabes cuántas veces', 'Cuando sabes que son 5', 'Nunca'],
                        correcta: 0,
                        explicacion: 'El ciclo se detiene cuando pasa algo, no cuando cuenta.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué pasa si un ciclo nunca encuentra cuándo parar?',
                        opciones: ['Se repite para siempre', 'Se detiene solo', 'Se borra'],
                        correcta: 0,
                        explicacion: 'Se llama ciclo infinito. ¡Es un bug común!',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes repetir hasta que pase algo.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Repetir y decidir',
      emoji: '🧠',
      color: _c3,
      intro: 'Los programas más inteligentes repiten y deciden al mismo tiempo. ¡Haz que el robot encuentre el camino solo!',
      mensajeFinal: '¡Tu robot piensa solo!',
      pasos: [
        PasoBio(
            '¿Repetir o decidir?',
            TipoPasoBio.laboratorio,
            'p4_m3_clas',
            (a) => clasificar(
                  a,
                  seccion: '1. Clasifica',
                  titulo: '¿Repetir o decidir?',
                  color: _c3,
                  instruccion: 'Arrastra cada situación a lo que necesita: repetir o decidir.',
                  grupos: const [GrupoClasificar('Repetir 🔁', '🔁', Color(0xFFFFAB19)), GrupoClasificar('Decidir 🔀', '🔀', Color(0xFF00897B))],
                  items: const [
                    ItemClasificar('🏃', 'Dar 10 vueltas a la cancha', 0, 'Se repite 10 veces.'),
                    ItemClasificar('🍽️', 'Lavar platos hasta que no queden sucios', 0, 'Se repite hasta que pasa algo.'),
                    ItemClasificar('🎵', 'Cantar el coro 3 veces', 0, 'Se repite.'),
                    ItemClasificar('🌧️', 'Si llueve, llevar paraguas', 1, 'Depende de una condición.'),
                    ItemClasificar('🚦', 'Si el semáforo está en rojo, detenerse', 1, 'Es una decisión.'),
                    ItemClasificar('🔑', 'Si la contraseña es correcta, entrar', 1, 'Decide si deja entrar.'),
                  ],
                  mensajeFinal: 'Repetir: hacer varias veces. Decidir: elegir un camino.',
                )),
        PasoBio(
            'El robot que piensa',
            TipoPasoBio.simulacion,
            'p4_m3_robot',
            (a) => robot(
                  a,
                  seccion: 'Simulación',
                  titulo: 'El robot que piensa',
                  color: _c3,
                  mensajeFinal: 'Combinaste repetir y decidir: tu robot revisó cada cuadro y eligió qué hacer.',
                  niveles: const [
                    NivelRobot(
                      titulo: '¿Hay gema?',
                      instruccion: 'Hay gemas en algunos cuadros. Usa “repetir” con “si hay una gema aquí → recoger gema” dentro. Máximo 4 bloques.',
                      mapa: ['SG.G.GM'],
                      bloques: {TipoBloque.avanzar, TipoBloque.recoger, TipoBloque.repetir, TipoBloque.si},
                      condiciones: [Cond.gema, Cond.camino],
                      maxBloques: 4,
                      logro: 'El robot revisa cada cuadro y solo recoge donde hay gema.',
                      pista: '¿Qué tiene que hacer el robot en cada cuadro? ¿Cuántos cuadros son?',
                    ),
                    NivelRobot(
                      titulo: '¿Hay camino?',
                      instruccion: 'Si hay camino adelante, avanza; si no, gira a la derecha. Repítelo las veces necesarias. Máximo 4 bloques.',
                      mapa: ['S..#', '##.#', '##.#', 'M..#'],
                      bloques: {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.repetir, TipoBloque.siSino},
                      condiciones: [Cond.camino, Cond.pared],
                      maxBloques: 4,
                      logro: 'El robot decidió solo cuándo avanzar y cuándo girar.',
                      pista: '¿Qué crees que pasa si repites 9 veces “si hay camino → avanzar, si no → girar”?',
                    ),
                    NivelRobot(
                      titulo: 'El laberinto',
                      instruccion:
                          'Mientras no llegues: si hay camino, avanza; si no, gira a la derecha. ¡El mismo programa resuelve muchos laberintos! Máximo 4 bloques.',
                      mapa: ['S...#', '###.#', '###.#', 'M...#'],
                      bloques: {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.mientras, TipoBloque.siSino},
                      condiciones: [Cond.noMeta, Cond.camino, Cond.pared],
                      maxBloques: 4,
                      logro: '¡Tu robot recorrió el laberinto decidiendo él solo!',
                      pista: 'Usa “mientras no he llegado” y adentro un “si… si no”.',
                    ),
                  ],
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'p4_m3_video',
            (a) => video(a,
                clave: 'repite_3',
                titulo: 'Video: repetir y decidir',
                tema: 'cómo repetir y decidir al mismo tiempo',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p4_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('repetir', 'Hace algo un número fijo de veces.'),
                      ('mientras', 'Repite hasta que pase algo.'),
                      ('si', 'Hace algo solo si se cumple la condición.'),
                      ('si no', 'Lo que se hace cuando NO se cumple.'),
                    ], color: _c3, instruccion: 'Relaciona cada bloque con lo que hace.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'puntos empieza en 0. Luego: repetir 3 veces: puntos = puntos + 2. ¿Cuánto vale puntos al final?',
                        opciones: ['6', '2', '3'],
                        correcta: 0,
                        explicacion: 'Cada vuelta suma 2: 0 + 2 + 2 + 2 = 6.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Combinas repetir y decidir.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El laberinto del héroe',
      emoji: '🏆',
      color: Color(0xFFD81B60),
      intro: '¡Último desafío! Escribe UN programa que lleve a tu héroe por el laberinto, recoja las gemas y llegue a la salida.',
      mensajeFinal: '¡Tu héroe escapó del laberinto!',
      pasos: [
        PasoBio(
            'Piensa antes de programar',
            TipoPasoBio.reto,
            'p4_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'El laberinto del héroe',
                  color: const Color(0xFFD81B60),
                  escenas: const [
                    EscenaBio(
                      titulo: 'El problema',
                      narracion: 'El laberinto cambia de forma cada día. Un programa con pasos contados ya no sirve.',
                      emojis: '🌀🧱',
                      pregunta: '¿Qué ciclo repite hasta llegar a la salida sin contar pasos?',
                      opciones: ['mientras no he llegado a la meta', 'repetir 5 veces', 'avanzar una vez'],
                      correcta: 0,
                      explicacion: 'Se repite hasta que tu héroe llega.',
                    ),
                    EscenaBio(
                      titulo: 'Las paredes',
                      narracion: 'A veces hay pared enfrente y a veces no.',
                      emojis: '🧱❓',
                      pregunta: '¿Cómo elige tu héroe entre avanzar o girar?',
                      opciones: ['si hay camino → avanzar, si no → girar', 'avanzar siempre', 'girar siempre'],
                      correcta: 0,
                      explicacion: 'Una decisión si… si no.',
                    ),
                    EscenaBio(
                      titulo: 'Las gemas',
                      narracion: 'Hay gemas en algunos cuadros, pero no sabes en cuáles.',
                      emojis: '💎❓',
                      pregunta: '¿Cómo las recoges?',
                      opciones: ['si hay una gema aquí → recoger gema', 'recoger en todos lados sin revisar', 'no recogerlas'],
                      correcta: 0,
                      explicacion: 'Tu héroe revisa antes de recoger.',
                    ),
                  ],
                  mensajeFinal: '¡Ya tienes el plan! Ahora prográmalo.',
                )),
        PasoBio(
            'Programa el escape',
            TipoPasoBio.simulacion,
            'p4_int_robot',
            (a) => robot(
                  a,
                  seccion: 'Integradora',
                  titulo: 'Escapa del laberinto',
                  color: const Color(0xFFD81B60),
                  heroe: true,
                  mensajeFinal: 'Un programa que repite y decide sacó a tu héroe del laberinto. ¡Eso es pensar como programador!',
                  niveles: const [
                    NivelRobot(
                      titulo: 'El escape',
                      instruccion: 'Mientras no llegues: si hay gema, recógela; si hay camino, avanza; si no, gira a la derecha. Máximo 6 bloques.',
                      mapa: ['S.G#', '##.#', 'MG.#'],
                      bloques: {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.recoger, TipoBloque.mientras, TipoBloque.si, TipoBloque.siSino},
                      condiciones: [Cond.noMeta, Cond.gema, Cond.camino, Cond.pared],
                      maxBloques: 6,
                      logro: '¡Escapaste del laberinto con todas las gemas!',
                      pista: 'Primero el “mientras”. Adentro: un “si” para la gema y un “si… si no” para el camino.',
                    ),
                  ],
                )),
        PasoBio(
            'Supercerebro de ciclos',
            TipoPasoBio.reto,
            'p4_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFD81B60),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué usarías para que tu héroe salte 5 veces?',
                        opciones: ['repetir 5 veces: saltar', 'si… entonces', 'una sola instrucción'],
                        correcta: 0,
                        explicacion: 'Un número fijo de repeticiones.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué los ciclos ayudan a los programadores?',
                        opciones: ['Hacen los programas más cortos', 'Hacen la computadora más grande', 'Cambian los colores'],
                        correcta: 0,
                        explicacion: 'Escribes menos y es más fácil de cambiar.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'En un videojuego, los enemigos caminan de un lado a otro todo el tiempo. ¿Qué usa el programa?',
                        opciones: ['Un ciclo', 'Una variable sola', 'Nada'],
                        correcta: 0,
                        explicacion: 'Repite el movimiento sin parar.',
                      ),
                    ], color: const Color(0xFFD81B60), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Maestro de los Bucles»!',
                )),
      ],
    ),
  ],
);
