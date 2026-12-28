import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'animacion.dart';
import 'cazaerrores.dart';
import 'fondos_pro.dart';
import 'ilustraciones_pro.dart';
import 'pro_tema1.dart' show robot, cazar, conGemas;
import 'robot.dart';

/// Programación · Tema 5: Crea, comparte y mejora.

const _c1 = Color(0xFFE53935);
const _c2 = Color(0xFF00897B);
const _c3 = Color(0xFF5E35B1);
const _ci = Color(0xFF455A64);

const programasDepurar = [
  ProgramaConErrores(
    titulo: 'Lavarse los dientes',
    objetivo: 'cepillarse los dientes en el orden correcto.',
    logro: 'Con los pasos en desorden, el algoritmo no funciona.',
    lineas: [
      LineaCodigo('Inicio'),
      LineaCodigo('Tomar el cepillo'),
      LineaCodigo('Cepillar los dientes',
          opciones: ['Poner pasta en el cepillo', 'Guardar el cepillo', 'Enjuagar la boca'],
          tipo: 'Pasos en desorden',
          explicacion: 'Primero va la pasta y después se cepilla.'),
      LineaCodigo('Poner pasta en el cepillo',
          opciones: ['Cepillar los dientes', 'Tomar el cepillo', 'Fin'], tipo: 'Pasos en desorden', explicacion: 'Después de la pasta, se cepilla.'),
      LineaCodigo('Enjuagar la boca'),
      LineaCodigo('Fin'),
    ],
  ),
  ProgramaConErrores(
    titulo: '¿Ganaste?',
    objetivo: 'mostrar “¡Ganaste!” si tienes 10 puntos o más, y “Sigue jugando” si no.',
    logro: 'La decisión estaba al revés: por eso el juego felicitaba a quien perdía.',
    lineas: [
      LineaCodigo('inicio'),
      LineaCodigo('puntos = 12'),
      LineaCodigo('si puntos es menor que 10',
          opciones: ['si puntos es 10 o más', 'si puntos es 0', 'repetir 10 veces'],
          tipo: 'Decisión equivocada',
          explicacion: 'Para ganar necesitas 10 o más puntos.'),
      LineaCodigo('mostrar “¡Ganaste!”', sangria: 1),
      LineaCodigo('si no'),
      LineaCodigo('mostrar “Sigue jugando”', sangria: 1),
      LineaCodigo('fin'),
    ],
  ),
  ProgramaConErrores(
    titulo: 'Contar del 1 al 5',
    objetivo: 'mostrar los números 1, 2, 3, 4 y 5.',
    logro: 'El número nunca llegaba a 6: el ciclo no terminaba nunca.',
    lineas: [
      LineaCodigo('inicio'),
      LineaCodigo('numero = 1'),
      LineaCodigo('repetir mientras numero sea 5 o menos'),
      LineaCodigo('mostrar numero', sangria: 1),
      LineaCodigo('numero = numero − 1',
          sangria: 1,
          opciones: ['numero = numero + 1', 'numero = 1', 'numero = 0'],
          tipo: 'Nunca termina',
          explicacion: 'Restando, el número nunca pasa de 5 y el ciclo no para.'),
      LineaCodigo('fin'),
    ],
  ),
];

const programasFeria = [
  ProgramaConErrores(
    titulo: 'El juego de la manzana',
    objetivo: 'sumar 1 punto cada vez que el héroe atrapa una manzana.',
    logro: 'Ahora el marcador sube en lugar de bajar.',
    lineas: [
      LineaCodigo('inicio'),
      LineaCodigo('puntos = 0'),
      LineaCodigo('repetir 5 veces'),
      LineaCodigo('atrapar manzana 🍎', sangria: 1),
      LineaCodigo('puntos = puntos − 1',
          sangria: 1,
          opciones: ['puntos = puntos + 1', 'puntos = 0', 'puntos = 5'],
          tipo: 'Marcador al revés',
          explicacion: 'Al atrapar una manzana se suma, no se resta.'),
      LineaCodigo('mostrar puntos'),
      LineaCodigo('fin'),
    ],
  ),
  ProgramaConErrores(
    titulo: 'La historia del dragón',
    objetivo: 'que el dragón salude, vuele y después se despida.',
    logro: 'La historia ya tiene principio, desarrollo y final en orden.',
    lineas: [
      LineaCodigo('inicio'),
      LineaCodigo('dragón dice “¡Adiós!”',
          opciones: ['dragón dice “¡Hola!”', 'dragón vuela', 'fin'], tipo: 'Pasos en desorden', explicacion: 'Primero saluda; la despedida va al final.'),
      LineaCodigo('dragón vuela 🐉'),
      LineaCodigo('dragón dice “¡Hola!”',
          opciones: ['dragón dice “¡Adiós!”', 'dragón vuela', 'inicio'], tipo: 'Pasos en desorden', explicacion: 'Al final se despide.'),
      LineaCodigo('fin'),
    ],
  ),
];

