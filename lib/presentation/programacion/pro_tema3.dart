import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'fondos_pro.dart';
import 'ilustraciones_pro.dart';
import 'variables.dart';

/// Programación · Tema 3: Toma decisiones (si… entonces… si no).

const _c1 = Color(0xFF00897B);
const _c2 = Color(0xFF3949AB);
const _c3 = Color(0xFFEF6C00);
const _ci = Color(0xFFFFAB19);

const programasDecisiones = [
  ProgramaVar(
    titulo: '¿Fin del juego?',
    instrucciones: [
      Instr.asignar('vidas', 1, nota: '❤️ te queda 1 vida'),
      Instr.sumar('vidas', -1, nota: '👾 te toca un bicho'),
      Instr.si('vidas', '==', 0, [Instr.mostrar('Fin del juego 😵')], sino: [Instr.mostrar('¡Sigue jugando!')]),
    ],
    pregunta: '¿Qué aparecerá en la pantalla?',
    opciones: ['Fin del juego 😵', '¡Sigue jugando!', 'Las dos cosas'],
    logro: 'vidas llegó a 0, la condición fue verdadera y el programa tomó el camino del «si».',
  ),
  ProgramaVar(
    titulo: '¿Ganaste?',
    instrucciones: [
      Instr.asignar('puntos', 8, nota: '⭐ llevas 8 puntos'),
      Instr.sumar('puntos', 3, nota: '⭐ atrapas 3 más'),
      Instr.si('puntos', '>=', 10, [Instr.mostrar('¡Ganaste! 🏆')], sino: [Instr.mostrar('Te faltan puntos')]),
    ],
    pregunta: '¿Qué aparecerá en la pantalla?',
    opciones: ['¡Ganaste! 🏆', 'Te faltan puntos', 'Nada'],
    logro: '8 + 3 = 11. Como 11 es mayor o igual que 10, ¡ganaste!',
  ),
  ProgramaVar(
    titulo: 'La puerta secreta',
    instrucciones: [
      Instr.preguntar('clave', ['sol', 'luna'], nota: '🔑 escribe la clave'),
      Instr.si('clave', '==', 'sol', [Instr.mostrar('La puerta se abre 🚪')], sino: [Instr.mostrar('Clave incorrecta 🔒')]),
    ],
    antes: false,
    pregunta: 'Si alguien escribe «luna», ¿qué pasará?',
    opciones: ['Clave incorrecta 🔒', 'La puerta se abre 🚪', 'El programa se apaga'],
    logro: 'Solo «sol» cumple la condición. Con cualquier otra clave, el programa toma el camino del «si no».',
  ),
];

const programasCamino = [
  ProgramaVar(
    titulo: 'El río',
    instrucciones: [
      Instr.preguntar('camino', ['bosque', 'río'], nota: '🗺️ elige el camino'),
      Instr.si('camino', '==', 'río', [Instr.mostrar('Necesitas el bote 🚣')], sino: [Instr.mostrar('Cuidado con el lobo 🐺')]),
    ],
    antes: false,
    pregunta: 'Si tu héroe elige el bosque, ¿qué le dice el programa?',
    opciones: ['Cuidado con el lobo 🐺', 'Necesitas el bote 🚣', 'Nada'],
    logro: 'El programa decidió según el dato que diste: eso es una decisión.',
  ),
  ProgramaVar(
    titulo: 'El puente',
    instrucciones: [
      Instr.asignar('monedas', 5, nota: '🪙 tu héroe tiene 5 monedas'),
      Instr.si('monedas', '>=', 4, [Instr.mostrar('Pagas el puente y cruzas 🌉'), Instr.sumar('monedas', -4, nota: '🪙 pagas 4')],
          sino: [Instr.mostrar('No te alcanza: busca otro camino')]),
      Instr.mostrar('Te quedan {monedas} monedas'),
    ],
    pregunta: '¿Cuántas monedas le quedarán a tu héroe?',
    opciones: ['1', '5', '4'],
    logro: '5 es mayor o igual que 4: pagó el puente y le quedó 1 moneda.',
  ),
];

