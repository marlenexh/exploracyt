import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'fondos_pro.dart';
import 'ilustraciones_pro.dart';
import 'lenguajes.dart';
import 'tienda.dart';
import 'variables.dart';

/// Programación · Tema 2: Guarda datos (códigos, lenguajes y variables).

const _c1 = Color(0xFF1E88E5);
const _c2 = Color(0xFFFFA000);
const _c3 = Color(0xFF8E24AA);
const _ci = Color(0xFF00897B);

const programasVariables = [
  ProgramaVar(
    titulo: 'El marcador',
    instrucciones: [
      Instr.asignar('puntos', 0, nota: '🎮 empieza el juego'),
      Instr.sumar('puntos', 5, nota: '⭐ atrapas una estrella'),
      Instr.sumar('puntos', 5, nota: '⭐ atrapas otra estrella'),
      Instr.mostrar('Tienes {puntos} puntos'),
    ],
    pregunta: '¿Cuánto valdrá «puntos» al final?',
    opciones: ['10', '5', '0'],
    logro: 'La caja «puntos» empezó en 0 y cada estrella le sumó 5: 0 + 5 + 5 = 10.',
  ),
  ProgramaVar(
    titulo: 'Las vidas',
    instrucciones: [
      Instr.asignar('vidas', 3, nota: '❤️ empiezas con 3 vidas'),
      Instr.sumar('vidas', -1, nota: '👾 te toca un bicho'),
      Instr.sumar('vidas', 1, nota: '💖 encuentras un corazón'),
      Instr.sumar('vidas', -1, nota: '👾 otro bicho'),
    ],
    pregunta: '¿Cuántas vidas quedarán al final?',
    opciones: ['2', '3', '1'],
    logro: 'La caja «vidas» cambió 3 veces: 3 − 1 + 1 − 1 = 2.',
  ),
  ProgramaVar(
    titulo: 'El saludo',
    instrucciones: [
      Instr.asignar('nombre', '{heroe}', nota: '🦸 el nombre de tu héroe'),
      Instr.mostrar('¡Hola, {nombre}!'),
    ],
    pregunta: '¿Qué aparecerá en la pantalla?',
    opciones: ['¡Hola, y el nombre de tu héroe!', '¡Hola, nombre!', 'Nada'],
    logro: 'La computadora buscó qué había en la caja «nombre» y lo escribió en la pantalla.',
  ),
];

const programasCambios = [
  ProgramaVar(
    titulo: 'La alcancía',
    instrucciones: [
      Instr.asignar('monedas', 10, nota: '🐷 tienes 10 monedas'),
      Instr.sumar('monedas', 5, nota: '🎁 te regalan 5'),
      Instr.sumar('monedas', -8, nota: '🍦 compras un helado'),
      Instr.mostrar('Te quedan {monedas} monedas'),
    ],
    pregunta: '¿Cuántas monedas quedarán?',
    opciones: ['7', '15', '2'],
    logro: '10 + 5 = 15, y 15 − 8 = 7. ¡La caja guardó cada cambio!',
  ),
  ProgramaVar(
    titulo: 'Tu edad',
    instrucciones: [
      Instr.preguntar('edad', [9, 10, 11], nota: '⌨️ entrada: tú das el dato'),
      Instr.sumar('edad', 1, nota: '⚙️ proceso: suma 1'),
      Instr.mostrar('El próximo año tendrás {edad} años'),
    ],
    antes: false,
    pregunta: 'Si alguien escribe 9, ¿qué mostrará la pantalla?',
    opciones: ['El próximo año tendrás 10 años', 'El próximo año tendrás 9 años', 'El próximo año tendrás 1 año'],
    logro: 'Entrada: el dato que das. Proceso: sumar 1. Salida: el mensaje en la pantalla.',
  ),
  ProgramaVar(
    titulo: 'El puntaje doble',
    instrucciones: [
      Instr.asignar('puntos', 4, nota: '⭐ ya tienes 4 puntos'),
      Instr.sumar('puntos', 4, nota: '✨ ¡bonus: se duplican!'),
      Instr.sumar('puntos', 2, nota: '⭐ una estrella más'),
      Instr.mostrar('Puntaje final: {puntos}'),
    ],
    pregunta: '¿Cuál será el puntaje final?',
    opciones: ['10', '8', '6'],
    logro: '4 + 4 = 8, y 8 + 2 = 10. Una variable puede cambiar muchas veces.',
  ),
];

