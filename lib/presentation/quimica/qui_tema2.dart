import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../ciencia/fabrica_ciencia.dart';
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
    // El video de la Misión 1 va primero: cada misión usa el video de su posición.
    'gases_3': 'assets/videos/gases_vida_diaria.mp4',
    'gases_1': 'assets/videos/gases_que_son.mp4',
    'gases_2': 'assets/videos/gases_propiedades.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'El aire es un gas',
      emoji: '🌬️',
      color: _c1,
      intro: 'No lo vemos, pero nos rodea. ¿De qué color es el aire? ¿Se puede agarrar? ¡Usa tus sentidos!',
      mensajeFinal: '¡Comprobaste que el aire es un gas!',
      pasos: [
        PasoBio('¿Cómo es el aire?', TipoPasoBio.explicacion, 'q2_m1_exp', (a) => CaracteristicasAire(actividad: a, color: _c1)),
        PasoBio('El vaso que no se moja', TipoPasoBio.simulacion, 'q2_m1_sim', (a) => SimVasoAgua(actividad: a, color: _c1)),
        PasoBio(
            'Laboratorio de los sentidos',
            TipoPasoBio.laboratorio,
            'q2_m1_lab',
            (a) => lab(
                  a,
                  titulo: 'Investiga con tus sentidos',
                  color: _c1,
                  instruccion: 'Observa, huele y prueba comprimir cada sustancia en una jeringa tapada. Toca cada “?”.',
                  pruebas: const [
                    Prueba('Mirar su color', '👀', 'Tiene color', 'Incoloro'),
                    Prueba('Olerlo', '👃', 'Tiene olor', 'Inodoro'),
                    Prueba('Apretarlo en una jeringa tapada', '💉', 'Se comprime', 'No se comprime'),
                  ],
                  muestras: const [
                    Muestra('Aire', '🌬️', [false, false, true], datos: ['Es transparente.', 'No huele a nada.', '¡El émbolo baja!']),
                    Muestra('Agua', '💧', [false, false, false], datos: ['Es transparente.', 'No huele.', 'El émbolo no baja.']),
                    Muestra('Jugo de naranja', '🧃', [true, true, false], datos: ['Es anaranjado.', 'Huele a naranja.', 'El émbolo no baja.']),
                    Muestra('Humo de una vela', '🕯️', [true, true, true], datos: ['Es gris.', 'Huele a quemado.', 'Se comprime: es un gas con partículas.']),
                    Muestra('Arena', '🏖️', [true, false, false], datos: ['Es café claro.', 'No huele.', 'No se comprime.']),
                    Muestra('Vinagre', '🫙', [false, true, false], datos: ['Es transparente.', '¡Huele fuerte!', 'No se comprime.']),
                  ],
                  pregunta: const PreguntaQuiz(
                    pregunta: 'Según tus resultados, ¿cuál es incoloro, inodoro y se puede comprimir?',
                    opciones: ['El aire', 'El agua', 'El jugo'],
                    correcta: 0,
                    explicacion: 'El aire es un gas: no tiene color ni olor, y sus partículas separadas se pueden juntar.',
                  ),
                  mensajeFinal: 'El aire es un gas incoloro, inodoro y que se puede comprimir.',
                )),
        PasoBio('Video del tema', TipoPasoBio.video, 'q2_m1_video',
            (a) => video(a, clave: 'gases_3', titulo: 'Video: gases en casa', tema: 'los gases que nos rodean', siguiente: '¡A jugar!')),
        PasoBio(
            'Atrapa lo que tiene aire',
            TipoPasoBio.juego,
            'q2_m1_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa lo que guarda aire',
                  instrucciones: 'Mueve la canasta para atrapar los objetos que guardan aire dentro. ¡Evita los que no!',
                  color: _c1,
                  recolector: '🧺',
                  cosas: const [
                    CosaQueCae('🎈', true),
                    CosaQueCae('⚽', true),
                    CosaQueCae('🛞', true),
                    CosaQueCae('🫧', true),
                    CosaQueCae('🛟', true),
                    CosaQueCae('🪨', false, mensaje: 'La piedra es un sólido: no guarda aire.'),
                    CosaQueCae('🧱', false, mensaje: 'El ladrillo no guarda aire.'),
                    CosaQueCae('🍎', false, mensaje: 'La manzana no es un recipiente de aire.'),
                    CosaQueCae('🔨', false, mensaje: 'El martillo no guarda aire.'),
                  ],
                  mensajeFinal: '¡El aire se puede guardar en recipientes!',
                )),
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
      subtitulo: 'Sólidos, líquidos y gases',
      emoji: '💨',
      color: _c2,
      intro: 'Compara los gases con los sólidos y los líquidos: ¿cuál ocupa un volumen fijo, cuál se comprime y cuál fluye?',
      mensajeFinal: '¡Conoces el volumen, la compresibilidad y la fluidez!',
      pasos: [
        PasoBio(
            'Los estados de la materia',
            TipoPasoBio.explicacion,
            'q2_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Estados',
                  titulo: 'Volumen, compresibilidad y fluidez',
                  color: _c2,
                  il: ilEstados,
                  textos: const [
                    'La materia está formada por partículas. En los sólidos están muy juntas, en los líquidos un poco separadas y en los gases muy separadas y moviéndose rápido.',
                    'Volumen: es el espacio que ocupa algo. Los sólidos y los líquidos tienen un volumen fijo; un gas ocupa el volumen del recipiente que lo contiene.',
                    'Compresibilidad: es la propiedad de reducir su volumen al apretarlo. Los gases se comprimen porque sus partículas están separadas; los sólidos y líquidos casi no.',
                    'Fluidez: es la propiedad de ocupar todo el espacio del recipiente. El gas fluye y se reparte por todo; el líquido toma la forma del fondo y el sólido conserva su forma.',
                  ],
                  izquierda: const [
                    Parte('solido', 'Sólido', '(partículas juntas)', '🧊', Color(0xFF1E88E5), 'Forma y volumen propios. No se comprime.'),
                    Parte('liquido', 'Líquido', '(partículas que se deslizan)', '💧', Color(0xFF29B6F6), 'Volumen fijo; toma la forma del recipiente.'),
                  ],
                  derecha: const [
                    Parte('gas', 'Gas', '(partículas libres)', '💨', Color(0xFF90A4AE), 'Se comprime y fluye: ocupa todo el espacio.'),
                  ],
                  resaltar: const {
                    1: {'solido', 'liquido'},
                    2: {'gas'},
                    3: {'gas'},
                  },
                  mensajeFinal: '¡Ahora compara los tres estados!',
                )),
        PasoBio('Las partículas en 3D', TipoPasoBio.simulacion, 'q2_m2_3d', (a) => SimEstados3D(actividad: a, color: _c2)),
        PasoBio('Sólido, líquido y gas', TipoPasoBio.simulacion, 'q2_m2_sim', (a) => SimTresEstados(actividad: a, color: _c2)),
        PasoBio(
            'Laboratorio de los tres estados',
            TipoPasoBio.laboratorio,
            'q2_m2_lab',
            (a) => lab(
                  a,
                  titulo: 'Compara los estados',
                  color: _c2,
                  instruccion: 'Pasa cada sustancia a otro recipiente y apriétala en una jeringa tapada. Toca cada “?”.',
                  pruebas: const [
                    Prueba('¿Conserva su volumen?', '📏', 'Volumen fijo', 'Cambia'),
                    Prueba('Apretar en la jeringa', '💉', 'Se comprime', 'No se comprime'),
                    Prueba('¿Llena todo el recipiente?', '🫙', 'Sí, fluye a todo', 'No'),
                  ],
                  muestras: const [
                    Muestra('Piedra', '🪨', [true, false, false], datos: ['Ocupa el mismo espacio.', 'No baja el émbolo.', 'Conserva su forma.']),
                    Muestra('Agua', '💧', [true, false, false], datos: ['Su volumen no cambia.', 'No baja el émbolo.', 'Solo cubre el fondo.']),
                    Muestra('Aire', '🌬️', [false, true, true], datos: ['Ocupa el volumen del recipiente.', '¡El émbolo baja!', 'Llena todo el frasco.']),
                    Muestra('Leche', '🥛', [true, false, false], datos: ['Su volumen no cambia.', 'No se comprime.', 'Toma la forma del fondo.']),
                    Muestra('Vapor de agua', '♨️', [false, true, true], datos: ['Se reparte por todo.', 'Se comprime.', 'Llena todo el espacio.']),
                    Muestra('Madera', '🪵', [true, false, false], datos: ['Volumen fijo.', 'No se comprime.', 'Conserva su forma.']),
                  ],
                  pregunta: const PreguntaQuiz(
                    pregunta: 'Según tus resultados, ¿qué tienen los gases que no tienen sólidos ni líquidos?',
                    opciones: ['Se comprimen y ocupan todo el recipiente', 'Tienen forma propia', 'Tienen volumen fijo'],
                    correcta: 0,
                    explicacion: 'Compresibilidad y fluidez son propiedades típicas de los gases.',
                  ),
                  mensajeFinal: 'Los gases se comprimen y fluyen; sólidos y líquidos tienen volumen fijo.',
                )),
        PasoBio(
            '¿Sólido, líquido o gas?',
            TipoPasoBio.juego,
            'q2_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '5. Juego',
                  titulo: '¿Sólido, líquido o gas?',
                  color: _c2,
                  instruccion: 'Arrastra cada sustancia a su estado.',
                  grupos: const [
                    GrupoClasificar('Sólido', '🧊', Color(0xFF1E88E5)),
                    GrupoClasificar('Líquido', '💧', Color(0xFF29B6F6)),
                    GrupoClasificar('Gas', '💨', Color(0xFF90A4AE)),
                  ],
                  items: const [
                    ItemClasificar('🪨', 'Piedra', 0, 'Tiene forma y volumen propios.'),
                    ItemClasificar('🧊', 'Hielo', 0, 'Es agua en estado sólido.'),
                    ItemClasificar('🥛', 'Leche', 1, 'Toma la forma del vaso.'),
                    ItemClasificar('🍯', 'Miel', 1, 'Es un líquido espeso.'),
                    ItemClasificar('🌬️', 'Aire', 2, 'Ocupa todo el espacio y se comprime.'),
                    ItemClasificar('♨️', 'Vapor de agua', 2, 'Es agua en estado gaseoso.'),
                  ],
                  mensajeFinal: 'Cada estado se comporta distinto.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q2_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilEstados, const {'solido': 'Sólido', 'liquido': 'Líquido', 'gas': 'Gas'}, color: _c2),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es la compresibilidad?',
                        opciones: ['La propiedad de reducir su volumen al apretarlo', 'La propiedad de tener color', 'La propiedad de pesar'],
                        correcta: 0,
                        explicacion: 'Los gases son compresibles: se aprietan en menos espacio.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Si abres un perfume, su aroma llega a todo el cuarto. ¿Qué propiedad del gas es?',
                        opciones: ['La fluidez', 'La dureza', 'La flexibilidad'],
                        correcta: 0,
                        explicacion: 'Los gases fluyen y ocupan todo el espacio disponible.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Comparas gases, líquidos y sólidos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Los gases tienen masa',
      emoji: '⚖️',
      color: _c3,
      intro: 'Los sólidos y los líquidos tienen masa. ¿Y el aire? ¡Usa la balanza para descubrirlo!',
      mensajeFinal: '¡Mediste la masa de los gases!',
      pasos: [
        PasoBio(
            'La masa',
            TipoPasoBio.explicacion,
            'q2_m3_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Masa',
                  titulo: '¿El aire tiene masa?',
                  color: _c3,
                  il: ilGases,
                  textos: const [
                    'La masa es la cantidad de materia que tiene un objeto. Se mide con una balanza o una báscula, en gramos (g) o kilogramos (kg).',
                    'Los sólidos y los líquidos tienen masa: un vaso con agua pesa más que vacío. Los gases también son materia, así que también tienen masa.',
                    'Como los gases son muy ligeros, para notarlo hay que meter mucho aire: un balón inflado pesa unos gramos más que desinflado.',
                    'El aire de tu salón de clases puede tener una masa de ¡más de 200 kilogramos! Tanto como varios niños juntos.',
                  ],
                  izquierda: const [
                    Parte('masa', 'Masa', '(cantidad de materia)', '⚖️', Color(0xFF00897B), 'Se mide con una balanza.'),
                    Parte('volumen', 'El aire en un frasco', '(es materia)', '🫙', Color(0xFF78909C), 'Ocupa espacio y tiene masa.'),
                  ],
                  derecha: const [
                    Parte('compresible', 'Balón inflado', '(pesa más)', '🛞', Color(0xFF455A64), 'El aire que entra le agrega masa.'),
                  ],
                  resaltar: const {
                    0: {'masa'},
                    2: {'compresible'},
                  },
                  mensajeFinal: '¡A la balanza!',
                )),
        PasoBio('La balanza', TipoPasoBio.simulacion, 'q2_m3_sim', (a) => SimBalanza(actividad: a, color: _c3)),
        PasoBio('¿El aire tiene masa?', TipoPasoBio.laboratorio, 'q2_m3_lab', (a) => LabBalon(actividad: a, color: _c3)),
        PasoBio(
            'Memorama de la masa',
            TipoPasoBio.juego,
            'q2_m3_mem',
            (a) => memorama(
                  a,
                  titulo: 'Memorama de la masa',
                  color: _c3,
                  instruccion: 'Encuentra cada concepto con su ejemplo.',
                  pares: const [
                    ('⚖️', 'Balanza', 'Mide la masa'),
                    ('🎈', 'Globo inflado', 'Pesa más que desinflado'),
                    ('🌬️', 'Aire', 'Es materia y tiene masa'),
                    ('🥛', 'Vaso con agua', 'El líquido tiene masa'),
                    ('🪨', 'Piedra', 'El sólido tiene masa'),
                    ('⚽', 'Balón', 'Al inflarlo aumenta su masa'),
                  ],
                  mensajeFinal: '¡Sólidos, líquidos y gases tienen masa!',
                )),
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
      titulo: 'Misión 4',
      subtitulo: 'Los gases se expanden con el calor',
      emoji: '🌡️',
      color: _c4,
      intro: '¿Qué le pasa a un gas cuando lo calientas o lo enfrías? ¿Aparece más aire? ¡Experimenta!',
      mensajeFinal: '¡Eres Explorador de los Gases!',
      pasos: [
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
                    'Por eso un globo al sol se ve más grande, y los globos aerostáticos suben al calentar su aire.',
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
        PasoBio('Frío, tibio y caliente', TipoPasoBio.laboratorio, 'q2_m4_lab', (a) => LabExpansion(actividad: a, color: _c4)),
        PasoBio(
            '¿Se expande o se contrae?',
            TipoPasoBio.juego,
            'q2_m4_clas',
            (a) => clasificar(
                  a,
                  seccion: '4. Juego',
                  titulo: '¿Se expande o se contrae?',
                  color: _c4,
                  instruccion: 'Arrastra cada situación a lo que le pasa al gas.',
                  grupos: const [GrupoClasificar('Se expande', '🔥', Color(0xFFE64A19)), GrupoClasificar('Se contrae', '🧊', Color(0xFF0288D1))],
                  items: const [
                    ItemClasificar('☀️', 'Globo al sol', 0, 'El calor separa las partículas del aire.'),
                    ItemClasificar('🏓', 'Pelota abollada en agua caliente', 0, 'El aire de adentro se expande y la empuja.'),
                    ItemClasificar('🎈', 'Globo aerostático con fuego', 0, 'El aire caliente se expande y sube.'),
                    ItemClasificar('🍿', 'Palomitas en el sartén', 0, 'El vapor se expande y las revienta.'),
                    ItemClasificar('❄️', 'Globo en el congelador', 1, 'El frío junta las partículas.'),
                    ItemClasificar('🌙', 'Llanta en una noche fría', 1, 'El aire se contrae y se ve más baja.'),
                    ItemClasificar('🧊', 'Botella con globo en agua con hielo', 1, 'El globo se desinfla.'),
                    ItemClasificar('🥶', 'Pelota en el frío', 1, 'Rebota menos: su aire se contrajo.'),
                  ],
                  mensajeFinal: 'Con calor el gas se expande; con frío se contrae. ¡La cantidad de gas es la misma!',
                )),
        PasoBio('Reto final: el globo de la feria', TipoPasoBio.reto, 'q2_m4_reto', (a) => RetoGloboFeria(actividad: a, color: _ci)),
      ],
    ),
  ],
);