final proTema3 = TemaBio(
  numero: 3,
  mundo: 'pro',
  estilo: estiloPro(FondoPro.bloques),
  titulo: 'Toma decisiones',
  saludo: 'Todos los días decides: si llueve, llevas paraguas. ¡Los programas también deciden! Lo hacen revisando si algo es verdadero o falso.',
  misionDelTema: 'Tu héroe llega a un cruce de caminos. Aprende a usar “si… entonces” y “si… si no” para que tus programas elijan el mejor camino.',
  color: _ci,
  insignia: 'Experto en Decisiones',
  emojiInsignia: '🔀',
  emojisPanel: const ['❓', '✅', '❌', '🔀', '🚦'],
  videos: const {
    'decide_1': 'assets/videos/decide_si.mp4',
    'decide_2': 'assets/videos/decide_sino.mp4',
    'decide_3': 'assets/videos/decide_variables.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Si… entonces',
      emoji: '❓',
      color: _c1,
      intro: 'Si el semáforo está en rojo, entonces te detienes. ¡Así deciden también los programas!',
      mensajeFinal: '¡Tus programas ya pueden decidir!',
      pasos: [
        PasoBio(
            'Las decisiones',
            TipoPasoBio.explicacion,
            'p3_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Decisiones',
                  titulo: 'Si… entonces… si no',
                  color: _c1,
                  il: ilDecision,
                  textos: const [
                    'Un programa puede elegir qué hacer. Para eso revisa una condición: una pregunta que solo puede ser verdadera o falsa.',
                    'Si la condición es verdadera, hace unas instrucciones. Si no, puede hacer otras.',
                    'Ejemplo: si tu calificación es 70 o más, el programa dice “Aprobado”; si no, dice “Reprobado”.',
                    'Hay decisiones simples (si…), dobles (si… si no) y múltiples (según sea…), que eligen entre muchos caminos. ¡Tú usas decisiones todo el tiempo!',
                  ],
                  izquierda: const [
                    Parte('condicion', 'Condición', '(¿verdadero o falso?)', '❓', Color(0xFF00897B),
                        'La pregunta que revisa el programa: ¿la calificación es 70 o más?'),
                    Parte('verdadero', 'Si es verdadera', '(camino “sí”)', '✅', Color(0xFF43A047), 'Lo que se hace cuando se cumple la condición.'),
                  ],
                  derecha: const [
                    Parte('falso', 'Si no', '(camino “no”)', '❌', Color(0xFFE53935), 'Lo que se hace cuando NO se cumple.'),
                    Parte('ejemplo', 'Ejemplo', '(85 o 60)', '📝', Color(0xFF7E57C2), 'Con 85 dice “Aprobado”; con 60, “Reprobado”.'),
                  ],
                  resaltar: const {
                    0: {'condicion'},
                    1: {'verdadero', 'falso'},
                    2: {'ejemplo'},
                  },
                  mensajeFinal: '¡Ahora revisa condiciones!',
                )),
        PasoBio(
            '¿Verdadero o falso?',
            TipoPasoBio.laboratorio,
            'p3_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Condiciones',
                  titulo: '¿La condición se cumple?',
                  color: _c1,
                  instruccion: 'Lee cada condición con su dato y decide si es verdadera o falsa.',
                  grupos: const [GrupoClasificar('Verdadera ✅', '✅', Color(0xFF43A047)), GrupoClasificar('Falsa ❌', '❌', Color(0xFFE53935))],
                  items: const [
                    ItemClasificar('📝', '¿calificación ≥ 70? La calificación es 85', 0, '85 es mayor que 70.'),
                    ItemClasificar('🌡️', '¿hace calor? Hay 35 grados', 0, '35 grados es mucho calor.'),
                    ItemClasificar('🔑', '¿la clave es “sol”? Escribiste “sol”', 0, 'Son iguales.'),
                    ItemClasificar('🎮', '¿vidas = 0? Te quedan 0 vidas', 0, 'Se cumple: fin del juego.'),
                    ItemClasificar('📝', '¿calificación ≥ 70? La calificación es 60', 1, '60 es menor que 70.'),
                    ItemClasificar('🌧️', '¿está lloviendo? Hay sol', 1, 'No se cumple.'),
                    ItemClasificar('🔢', '¿número < 5? El número es 9', 1, '9 no es menor que 5.'),
                    ItemClasificar('⭐', '¿puntos = 10? Tienes 7', 1, 'Todavía no llega a 10.'),
                  ],
                  mensajeFinal: 'Las condiciones siempre son verdaderas o falsas.',
                )),
        PasoBio(
            'El día de tu héroe',
            TipoPasoBio.juego,
            'p3_m1_sit',
            (a) => situacion(
                  a,
                  titulo: 'El día de tu héroe',
                  color: _c1,
                  escenas: const [
                    EscenaBio(
                      titulo: 'La mañana',
                      narracion: 'El programa de tu héroe dice: “si llueve, entonces lleva paraguas”. Hoy está lloviendo.',
                      emojis: '🌧️☂️',
                      pregunta: '¿Qué hace tu héroe?',
                      opciones: ['Lleva paraguas', 'Se queda en casa', 'Nada'],
                      correcta: 0,
                      explicacion: 'La condición “llueve” es verdadera: se hace la instrucción.',
                    ),
                    EscenaBio(
                      titulo: 'El semáforo',
                      narracion: '“Si el semáforo está en rojo, entonces detente.” El semáforo está en verde.',
                      emojis: '🚦🟢',
                      pregunta: '¿Se detiene?',
                      opciones: ['No: la condición es falsa', 'Sí: siempre se detiene', 'Se regresa'],
                      correcta: 0,
                      explicacion: 'Si la condición es falsa, no se hace esa instrucción.',
                    ),
                    EscenaBio(
                      titulo: 'La cena',
                      narracion: '“Si tienes hambre, entonces come una manzana.” Tu héroe tiene mucha hambre.',
                      emojis: '😋🍎',
                      pregunta: '¿Qué pasa?',
                      opciones: ['Come una manzana', 'Se va a dormir', 'Lleva paraguas'],
                      correcta: 0,
                      explicacion: 'La condición es verdadera.',
                    ),
                  ],
                  mensajeFinal: '¡Tu héroe tomó buenas decisiones!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p3_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilDecision, const {'condicion': 'Condición', 'verdadero': 'Camino “sí”', 'falso': 'Camino “no”'}, color: _c1),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '“Si tienes 10 puntos o más, ganas.” Tienes 12 puntos. ¿Ganas?',
                        opciones: ['Sí', 'No', 'Depende del color'],
                        correcta: 0,
                        explicacion: '12 es mayor que 10: la condición es verdadera.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Sabes qué es una condición.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Si… si no',
      emoji: '🔀',
      color: _c2,
      intro: 'Muchas máquinas tienen sensores y deciden entre dos caminos: si pasa algo, hacen una cosa; si no, otra.',
      mensajeFinal: '¡Sabes elegir entre dos caminos!',
      pasos: [
        PasoBio(
            'Máquinas que deciden',
            TipoPasoBio.explicacion,
            'p3_m2_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '1. A tu alrededor',
                  titulo: 'Máquinas que deciden',
                  color: _c2,
                  textoZati: 'Estas máquinas usan “si… si no” todo el tiempo. Toca cada tarjeta para descubrir cómo deciden.',
                  grupos: const [
                    GrupoTarjetas('En la calle', Color(0xFF00897B), Icons.location_city_rounded, [
                      TarjetaInfo(Icons.door_sliding_rounded, 'Puerta automática', 'Si alguien se acerca, se abre; si no, se queda cerrada.'),
                      TarjetaInfo(Icons.lightbulb_rounded, 'Lámpara de la calle', 'Si está oscuro, se enciende; si no, se apaga.'),
                    ]),
                    GrupoTarjetas('En casa', Color(0xFFEF6C00), Icons.home_rounded, [
                      TarjetaInfo(Icons.cleaning_services_rounded, 'Robot aspiradora', 'Si choca con algo, gira; si no, sigue derecho.'),
                      TarjetaInfo(Icons.thermostat_rounded, 'Refrigerador', 'Si está muy caliente adentro, enfría; si no, descansa.'),
                    ]),
                    GrupoTarjetas('En los juegos', _c2, Icons.sports_esports_rounded, [
                      TarjetaInfo(Icons.favorite_rounded, 'Las vidas', 'Si llegan a 0, se acaba el juego; si no, sigues jugando.'),
                      TarjetaInfo(Icons.lock_rounded, 'La contraseña', 'Si es correcta, entras; si no, te pide otra vez.'),
                    ]),
                  ],
                  mensajeFinal: '¡Las decisiones están en todas partes!',
                )),
        PasoBio(
            'El robot aspiradora',
            TipoPasoBio.juego,
            'p3_m2_sit',
            (a) => situacion(
                  a,
                  titulo: 'El robot aspiradora',
                  color: _c2,
                  escenas: const [
                    EscenaBio(
                      titulo: 'El sensor',
                      narracion: 'Su programa dice: “si hay pared enfrente, gira; si no, avanza”. Enfrente no hay nada.',
                      emojis: '🤖➡️',
                      pregunta: '¿Qué hace?',
                      opciones: ['Avanza', 'Gira', 'Se apaga'],
                      correcta: 0,
                      explicacion: 'La condición es falsa: toma el camino del “si no”.',
                    ),
                    EscenaBio(
                      titulo: '¡Una pared!',
                      narracion: 'Ahora el sensor detecta una pared enfrente.',
                      emojis: '🤖🧱',
                      pregunta: '¿Qué hace?',
                      opciones: ['Gira', 'Avanza y choca', 'Se queda quieto para siempre'],
                      correcta: 0,
                      explicacion: 'La condición es verdadera: gira.',
                    ),
                    EscenaBio(
                      titulo: 'La batería',
                      narracion: '“Si la batería es menor que 10, regresa a cargar; si no, sigue limpiando.” Su batería está en 5.',
                      emojis: '🔋🏠',
                      pregunta: '¿Qué hace?',
                      opciones: ['Regresa a cargar', 'Sigue limpiando', 'Barre más rápido'],
                      correcta: 0,
                      explicacion: '5 es menor que 10: la condición es verdadera.',
                    ),
                    EscenaBio(
                      titulo: 'Tu idea',
                      narracion: 'Quieres que el robot no se caiga por las escaleras.',
                      emojis: '🤖🪜',
                      pregunta: '¿Qué decisión le programarías?',
                      opciones: ['Si hay escalón, regresa; si no, avanza', 'Avanza siempre', 'Gira siempre'],
                      correcta: 0,
                      explicacion: '¡Pensaste como programador!',
                    ),
                  ],
                  mensajeFinal: 'El robot decide con sus sensores y con “si… si no”.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p3_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseRelacionar(const [
                      ('Condición', 'Una pregunta que es verdadera o falsa.'),
                      ('si', 'Lo que se hace cuando es verdadera.'),
                      ('si no', 'Lo que se hace cuando es falsa.'),
                      ('Sensor', 'Le dice a la máquina lo que pasa a su alrededor.'),
                    ], color: _c2, instruccion: 'Relaciona cada palabra.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '“Si está oscuro, enciende la luz; si no, apágala.” Es mediodía y hay mucho sol. ¿Qué pasa?',
                        opciones: ['Se apaga la luz', 'Se enciende la luz', 'Parpadea'],
                        correcta: 0,
                        explicacion: 'No está oscuro: se hace lo del “si no”.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes usar “si… si no”.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Decisiones con variables',
      emoji: '🧠',
      color: _c3,
      intro: 'Los videojuegos revisan sus variables para decidir: ¿ganaste?, ¿se acabaron tus vidas? ¡Descúbrelo!',
      mensajeFinal: '¡Tus programas deciden con variables!',
      pasos: [
        PasoBio(
            'Según sea…',
            TipoPasoBio.juego,
            'p3_m3_segun',
            (a) => situacion(
                  a,
                  titulo: 'Muchos caminos: según sea…',
                  color: _c3,
                  escenas: const [
                    EscenaBio(
                      titulo: 'El elevador',
                      narracion: 'El programa del elevador dice: “según sea el botón: 1 → primer piso, 2 → segundo piso, 3 → tercer piso”. Presionas el 3.',
                      emojis: '🛗3️⃣',
                      pregunta: '¿A dónde va el elevador?',
                      opciones: ['Al tercer piso', 'Al primer piso', 'Se queda quieto'],
                      correcta: 0,
                      explicacion: 'Una decisión múltiple elige el camino que corresponde al dato.',
                    ),
                    EscenaBio(
                      titulo: 'Las medallas',
                      narracion: '“Según sea tu lugar: 1 → oro 🥇, 2 → plata 🥈, 3 → bronce 🥉.” Tu héroe llegó en segundo lugar.',
                      emojis: '🏃🥈',
                      pregunta: '¿Qué medalla recibe?',
                      opciones: ['Plata', 'Oro', 'Bronce'],
                      correcta: 0,
                      explicacion: 'El dato es 2, así que toma el camino de la plata.',
                    ),
                    EscenaBio(
                      titulo: 'El semáforo',
                      narracion: '“Según sea el color: verde → avanza, amarillo → con cuidado, rojo → detente.” El semáforo está en amarillo.',
                      emojis: '🚦🟡',
                      pregunta: '¿Qué hace el auto?',
                      opciones: ['Pasa con cuidado', 'Acelera', 'Se detiene para siempre'],
                      correcta: 0,
                      explicacion: 'Tres colores, tres caminos: una decisión múltiple.',
                    ),
                  ],
                  mensajeFinal: 'Con “según sea” un programa elige entre muchos caminos.',
                )),
        PasoBio(
            '¿Qué decide el programa?',
            TipoPasoBio.laboratorio,
            'p3_m3_traza',
            (a) => TrazaVariables(
                  actividad: a,
                  seccion: '1. Laboratorio',
                  titulo: '¿Qué decide el programa?',
                  color: _c3,
                  programas: programasDecisiones,
                  mensajeFinal: 'El programa revisó sus variables y eligió un camino. ¡Así deciden los videojuegos!',
                )),
        PasoBio('Video del tema', TipoPasoBio.video, 'p3_m3_video',
            (a) => video(a, clave: 'decide_3', titulo: 'Video: las decisiones', tema: 'cómo deciden los programas', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p3_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'vidas = 2. “Si vidas = 0, fin del juego; si no, sigue jugando.” ¿Qué pasa?',
                        opciones: ['Sigue jugando', 'Fin del juego', 'Gana un premio'],
                        correcta: 0,
                        explicacion: '2 no es 0: la condición es falsa.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'puntos = 9. “Si puntos ≥ 10, ganas.” ¿Cuántos puntos te faltan para ganar?',
                        opciones: ['1', '10', '0'],
                        correcta: 0,
                        explicacion: 'Con 10 puntos la condición ya es verdadera.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes usar decisiones con variables.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El héroe elige su camino',
      emoji: '🏆',
      color: Color(0xFFD84315),
      intro: '¡Último desafío! Tu héroe llega al cruce de caminos. Programa sus decisiones para llegar al castillo.',
      mensajeFinal: '¡Tu héroe llegó al castillo!',
      pasos: [
        PasoBio(
            'El cruce de caminos',
            TipoPasoBio.reto,
            'p3_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'El cruce de caminos',
                  color: const Color(0xFFD84315),
                  escenas: const [
                    EscenaBio(
                      titulo: 'La puerta',
                      narracion: 'Una puerta tiene un letrero: “Si tienes la llave, entra; si no, busca otro camino”. Tu héroe tiene la llave.',
                      emojis: '🚪🔑',
                      pregunta: '¿Qué hace tu héroe?',
                      opciones: ['Entra', 'Busca otro camino', 'Se regresa a casa'],
                      correcta: 0,
                      explicacion: 'La condición es verdadera.',
                    ),
                    EscenaBio(
                      titulo: 'El dragón',
                      narracion: '“Si el dragón está dormido, pasa caminando; si no, espera.” El dragón ronca.',
                      emojis: '🐉💤',
                      pregunta: '¿Qué hace tu héroe?',
                      opciones: ['Pasa caminando', 'Espera', 'Despierta al dragón'],
                      correcta: 0,
                      explicacion: 'Está dormido: la condición es verdadera.',
                    ),
                    EscenaBio(
                      titulo: 'Tu regla',
                      narracion: 'Hay un puente que se mueve con el viento.',
                      emojis: '🌉🌬️',
                      pregunta: '¿Cuál es la mejor decisión para tu héroe?',
                      opciones: ['Si hay mucho viento, espera; si no, cruza', 'Cruza siempre', 'Nunca cruces'],
                      correcta: 0,
                      explicacion: 'Una buena decisión revisa la condición antes de actuar.',
                    ),
                  ],
                  mensajeFinal: '¡Ahora programa las decisiones del camino!',
                )),
        PasoBio(
            'Programa el camino',
            TipoPasoBio.laboratorio,
            'p3_int_traza',
            (a) => TrazaVariables(
                  actividad: a,
                  seccion: 'Integradora',
                  titulo: 'Programa el camino',
                  color: const Color(0xFFD84315),
                  programas: programasCamino,
                  mensajeFinal: 'Tus programas decidieron con los datos de tu héroe.',
                )),
        PasoBio(
            'Supercerebro de decisiones',
            TipoPasoBio.reto,
            'p3_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFD84315),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué puede ser una condición?',
                        opciones: ['Verdadera o falsa', 'Roja o azul', 'Grande o chica'],
                        correcta: 0,
                        explicacion: 'Solo tiene dos respuestas.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuándo se hace lo que está en “si no”?',
                        opciones: ['Cuando la condición es falsa', 'Siempre', 'Nunca'],
                        correcta: 0,
                        explicacion: 'Es el otro camino.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué usa una puerta automática para decidir si se abre?',
                        opciones: ['Un sensor', 'Una llave', 'Un dibujo'],
                        correcta: 0,
                        explicacion: 'El sensor detecta si alguien se acerca.',
                      ),
                    ], color: const Color(0xFFD84315), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Experto en Decisiones»!',
                )),
      ],
    ),
  ],
);