final proTema2 = TemaBio(
  numero: 2,
  mundo: 'pro',
  estilo: estiloPro(FondoPro.tablero),
  titulo: 'Guarda datos',
  saludo: 'Los programas se escriben en lenguajes especiales y guardan información en “cajas” llamadas variables. ¡Vamos a descubrirlas!',
  misionDelTema:
      'Tu héroe necesita recordar sus puntos, sus vidas y sus monedas. Conoce cómo son los códigos, aprende a usar variables y ayúdale a comprar en la tienda del reino.',
  color: _ci,
  insignia: 'Guardián de los Datos',
  emojiInsignia: '📦',
  emojisPanel: const ['🐍', '🌐', '📦', '🪙', '💻'],
  videos: const {
    'datos_1': 'assets/videos/datos_lenguajes.mp4',
    'datos_2': 'assets/videos/datos_variables.mp4',
    'datos_3': 'assets/videos/datos_cambios.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Los códigos y los lenguajes',
      emoji: '🐍',
      color: _c1,
      intro: 'Las computadoras entienden lenguajes de programación. ¡Mira cómo se escribe la misma orden en varios de ellos!',
      mensajeFinal: '¡Ya sabes cómo son los códigos!',
      pasos: [
        PasoBio('Una orden, muchos lenguajes', TipoPasoBio.explicacion, 'p2_m1_leng', (a) => LenguajesIlustrados(actividad: a, color: _c1)),
        PasoBio(
            'Memorama de lenguajes',
            TipoPasoBio.juego,
            'p2_m1_mem',
            (a) => memorama(
                  a,
                  titulo: 'Memorama de lenguajes',
                  color: _c1,
                  instruccion: 'Encuentra cada lenguaje con lo que hace mejor.',
                  pares: const [
                    ('🐍', 'Python', 'Ciencia e inteligencia artificial'),
                    ('🌐', 'JavaScript', 'Páginas de internet'),
                    ('⚙️', 'C++', 'Videojuegos grandes y robots'),
                    ('🧩', 'Bloques', 'Para empezar sin escribir'),
                    ('📄', 'Código', 'Instrucciones escritas'),
                    ('0️⃣', 'Lenguaje máquina', 'Ceros y unos'),
                  ],
                  mensajeFinal: '¡Conoces varios lenguajes de programación!',
                )),
        PasoBio(
            '¿Para la computadora o para personas?',
            TipoPasoBio.laboratorio,
            'p2_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Es un código?',
                  color: _c1,
                  instruccion: 'Arrastra cada texto: ¿es código para la computadora o es para personas?',
                  grupos: const [GrupoClasificar('Código para la computadora', '💻', _c1), GrupoClasificar('Texto para personas', '🧑', Color(0xFF8D6E63))],
                  items: const [
                    ItemClasificar('🐍', 'print("¡Hola!")', 0, 'Es Python: muestra «¡Hola!».'),
                    ItemClasificar('⚙️', 'cout << "Gol";', 0, 'Es C++: muestra «Gol».'),
                    ItemClasificar('🧩', 'repetir 3 veces: saltar', 0, 'Son bloques: también es código.'),
                    ItemClasificar('🌐', 'console.log("Sí");', 0, 'Es JavaScript.'),
                    ItemClasificar('💌', 'Querida abuela: te extraño', 1, 'Es una carta para una persona.'),
                    ItemClasificar('🛒', 'Lista: tortillas, frijol, jitomate', 1, 'Es la lista del mandado.'),
                    ItemClasificar('📖', 'Había una vez un ajolote…', 1, 'Es un cuento.'),
                    ItemClasificar('📝', 'Tarea: leer la página 20', 1, 'Es un recado.'),
                  ],
                  mensajeFinal: 'El código sigue las reglas de un lenguaje de programación para que la computadora lo entienda.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p2_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseRelacionar(const [
                      ('Código', 'Instrucciones escritas para la computadora.'),
                      ('Lenguaje de programación', 'Las reglas para escribir el código.'),
                      ('Traductor', 'Convierte el código en ceros y unos.'),
                      ('Bloques', 'Piezas que se arman sin escribir.'),
                    ], color: _c1, instruccion: 'Relaciona cada palabra con su significado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'La orden «saluda 3 veces» escrita en Python y en JavaScript, ¿hace lo mismo?',
                        opciones: ['Sí: se escribe distinto, pero hace lo mismo', 'No: hacen cosas diferentes', 'Solo funciona en Python'],
                        correcta: 0,
                        explicacion: 'Como «hola» y «hello»: distinto idioma, mismo mensaje.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué idioma entiende la computadora por dentro?',
                        opciones: ['Ceros y unos: el lenguaje máquina', 'Español', 'Dibujos'],
                        correcta: 0,
                        explicacion: 'Un programa traductor convierte el código que escribimos en ceros y unos.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Sabes qué es un código y qué es un lenguaje de programación.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Las variables',
      emoji: '📦',
      color: _c2,
      intro: '¿Cómo recuerda un videojuego tus puntos? ¡Los guarda en cajas llamadas variables!',
      mensajeFinal: '¡Ya sabes usar variables!',
      pasos: [
        PasoBio(
            'Cajas con nombre',
            TipoPasoBio.explicacion,
            'p2_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Variables',
                  titulo: '¿Qué es una variable?',
                  color: _c2,
                  il: ilVariables,
                  textos: const [
                    'Los programas necesitan recordar cosas: tus puntos, tus vidas o tu nombre. Para eso usan variables.',
                    'Una variable es como una caja con etiqueta: la etiqueta es su nombre y adentro se guarda un dato.',
                    'Puede guardar números, como vidas = 3, o palabras, como nombre = "Luna". Las palabras van entre comillas.',
                    '¡Y su valor puede cambiar! Cuando atrapas una estrella: puntos = puntos + 5. Si un dato nunca cambia, como los 7 días de la semana, se llama constante.',
                  ],
                  izquierda: const [
                    Parte('etiqueta', 'Nombre', '(la etiqueta)', '🏷️', Color(0xFFFFA000), 'Así se llama la variable: «puntos».'),
                    Parte('valor', 'Valor', '(lo que guarda)', '🔢', Color(0xFFE65100), 'El dato que hay dentro de la caja. ¡Puede cambiar!'),
                  ],
                  derecha: const [
                    Parte('numero', 'Número', '(vidas = 3)', '❤️', Color(0xFFE53935), 'Una variable que guarda un número.'),
                    Parte('texto', 'Palabra', '(nombre = "Luna")', '🔤', Color(0xFF8E24AA), 'Una variable que guarda una palabra, entre comillas.'),
                  ],
                  resaltar: const {
                    1: {'etiqueta', 'valor'},
                    2: {'numero', 'texto'},
                    3: {'valor'},
                  },
                  mensajeFinal: '¡Ahora mira las variables en acción!',
                )),
        PasoBio(
            'Las cajas en acción',
            TipoPasoBio.laboratorio,
            'p2_m2_traza',
            (a) => TrazaVariables(
                  actividad: a,
                  seccion: '2. Laboratorio',
                  titulo: 'Las cajas en acción',
                  color: _c2,
                  programas: programasVariables,
                  mensajeFinal: 'Viste cómo las variables guardan datos y cómo cambian con cada línea del programa.',
                )),
        PasoBio(
            '¿Número o palabra?',
            TipoPasoBio.juego,
            'p2_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Número o palabra?',
                  color: _c2,
                  instruccion: 'Cada dato va en una caja. ¿Es un número o una palabra?',
                  grupos: const [GrupoClasificar('Número', '🔢', Color(0xFFE65100)), GrupoClasificar('Palabra', '🔤', _c3)],
                  items: const [
                    ItemClasificar('❤️', 'vidas = 3', 0, '3 es un número.'),
                    ItemClasificar('⭐', 'puntos = 100', 0, '100 es un número.'),
                    ItemClasificar('🪙', 'monedas = 0', 0, '0 también es un número.'),
                    ItemClasificar('🎂', 'edad = 11', 0, 'La edad es un número.'),
                    ItemClasificar('🦸', 'nombre = "Luna"', 1, 'Va entre comillas: es una palabra.'),
                    ItemClasificar('🎨', 'color = "rojo"', 1, 'Es una palabra.'),
                    ItemClasificar('🏆', 'mensaje = "¡Ganaste!"', 1, 'Es texto.'),
                    ItemClasificar('🐶', 'mascota = "Chispa"', 1, 'Es un nombre: una palabra.'),
                  ],
                  mensajeFinal: 'Las variables guardan números o palabras (las palabras van entre comillas).',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p2_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilVariables, const {'etiqueta': 'Nombre', 'valor': 'Valor', 'numero': 'Número', 'texto': 'Palabra'},
                        color: _c2, instruccion: 'Nombra las partes de las variables.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'Si puntos = 7 y luego puntos = puntos + 3, ¿cuánto vale puntos?',
                        opciones: ['10', '7', '3'],
                        correcta: 0,
                        explicacion: '7 + 3 = 10: la caja guarda el valor nuevo.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Los meses del año siempre son 12. ¿Qué es ese dato?',
                        opciones: ['Una constante: no cambia', 'Una variable que cambia en cada juego', 'Un error'],
                        correcta: 0,
                        explicacion: 'Las constantes no cambian; las variables, sí.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes qué es una variable y cómo cambia.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Cambia los valores',
      emoji: '🔄',
      color: _c3,
      intro: 'Los programas reciben datos, los cambian y te muestran el resultado. ¡Haz cuentas como una computadora!',
      mensajeFinal: '¡Ya entiendes la entrada, el proceso y la salida!',
      pasos: [
        PasoBio(
            'Entrada, proceso y salida',
            TipoPasoBio.explicacion,
            'p2_m3_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '1. El viaje de los datos',
                  titulo: 'Entrada, proceso y salida',
                  color: _c3,
                  textoZati: 'Los programas reciben datos (entrada), hacen algo con ellos (proceso) y te muestran el resultado (salida). Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Entrada: le das datos', Color(0xFF1E88E5), Icons.input_rounded, [
                      TarjetaInfo(Icons.keyboard_rounded, 'Escribir en el teclado', 'Le das letras y números a la computadora.'),
                      TarjetaInfo(Icons.mic_rounded, 'Hablarle al micrófono', 'Tu voz también es un dato.'),
                      TarjetaInfo(Icons.gamepad_rounded, 'Presionar un botón', 'El control le avisa al juego qué quieres hacer.'),
                    ]),
                    GrupoTarjetas('Proceso: los cambia', Color(0xFFFFA000), Icons.settings_rounded, [
                      TarjetaInfo(Icons.calculate_rounded, 'Hacer cuentas', 'Sumar puntos o restar monedas.'),
                      TarjetaInfo(Icons.compare_arrows_rounded, 'Comparar', 'Revisar si ya ganaste.'),
                      TarjetaInfo(Icons.save_rounded, 'Guardar en una variable', 'Poner el dato nuevo en su caja.'),
                    ]),
                    GrupoTarjetas('Salida: te muestra', Color(0xFF43A047), Icons.output_rounded, [
                      TarjetaInfo(Icons.monitor_rounded, 'La pantalla', 'Ves tus puntos o un mensaje.'),
                      TarjetaInfo(Icons.volume_up_rounded, 'La bocina', 'Escuchas un sonido de victoria.'),
                      TarjetaInfo(Icons.print_rounded, 'La impresora', 'Sale tu trabajo en papel.'),
                    ]),
                  ],
                  mensajeFinal: '¡Los datos entran, se procesan y salen!',
                )),
        PasoBio(
            'Cuentas de computadora',
            TipoPasoBio.laboratorio,
            'p2_m3_traza',
            (a) => TrazaVariables(
                  actividad: a,
                  seccion: '2. Laboratorio',
                  titulo: 'Cuentas de computadora',
                  color: _c3,
                  programas: programasCambios,
                  mensajeFinal: 'Cambiaste valores, diste datos de entrada y viste la salida en la pantalla. ¡Como un programador!',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'p2_m3_video',
            (a) => video(a,
                clave: 'datos_3', titulo: 'Video: las variables', tema: 'cómo los programas guardan y cambian datos', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'p2_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('Entrada', 'El dato que le das al programa.'),
                      ('Proceso', 'Lo que el programa hace con el dato.'),
                      ('Salida', 'El resultado que te muestra.'),
                      ('Variable', 'La caja donde se guarda el dato.'),
                    ], color: _c3, instruccion: 'Relaciona cada palabra.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'monedas = 12 y luego monedas = monedas − 5. ¿Cuánto vale monedas?',
                        opciones: ['7', '17', '12'],
                        correcta: 0,
                        explicacion: '12 − 5 = 7.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes cambiar los valores de las variables.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La tienda del héroe',
      emoji: '🏆',
      color: Color(0xFF00897B),
      intro: '¡Último desafío! Tu héroe va de compras. Cada compra cambia la variable «monedas».',
      mensajeFinal: '¡Tu héroe está listo para la aventura!',
      pasos: [
        PasoBio('La tienda del héroe', TipoPasoBio.juego, 'p2_int_tienda', (a) => TiendaHeroe(actividad: a, color: const Color(0xFF00897B))),
        PasoBio(
            'Supercerebro de datos',
            TipoPasoBio.reto,
            'p2_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF00897B),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es una variable?',
                        opciones: ['Una caja con nombre que guarda un dato', 'Un error del programa', 'Una pieza del teclado'],
                        correcta: 0,
                        explicacion: 'Su valor puede cambiar.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuál variable guarda una palabra?',
                        opciones: ['color = "azul"', 'vidas = 3', 'puntos = 50'],
                        correcta: 0,
                        explicacion: 'Las palabras van entre comillas.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'monedas = 20. Compras una espada de 8. ¿Cómo se escribe?',
                        opciones: ['monedas = monedas − 8', 'monedas = 8', 'espada = monedas'],
                        correcta: 0,
                        explicacion: 'A lo que había se le restan 8.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué lenguaje se usa mucho para las páginas de internet?',
                        opciones: ['JavaScript', 'C++', 'Ninguno'],
                        correcta: 0,
                        explicacion: 'JavaScript hace que las páginas se muevan.',
                      ),
                    ], color: const Color(0xFF00897B), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Guardián de los Datos»!',
                )),
      ],
    ),
  ],
);