final proTema5 = TemaBio(
  numero: 5,
  mundo: 'pro',
  estilo: estiloPro(FondoPro.bichos),
  titulo: 'Crea, comparte y mejora',
  saludo: '¡Ya sabes programar! Ahora vas a crear tus propios proyectos, mostrarlos y mejorarlos. Y recuerda: equivocarse es parte de programar.',
  misionDelTema: 'Llegó la Feria de Proyectos. Aprende a usar los errores como pistas, crea tu propio proyecto y preséntalo.',
  color: _ci,
  insignia: 'Creador de Proyectos',
  emojiInsignia: '🚀',
  emojisPanel: const ['🐞', '🎬', '🤖', '🚀', '🏅'],
  videos: const {
    'errores_1': 'assets/videos/errores_bugs.mp4',
    'errores_2': 'assets/videos/errores_proyectos.mp4',
    'errores_3': 'assets/videos/errores_robots.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Los errores son pistas',
      emoji: '🐞',
      color: _c1,
      intro: 'A los errores de los programas se les llama “bugs” (bichos). ¡Cada error es una pista para encontrar la solución!',
      mensajeFinal: '¡Eres un gran cazador de bichos!',
      pasos: [
        PasoBio(
            'Los errores',
            TipoPasoBio.explicacion,
            'p5_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Errores',
                  titulo: 'Los errores (bugs)',
                  color: _c1,
                  il: ilErrores,
                  textos: const [
                    'Un error o “bug” es algo que hace que el programa no funcione como queríamos. ¡Todos los programadores se equivocan!',
                    'Hay tres tipos de bichos: la orden está mal escrita y la computadora no la entiende; la orden es imposible, como dividir entre cero, y el programa se detiene; o el programa funciona, pero da un resultado equivocado. ¡Cada uno es una pista!',
                    'Para encontrarlos, los programadores prueban su programa con muchos datos distintos. Depurar es buscar el error, corregirlo y volver a probar, hasta que todo funciona.',
                    'En 1947, la programadora Grace Hopper encontró una polilla dentro de una computadora que fallaba. ¡Desde entonces a los errores se les dice “bugs”!',
                  ],
                  izquierda: const [
                    Parte('sintaxis', 'Mal escrita', '(no la entiende)', '✍️', Color(0xFFE53935),
                        '“avanzr” en lugar de “avanzar”: la computadora no entiende la orden.'),
                    Parte('logico', 'Resultado equivocado', '(hace otra cosa)', '🤔', Color(0xFFFB8C00),
                        'El programa funciona, pero hace algo distinto: recoge la gema antes de llegar a ella.'),
                  ],
                  derecha: const [
                    Parte('ejecucion', 'Imposible', '(se detiene)', '💥', Color(0xFF8E24AA),
                        'Una orden que no se puede hacer, como repartir 10 dulces entre 0 niños.'),
                    Parte('depurar', 'Depurar', '(buscar y corregir)', '🔍', Color(0xFF00897B), 'Probar, encontrar el error, corregirlo y volver a probar.'),
                  ],
                  resaltar: const {
                    1: {'sintaxis', 'logico', 'ejecucion'},
                    2: {'depurar'},
                  },
                  mensajeFinal: '¡Ahora caza los bichos del robot!',
                )),
        PasoBio(
            'Arregla el robot',
            TipoPasoBio.simulacion,
            'p5_m1_robot',
            (a) => robot(
                  a,
                  seccion: 'Simulación',
                  titulo: 'Arregla el robot',
                  color: _c1,
                  mensajeFinal: 'Ejecutaste, observaste, encontraste el error y lo corregiste. ¡Eso es depurar!',
                  niveles: [
                    NivelRobot(
                      titulo: 'Falta un paso',
                      instruccion: 'Este programa ya está escrito, pero el robot no llega. Ejecútalo, mira dónde se queda y corrígelo.',
                      mapa: const ['S...M'],
                      inicial: () => [av(), av(), av()],
                      logro: 'Faltaba un “avanzar”.',
                      pista: '¿Cuántos cuadros le faltaron al robot para llegar?',
                    ),
                    NivelRobot(
                      titulo: 'El giro equivocado',
                      instruccion: 'El robot choca. Busca el bloque que lo manda por el camino equivocado, tócalo, bórralo 🗑️ y pon el correcto.',
                      mapa: const ['S.#', '#.#', '#.M'],
                      inicial: () => [av(), gi(), av(), av(), gi(), av()],
                      logro: 'El primer giro debía ser a la derecha.',
                      pista: 'Después de avanzar 1, ¿hacia dónde tiene que ir el robot para bajar?',
                    ),
                    NivelRobot(
                      titulo: 'La gema olvidada',
                      instruccion: 'El robot llega a la meta, pero no recoge la gema. Corrige el programa.',
                      mapa: const ['S.G.M'],
                      bloques: conGemas.union({TipoBloque.repetir}),
                      inicial: () => [
                        rep(4, [av()]),
                        rc()
                      ],
                      logro: 'Hay que recoger la gema cuando el robot está sobre ella, no al final.',
                      pista: '¿En qué cuadro está la gema? ¿Qué pasa si recoges justo ahí?',
                    ),
                    NivelRobot(
                      titulo: 'El ciclo infinito',
                      instruccion: 'Este programa nunca termina. ¿Qué bloque dentro del “mientras” está mal?',
                      mapa: const ['S...M'],
                      bloques: const {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.mientras},
                      condiciones: const [Cond.noMeta],
                      inicial: () => [
                        mientras(Cond.noMeta, [gd()])
                      ],
                      logro: 'Girar nunca acerca al robot a la meta; avanzar sí.',
                      pista: '¿El bloque de adentro acerca al robot a la meta?',
                    ),
                  ],
                )),
        PasoBio(
            'Caza los bichos',
            TipoPasoBio.laboratorio,
            'p5_m1_caza',
            (a) => cazar(
                  a,
                  seccion: 'Laboratorio',
                  titulo: 'Caza los bichos',
                  color: _c1,
                  programas: programasDepurar,
                  mensajeFinal: '¡Encontraste las pistas y corregiste los programas!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p5_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'Tu programa no funciona. ¿Qué es lo mejor que puedes hacer?',
                        opciones: ['Buscar la pista, corregir y volver a probar', 'Borrar todo y rendirte', 'Esperar a que se arregle solo'],
                        correcta: 0,
                        explicacion: '¡Así trabajan los programadores!',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué a los errores se les dice “bugs”?',
                        opciones: ['Por una polilla que se metió en una computadora', 'Porque son azules', 'Por un videojuego'],
                        correcta: 0,
                        explicacion: 'La encontró Grace Hopper en 1947.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Los errores ya no te asustan.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Crea tu proyecto',
      emoji: '🎬',
      color: _c2,
      intro: 'Con lo que aprendiste puedes crear juegos, historias y animaciones. ¡Hoy creas el tuyo!',
      mensajeFinal: '¡Creaste tu propio proyecto!',
      pasos: [
        PasoBio(
            '¿Qué puedes crear?',
            TipoPasoBio.explicacion,
            'p5_m2_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '1. Ideas',
                  titulo: '¿Qué puedes crear?',
                  color: _c2,
                  textoZati: 'Los programas pueden ser divertidos o útiles. Toca cada tarjeta para buscar ideas.',
                  grupos: const [
                    GrupoTarjetas('Divertidos', Color(0xFFFFAB19), Icons.celebration_rounded, [
                      TarjetaInfo(Icons.sports_esports_rounded, 'Videojuegos', 'Un personaje que atrapa estrellas y suma puntos.'),
                      TarjetaInfo(Icons.movie_rounded, 'Animaciones', 'Personajes que se mueven, saltan y bailan.'),
                      TarjetaInfo(Icons.auto_stories_rounded, 'Historias interactivas', 'Tú eliges qué hace el personaje y la historia cambia.'),
                    ]),
                    GrupoTarjetas('Útiles', _c2, Icons.volunteer_activism_rounded, [
                      TarjetaInfo(Icons.storefront_rounded, 'Cuentas de la tiendita', 'Suma lo que se vende en el día.'),
                      TarjetaInfo(Icons.alarm_rounded, 'Recordatorio de tareas', 'Te avisa cuando toca hacer la tarea.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Alarma para regar', 'Avisa cuando la tierra de las plantas está seca.'),
                    ]),
                  ],
                  mensajeFinal: '¡Ahora crea tu animación!',
                )),
        PasoBio('Estudio de animación', TipoPasoBio.juego, 'p5_m2_anim', (a) => EstudioAnimacion(actividad: a, color: _c2)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p5_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseRelacionar(const [
                      ('Secuencia', 'Las acciones van una tras otra.'),
                      ('Repetir', 'Hace que el baile se repita.'),
                      ('Decidir', 'La historia cambia según lo que elijas.'),
                      ('Variable', 'Guarda los puntos del juego.'),
                    ], color: _c2, instruccion: 'Relaciona cada idea con su uso en un proyecto.'),
                  ],
                  mensajeFinal: 'Sabes qué usar para crear tus proyectos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Programa un robot',
      emoji: '🤖',
      color: _c3,
      intro: 'Los robots hacen tareas en fábricas, hospitales y casas. ¡Programa uno para que haga su trabajo!',
      mensajeFinal: '¡Tu robot terminó su tarea!',
      pasos: [
        PasoBio(
            'El robot ayudante',
            TipoPasoBio.simulacion,
            'p5_m3_robot',
            (a) => robot(
                  a,
                  seccion: 'Simulación',
                  titulo: 'El robot ayudante',
                  color: _c3,
                  mensajeFinal: 'Tu robot recogió, entregó y dibujó. ¡Así se programan los robots de verdad!',
                  niveles: [
                    const NivelRobot(
                      titulo: 'Las tres gemas',
                      instruccion: 'El robot debe recoger las 3 piezas 💎 y llevarlas a la meta.',
                      mapa: ['SG.G', '###.', 'M.G.'],
                      bloques: conGemas,
                      logro: 'Recogiste todas las piezas.',
                      pista: 'En la orilla derecha, ¿hacia dónde gira para bajar?',
                    ),
                    const NivelRobot(
                      titulo: 'Las piezas',
                      instruccion: 'Recoge las 2 piezas 💎 de la fábrica y llega a la meta.',
                      mapa: ['S.G#', '##.#', 'MG.#'],
                      bloques: conGemas,
                      logro: 'Entregaste las piezas.',
                      pista: '¿Dónde está la primera pieza? Recógela y luego busca la siguiente.',
                    ),
                    NivelRobot(
                      titulo: 'Al cuadrado le falta un lado',
                      instruccion: 'El robot pinta un cuadrado en el piso, pero le falta un lado. Toca el número del “repetir” para corregirlo.',
                      mapa: const ['.....', '.....', '.....', '.....'],
                      dir: Dir.arriba,
                      bloques: const {TipoBloque.avanzar, TipoBloque.derecha, TipoBloque.repetir},
                      dibujo: figura(const [(0, 3), (0, 1), (2, 1), (2, 3), (0, 3)]),
                      inicial: () => [
                        rep(3, [av(), av(), gd()])
                      ],
                      logro: 'Un cuadrado tiene 4 lados: el ciclo debía repetirse 4 veces.',
                      pista: '¿Cuántos lados tiene un cuadrado?',
                    ).conInicio(0, 3),
                  ],
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'p5_m3_video',
            (a) => video(a,
                clave: 'errores_3', titulo: 'Video: crea y mejora', tema: 'cómo crear, probar y mejorar programas', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p5_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué hace un robot cuando recibe un programa?',
                        opciones: ['Sigue las instrucciones una por una', 'Hace lo que quiere', 'Nada'],
                        correcta: 0,
                        explicacion: 'Igual que tu robot en la simulación.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Dónde trabajan robots programados?',
                        opciones: ['En fábricas, hospitales y casas', 'Solo en las películas', 'En ningún lugar'],
                        correcta: 0,
                        explicacion: '¡Están en muchos lugares!',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes programar robots.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'Feria de proyectos',
      emoji: '🏆',
      color: Color(0xFFD84315),
      intro: '¡Llegó la Feria de Proyectos! Presenta tu trabajo, explica tu código a Zati y ayuda a mejorar los proyectos de tus compañeros.',
      mensajeFinal: '¡Fuiste estrella de la feria!',
      pasos: [
        PasoBio(
            'Presenta tu proyecto',
            TipoPasoBio.reto,
            'p5_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'Presenta tu proyecto',
                  color: const Color(0xFFD84315),
                  escenas: const [
                    EscenaBio(
                      titulo: 'Tu turno',
                      narracion: 'Zati llega a tu mesa y pregunta: “¿Qué hace tu proyecto?”.',
                      emojis: '🧑‍💻🎬',
                      pregunta: '¿Cómo empiezas?',
                      opciones: ['Explico qué hace y para qué sirve', 'No digo nada', 'Digo que es muy difícil'],
                      correcta: 0,
                      explicacion: 'Primero se cuenta la idea del proyecto.',
                    ),
                    EscenaBio(
                      titulo: 'El código',
                      narracion: 'Zati pregunta: “¿Por qué usaste un repetir?”.',
                      emojis: '🔁🤔',
                      pregunta: '¿Qué le respondes?',
                      opciones: ['Para no escribir lo mismo muchas veces', 'Porque se ve bonito', 'No sé'],
                      correcta: 0,
                      explicacion: 'Explicar tu código ayuda a otros a aprender.',
                    ),
                    EscenaBio(
                      titulo: 'Un error en vivo',
                      narracion: 'Cuando lo muestras, tu personaje camina hacia el lado equivocado.',
                      emojis: '😅🐞',
                      pregunta: '¿Qué haces?',
                      opciones: ['Digo: “¡Encontré una pista!” y lo corrijo', 'Me enojo', 'Apago la computadora'],
                      correcta: 0,
                      explicacion: 'Los errores son oportunidades para mejorar.',
                    ),
                    EscenaBio(
                      titulo: 'Una idea nueva',
                      narracion: 'Un compañero te dice que le gustaría que tu juego tuviera música.',
                      emojis: '🎵💡',
                      pregunta: '¿Qué haces?',
                      opciones: ['Le doy las gracias y lo pruebo', 'Le digo que no sabe', 'Lo ignoro'],
                      correcta: 0,
                      explicacion: 'Las ideas de otros mejoran los proyectos.',
                    ),
                  ],
                  mensajeFinal: '¡Presentaste muy bien tu proyecto!',
                )),
        PasoBio(
            'Mejora los proyectos',
            TipoPasoBio.laboratorio,
            'p5_int_caza',
            (a) => cazar(
                  a,
                  seccion: 'Integradora',
                  titulo: 'Mejora los proyectos',
                  color: const Color(0xFFD84315),
                  programas: programasFeria,
                  mensajeFinal: 'Ayudaste a tus compañeros a mejorar sus proyectos.',
                )),
        PasoBio(
            'El logo de la feria',
            TipoPasoBio.simulacion,
            'p5_int_robot',
            (a) => robot(
                  a,
                  seccion: 'Integradora',
                  titulo: 'El logo de la feria',
                  color: const Color(0xFFD84315),
                  heroe: true,
                  mensajeFinal: '¡Tu héroe pintó el logo de la Feria de Proyectos!',
                  niveles: [
                    NivelRobot(
                      titulo: 'El logo',
                      instruccion: 'Tu héroe pinta el logo de la feria: una letra T.',
                      mapa: const ['.....', '.....', '.....', '.....'],
                      dir: Dir.derecha,
                      dibujo: figura(const [(0, 0), (4, 0)])..addAll(figura(const [(2, 0), (2, 3)])),
                      logro: '¡El logo quedó perfecto!',
                      pista: 'Primero la línea de arriba. ¿Cómo regresas al centro para bajar?',
                    ).conInicio(0, 0),
                  ],
                )),
        PasoBio(
            'Supercerebro de programación',
            TipoPasoBio.reto,
            'p5_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFD84315),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es un algoritmo?',
                        opciones: ['Pasos ordenados para resolver un problema', 'Un tipo de computadora', 'Un error'],
                        correcta: 0,
                        explicacion: '¡Lo aprendiste en el Tema 1!',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué guarda una variable?',
                        opciones: ['Un dato, como los puntos', 'Una pantalla', 'Un ratón'],
                        correcta: 0,
                        explicacion: 'Es como una caja con nombre.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué hace un ciclo?',
                        opciones: ['Repite instrucciones', 'Borra el programa', 'Apaga la computadora'],
                        correcta: 0,
                        explicacion: 'Repite sin escribir muchas veces.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué hace una decisión (si… si no)?',
                        opciones: ['Elige un camino según una condición', 'Repite siempre', 'Guarda un número'],
                        correcta: 0,
                        explicacion: 'Revisa si algo es verdadero o falso.',
                      ),
                    ], color: const Color(0xFFD84315), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Creador de Proyectos»!',
                )),
      ],
    ),
  ],
);
