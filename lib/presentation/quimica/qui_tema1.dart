import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../ciencia/fabrica_ciencia.dart';
import 'fondos_qui.dart';
import 'ilustraciones_qui.dart';
import 'q1_casa.dart';
import 'q1_materiales.dart';
import 'q1_relevancia.dart';

/// Química · Tema 1: El mundo de los materiales.

const _c1 = Color(0xFF8D6E63);
const _c2 = Color(0xFF5E35B1);
const _c3 = Color(0xFF00897B);
const _c4 = Color(0xFF2E7D32);
const _ci = Color(0xFF6D4C41);

final quiTema1 = TemaBio(
  numero: 1,
  mundo: 'qui',
  estilo: estiloQui(FondoQui.materiales),
  titulo: 'El mundo de los materiales',
  saludo:
      'Todo lo que te rodea está hecho de materiales: tu mesa, tu ropa, tu lápiz. Cada material tiene propiedades, como ser duro, flexible o dejar pasar el agua. ¡Vamos a investigarlas!',
  misionDelTema:
      'En el laboratorio de los materiales misteriosos hay que elegir los mejores materiales para construir objetos útiles. Descubre sus propiedades con experimentos.',
  color: _ci,
  insignia: 'Detective de Materiales',
  emojiInsignia: '🧱',
  emojisPanel: const ['🪵', '🪨', '🧽', '☂️', '🔩'],
  videos: const {
    'materiales_1': 'assets/videos/materiales_que_son.mp4',
    'materiales_2': 'assets/videos/materiales_propiedades.mp4',
    'materiales_3': 'assets/videos/materiales_usos.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Materiales naturales, artificiales y su dureza',
      emoji: '🪵',
      color: _c1,
      intro: 'Mira a tu alrededor: cada objeto está hecho de materiales. ¿De dónde vienen? ¿Cuáles son más duros?',
      mensajeFinal: '¡Reconoces el origen de los materiales y su dureza!',
      pasos: [
        PasoBio('Materiales naturales', TipoPasoBio.explicacion, 'q1_m1_nat', (a) => OrigenMateriales(actividad: a, naturales: true, color: _c1)),
        PasoBio('Materiales artificiales', TipoPasoBio.explicacion, 'q1_m1_art', (a) => OrigenMateriales(actividad: a, naturales: false, color: _c1)),
        PasoBio(
            '¿Natural o artificial?',
            TipoPasoBio.juego,
            'q1_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Juego',
                  titulo: '¿Natural o artificial?',
                  color: _c1,
                  instruccion: 'Arrastra cada material al grupo correcto.',
                  grupos: const [GrupoClasificar('Natural', '🌳', Color(0xFF43A047)), GrupoClasificar('Artificial', '🏭', Color(0xFF1E88E5))],
                  items: const [
                    ItemClasificar('🪵', 'Madera', 0, 'Viene directo de los árboles.'),
                    ItemClasificar('🐑', 'Lana', 0, 'Se obtiene del pelo de las ovejas.'),
                    ItemClasificar('🪨', 'Piedra', 0, 'Se saca de la naturaleza.'),
                    ItemClasificar('🏺', 'Barro', 0, 'Es tierra arcillosa del suelo.'),
                    ItemClasificar('🧴', 'Plástico', 1, 'Se fabrica con petróleo.'),
                    ItemClasificar('🫙', 'Vidrio', 1, 'Se hace fundiendo arena.'),
                    ItemClasificar('🧦', 'Nailon', 1, 'Es una fibra fabricada por las personas.'),
                    ItemClasificar('🔩', 'Acero', 1, 'Se fabrica fundiendo hierro con carbón.'),
                  ],
                  mensajeFinal: 'Los materiales artificiales vienen de transformar los naturales.',
                )),
        PasoBio(
            'La dureza',
            TipoPasoBio.explicacion,
            'q1_m1_dur',
            (a) => explicacion(
                  a,
                  seccion: '4. Dureza',
                  titulo: '¿Qué es la dureza?',
                  color: _c1,
                  il: ilDureza,
                  textos: const [
                    'La dureza es la resistencia de un material a ser rayado. Un material duro no se raya fácilmente.',
                    'Para comparar, se rayan unos materiales con otros: el material más duro raya al más blando. El gis lo raya hasta tu uña.',
                    'Los científicos ordenan los minerales en una escala de dureza: el más blando es el talco y el más duro es el diamante.',
                    'Duro no es lo mismo que irrompible: el vidrio es duro (no se raya fácil), pero si lo golpeas, se rompe.',
                  ],
                  izquierda: const [
                    Parte('gis', 'Gis', '(muy blando)', '🖍️', Color(0xFFBDBDBD), 'Hasta la uña lo raya.'),
                    Parte('una', 'Uña', '(blanda)', '💅', Color(0xFFF48FB1), 'Raya el gis, pero no una moneda.'),
                    Parte('moneda', 'Moneda', '(media)', '🪙', Color(0xFFFFB300), 'Raya la uña, pero no al clavo.'),
                  ],
                  derecha: const [
                    Parte('clavo', 'Clavo de acero', '(duro)', '🔩', Color(0xFF607D8B), 'Raya la madera y el cobre.'),
                    Parte('cuarzo', 'Cuarzo', '(muy duro)', '💎', Color(0xFF7E57C2), 'Raya el vidrio y el acero.'),
                    Parte('diamante', 'Diamante', '(el más duro)', '💠', Color(0xFF26C6DA), 'Solo otro diamante lo raya.'),
                  ],
                  resaltar: const {
                    1: {'gis', 'una'},
                    2: {'diamante'},
                    3: {'cuarzo'},
                  },
                  mensajeFinal: '¡Ahora raya materiales en la simulación!',
                )),
        PasoBio('¿Quién raya a quién?', TipoPasoBio.simulacion, 'q1_m1_sim', (a) => SimDureza(actividad: a, color: _c1)),
        PasoBio(
            'Laboratorio de dureza',
            TipoPasoBio.laboratorio,
            'q1_m1_lab',
            (a) => lab(
                  a,
                  titulo: 'Prueba de rayado',
                  color: _c1,
                  instruccion: 'Raya cada material con tu uña, con una moneda y con un clavo. Toca cada “?” para ver si se raya.',
                  pruebas: const [
                    Prueba('Rayar con la uña', '💅', 'No se raya', 'Se raya'),
                    Prueba('Rayar con una moneda', '🪙', 'No se raya', 'Se raya'),
                    Prueba('Rayar con un clavo', '🔩', 'No se raya', 'Se raya'),
                  ],
                  muestras: const [
                    Muestra('Gis', '🖍️', [false, false, false], datos: ['La uña deja una marca.', 'Se raya y suelta polvo.', 'Se raya muchísimo.']),
                    Muestra('Jabón', '🧼', [false, false, false], datos: ['La uña lo marca.', 'Se raya.', 'Se raya.']),
                    Muestra('Madera', '🪵', [true, false, false], datos: ['La uña casi no la marca.', 'Queda una raya.', 'Queda una raya profunda.']),
                    Muestra('Plástico duro', '🧴', [true, true, false], datos: ['No se raya.', 'Casi no se marca.', 'El clavo lo raya.']),
                    Muestra('Vidrio', '🫙', [true, true, true], datos: ['No se raya.', 'No se raya.', '¡El clavo no lo raya!']),
                    Muestra('Piedra de cuarzo', '🪨', [true, true, true], datos: ['No se raya.', 'No se raya.', 'No se raya: es muy dura.']),
                  ],
                  pregunta: const PreguntaQuiz(
                    pregunta: 'Según tus resultados, ¿qué material usarías para el piso de una cocina que no se raye?',
                    opciones: ['Piedra', 'Gis', 'Jabón'],
                    correcta: 0,
                    explicacion: 'La piedra es muy dura: resiste el rayado de los objetos del día a día.',
                  ),
                  mensajeFinal: 'El material más duro raya al más blando.',
                )),
        PasoBio(
            'De blando a duro',
            TipoPasoBio.juego,
            'q1_m1_ord',
            (a) => ordenar(
                  a,
                  seccion: '7. Juego',
                  titulo: 'Ordena de blando a duro',
                  color: _c1,
                  instruccion: 'Ordena los materiales del más blando al más duro.',
                  pasos: const [
                    ('🖍️', 'Gis'),
                    ('💅', 'Uña'),
                    ('🪙', 'Moneda de cobre'),
                    ('🔩', 'Clavo de acero'),
                    ('💎', 'Cuarzo'),
                    ('💠', 'Diamante'),
                  ],
                  explicacion: 'Cada material raya a los que están antes que él en la lista.',
                  mensajeFinal: '¡Conoces la escala de dureza!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q1_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilNaturalArtificial, const {'madera': 'Madera', 'piedra': 'Piedra', 'plastico': 'Plástico', 'vidrio': 'Vidrio'},
                        color: _c1, instruccion: 'Nombra cada material.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿De qué material natural se obtiene el papel?',
                        opciones: ['De la madera', 'Del vidrio', 'Del plástico'],
                        correcta: 0,
                        explicacion: 'El papel se fabrica con fibras de madera.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Si un clavo raya un plástico, ¿qué material es más duro?',
                        opciones: ['El clavo', 'El plástico', 'Son igual de duros'],
                        correcta: 0,
                        explicacion: 'El material más duro raya al más blando.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Distingues materiales naturales y artificiales y comparas su dureza.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'La flexibilidad',
      emoji: '🪢',
      color: _c2,
      intro: 'Algunos materiales se doblan, otros se estiran y otros se rompen. ¡Vamos a doblarlos!',
      mensajeFinal: '¡Investigaste la flexibilidad de los materiales!',
      pasos: [
        PasoBio(
            'La flexibilidad',
            TipoPasoBio.explicacion,
            'q1_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Flexibilidad',
                  titulo: '¿Se dobla o se rompe?',
                  color: _c2,
                  il: ilFlexibilidad,
                  textos: const [
                    'La flexibilidad es la capacidad de un material para doblarse sin romperse, como una cuerda o una manguera.',
                    'Lo contrario es la rigidez: un material rígido no se dobla, como una regla de madera o una piedra.',
                    'Algunos materiales rígidos además son frágiles: si los doblas o golpeas, se rompen, como una galleta o el vidrio.',
                    'Los materiales elásticos se estiran y regresan a su forma al soltarlos, como una liga o un globo.',
                  ],
                  izquierda: const [
                    Parte('flexible', 'Flexible', '(se dobla)', '🪢', Color(0xFF66BB6A), 'Se dobla sin romperse: cuerdas, mangueras y cables.'),
                    Parte('rigido', 'Rígido', '(no se dobla)', '📏', Color(0xFF8D6E63), 'Mantiene su forma: reglas, tablas y piedras.'),
                  ],
                  derecha: const [
                    Parte('elastico', 'Elástico', '(regresa a su forma)', '🎗️', Color(0xFFFF7043), 'Se estira y vuelve, como una liga.'),
                    Parte('fragil', 'Frágil', '(se rompe)', '🍪', Color(0xFFEC407A), 'Se rompe al doblarlo o golpearlo.'),
                  ],
                  resaltar: const {
                    0: {'flexible'},
                    1: {'rigido'},
                    2: {'fragil'},
                    3: {'elastico'},
                  },
                  mensajeFinal: '¡Ahora dobla materiales en la simulación!',
                )),
        PasoBio('Dobla los materiales', TipoPasoBio.simulacion, 'q1_m2_sim', (a) => SimFlexibilidad(actividad: a, color: _c2)),
        PasoBio(
            'Laboratorio de flexibilidad',
            TipoPasoBio.laboratorio,
            'q1_m2_lab',
            (a) => lab(
                  a,
                  titulo: 'Doblar, estirar y golpear',
                  color: _c2,
                  instruccion: 'Haz tres pruebas a cada material: doblarlo, estirarlo y soltarlo, y darle un golpe suave. Toca cada “?”.',
                  pruebas: const [
                    Prueba('Doblar', '🤲', 'Flexible', 'Rígido'),
                    Prueba('Estirar y soltar', '↔️', 'Elástico', 'No regresa'),
                    Prueba('Golpe suave', '🔨', 'Resiste', 'Se rompe'),
                  ],
                  muestras: const [
                    Muestra('Liga', '🎗️', [true, true, true], datos: ['Se dobla fácil.', 'Regresa a su forma.', 'No le pasa nada.']),
                    Muestra('Alambre', '〰️', [true, false, true], datos: ['Se dobla.', 'Se queda doblado.', 'Resiste.']),
                    Muestra('Plastilina', '🟢', [true, false, true], datos: ['Se dobla.', 'Se queda estirada.', 'Se aplasta, pero no se rompe.']),
                    Muestra('Regla de madera', '📏', [false, false, true], datos: ['Casi no se dobla.', 'No se estira.', 'Resiste.']),
                    Muestra('Galleta', '🍪', [false, false, false], datos: ['¡Crac! Se rompe.', 'No se estira.', 'Se rompe en pedazos.']),
                    Muestra('Vaso de vidrio', '🥛', [false, false, false], datos: ['No se dobla.', 'No se estira.', 'Se puede romper.']),
                  ],
                  pregunta: const PreguntaQuiz(
                    pregunta: 'Según tus resultados, ¿qué material usarías para una resortera?',
                    opciones: ['Liga', 'Galleta', 'Regla de madera'],
                    correcta: 0,
                    explicacion: 'La liga es flexible y elástica: se estira y regresa a su forma.',
                  ),
                  mensajeFinal: 'Hay materiales flexibles, rígidos, elásticos y frágiles.',
                )),
        PasoBio(
            'Atrapa lo flexible',
            TipoPasoBio.juego,
            'q1_m2_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa lo flexible',
                  instrucciones: 'Mueve la canasta para atrapar solo los objetos flexibles. ¡Evita los rígidos y frágiles!',
                  color: _c2,
                  recolector: '🧺',
                  cosas: const [
                    CosaQueCae('🪢', true),
                    CosaQueCae('🧣', true),
                    CosaQueCae('🧦', true),
                    CosaQueCae('🎗️', true),
                    CosaQueCae('👕', true),
                    CosaQueCae('🧱', false, mensaje: 'El ladrillo es rígido: no se dobla.'),
                    CosaQueCae('🪨', false, mensaje: 'La piedra es rígida.'),
                    CosaQueCae('🍷', false, mensaje: 'La copa de vidrio es frágil: se rompe.'),
                    CosaQueCae('🍪', false, mensaje: 'La galleta es frágil.'),
                  ],
                  mensajeFinal: '¡Reconoces los materiales flexibles!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q1_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilFlexibilidad, const {'flexible': 'Flexible', 'rigido': 'Rígido', 'elastico': 'Elástico', 'fragil': 'Frágil'},
                        color: _c2, instruccion: 'Nombra la propiedad de cada objeto.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué significa que un material sea flexible?',
                        opciones: ['Que se dobla sin romperse', 'Que no se raya', 'Que deja pasar el agua'],
                        correcta: 0,
                        explicacion: 'La flexibilidad es la capacidad de doblarse sin romperse.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué los cables de la luz son flexibles?',
                        opciones: ['Para doblarlos sin que se rompan', 'Para que brillen', 'Para que pesen más'],
                        correcta: 0,
                        explicacion: 'Así se acomodan en las paredes y no se rompen al moverlos.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Conoces la flexibilidad de los materiales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'La permeabilidad',
      emoji: '💧',
      color: _c3,
      intro: '¿Por qué un paraguas te protege de la lluvia y una esponja se empapa? ¡Investiga la permeabilidad!',
      mensajeFinal: '¡Investigaste la permeabilidad de los materiales!',
      pasos: [
        PasoBio(
            'La permeabilidad',
            TipoPasoBio.explicacion,
            'q1_m3_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Permeabilidad',
                  titulo: '¿Deja pasar el agua?',
                  color: _c3,
                  il: ilPermeabilidad,
                  textos: const [
                    'La permeabilidad es la propiedad de un material de dejar pasar el agua u otros líquidos a través de él.',
                    'Los materiales permeables dejan pasar el agua, como la tela o el papel filtro. Algunos además la absorben, como la esponja.',
                    'Los materiales impermeables no dejan pasar el agua, como el plástico de un paraguas, el hule de las botas o una botella.',
                    'Usamos materiales permeables para filtrar y secar, e impermeables para protegernos de la lluvia y guardar líquidos.',
                  ],
                  izquierda: const [
                    Parte('esponja', 'Esponja', '(permeable)', '🧽', Color(0xFFFFCA28), 'Deja pasar el agua y la absorbe.'),
                    Parte('tela', 'Tela', '(permeable)', '👕', Color(0xFFFF8A65), 'El agua la atraviesa.'),
                    Parte('filtro', 'Filtro de café', '(permeable)', '☕', Color(0xFF8D6E63), 'Pasa el agua, el café molido se queda.'),
                  ],
                  derecha: const [
                    Parte('paraguas', 'Paraguas', '(impermeable)', '☂️', Color(0xFF1565C0), 'No deja pasar la lluvia.'),
                    Parte('botas', 'Botas de hule', '(impermeable)', '🥾', Color(0xFF6D4C41), 'Mantienen tus pies secos.'),
                    Parte('botella', 'Botella', '(impermeable)', '🧴', Color(0xFF29B6F6), 'Guarda los líquidos sin que se salgan.'),
                  ],
                  resaltar: const {
                    1: {'esponja', 'tela', 'filtro'},
                    2: {'paraguas', 'botas', 'botella'},
                  },
                  mensajeFinal: '¡Ahora échale agua a los materiales!',
                )),
        PasoBio('¿Deja pasar el agua?', TipoPasoBio.simulacion, 'q1_m3_sim', (a) => SimPermeabilidad(actividad: a, color: _c3)),
        PasoBio(
            'Laboratorio de filtros',
            TipoPasoBio.laboratorio,
            'q1_m3_lab',
            (a) => lab(
                  a,
                  titulo: 'Prueba de agua y filtros',
                  color: _c3,
                  instruccion: 'Echa agua limpia, agua con tierra y observa si el material absorbe. Toca cada “?”.',
                  pruebas: const [
                    Prueba('Echar agua', '💧', 'Deja pasar', 'No deja pasar'),
                    Prueba('Agua con tierra', '🟤', 'La filtra', 'No filtra'),
                    Prueba('¿Se moja por dentro?', '🔍', 'Absorbe', 'No absorbe'),
                  ],
                  muestras: const [
                    Muestra('Papel filtro', '☕', [true, true, true], datos: ['El agua pasa.', 'La tierra se queda arriba.', 'Se moja.']),
                    Muestra('Tela de algodón', '👕', [true, true, true], datos: ['El agua pasa.', 'Detiene la tierra gruesa.', 'Se moja.']),
                    Muestra('Esponja', '🧽', [true, false, true], datos: ['Deja pasar el agua.', 'La tierra se mete en ella.', '¡Absorbe mucha agua!']),
                    Muestra('Plástico', '🧴', [false, false, false], datos: ['El agua resbala.', 'Nada pasa.', 'Sigue seco.']),
                    Muestra('Papel aluminio', '🥈', [false, false, false], datos: ['El agua no pasa.', 'Nada pasa.', 'Sigue seco.']),
                    Muestra('Hule', '🧤', [false, false, false], datos: ['El agua no pasa.', 'Nada pasa.', 'Sigue seco.']),
                  ],
                  pregunta: const PreguntaQuiz(
                    pregunta: 'Según tus resultados, ¿qué material usarías para limpiar agua con tierra?',
                    opciones: ['Papel filtro', 'Plástico', 'Papel aluminio'],
                    correcta: 0,
                    explicacion: 'El papel filtro es permeable: deja pasar el agua y detiene la tierra.',
                  ),
                  mensajeFinal: 'Los permeables dejan pasar el agua; los impermeables no.',
                )),
        PasoBio(
            'Permeable o impermeable',
            TipoPasoBio.juego,
            'q1_m3_clas',
            (a) => clasificar(
                  a,
                  seccion: '4. Juego',
                  titulo: '¿Permeable o impermeable?',
                  color: _c3,
                  instruccion: 'Arrastra cada objeto al grupo correcto.',
                  grupos: const [GrupoClasificar('Permeable', '🧽', Color(0xFF29B6F6)), GrupoClasificar('Impermeable', '☂️', Color(0xFF1565C0))],
                  items: const [
                    ItemClasificar('🧻', 'Toalla de papel', 0, 'Absorbe el agua.'),
                    ItemClasificar('🧦', 'Calcetín', 0, 'El agua lo atraviesa.'),
                    ItemClasificar('☕', 'Filtro de café', 0, 'Deja pasar el agua.'),
                    ItemClasificar('🏖️', 'Arena', 0, 'El agua se filtra entre sus granos.'),
                    ItemClasificar('☂️', 'Paraguas', 1, 'No deja pasar la lluvia.'),
                    ItemClasificar('🥾', 'Botas de hule', 1, 'Mantienen los pies secos.'),
                    ItemClasificar('🫙', 'Frasco de vidrio', 1, 'Guarda líquidos.'),
                    ItemClasificar('🧥', 'Impermeable', 1, 'Te protege de la lluvia.'),
                  ],
                  mensajeFinal: '¡Distingues lo permeable de lo impermeable!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q1_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseEtiquetar(ilPermeabilidad, const {'esponja': 'Esponja', 'filtro': 'Filtro', 'paraguas': 'Paraguas', 'botas': 'Botas'},
                        color: _c3, instruccion: 'Nombra cada objeto.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Por qué los filtros de café son de papel?',
                        opciones: ['Porque el papel es permeable y deja pasar el agua', 'Porque es muy duro', 'Porque es impermeable'],
                        correcta: 0,
                        explicacion: 'El agua pasa y los granos de café se quedan.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué propiedad debe tener la tela de una mochila para la lluvia?',
                        opciones: ['Ser impermeable', 'Ser permeable', 'Ser frágil'],
                        correcta: 0,
                        explicacion: 'Así el agua no entra y tus cuadernos no se mojan.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Conoces la permeabilidad de los materiales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 4',
      subtitulo: 'Los materiales, la ciencia y el ambiente',
      emoji: '🌎',
      color: _c4,
      intro: 'La ciencia y la tecnología crean materiales que nos ayudan. Pero ¿qué pasa cuando los usamos mal?',
      mensajeFinal: '¡Eres Detective de Materiales y cuidas el planeta!',
      pasos: [
        PasoBio(
            'Materiales que nos ayudan',
            TipoPasoBio.explicacion,
            'q1_m4_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '1. Ciencia y tecnología',
                  titulo: 'Materiales para nuestras necesidades',
                  color: _c4,
                  textoZati:
                      'La ciencia y la tecnología inventan y mejoran materiales para cubrir nuestras necesidades. Pero su mal uso daña el ambiente. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Aportes de la ciencia', _c4, Icons.science_rounded, [
                      TarjetaInfo(Icons.home_work_rounded, 'Concreto y acero', 'Permiten construir casas, escuelas y puentes resistentes a sismos.'),
                      TarjetaInfo(Icons.medical_services_rounded, 'Plásticos médicos', 'Jeringas, guantes y bolsas de suero estériles que salvan vidas.'),
                      TarjetaInfo(Icons.router_rounded, 'Fibra óptica', 'Hilos de vidrio muy delgados que llevan internet a gran velocidad.'),
                      TarjetaInfo(Icons.solar_power_rounded, 'Paneles solares', 'Hechos de silicio, convierten la luz del Sol en electricidad.'),
                    ]),
                    GrupoTarjetas('Uso inadecuado', Color(0xFFC62828), Icons.warning_rounded, [
                      TarjetaInfo(Icons.delete_forever_rounded, 'Usar y tirar', 'Los plásticos de un solo uso terminan en ríos y mares por cientos de años.'),
                      TarjetaInfo(Icons.forest_rounded, 'Tala ilegal', 'Cortar árboles sin control para sacar madera destruye bosques y hábitats.'),
                      TarjetaInfo(Icons.phonelink_erase_rounded, 'Basura electrónica', 'Tirar celulares y pilas libera metales tóxicos al suelo y al agua.'),
                    ]),
                  ],
                  mensajeFinal: '¡Los materiales nos ayudan si los usamos con responsabilidad!',
                )),
        PasoBio('Necesidades y materiales', TipoPasoBio.simulacion, 'q1_m4_sim', (a) => SimNecesidades(actividad: a, color: _c4)),
        PasoBio('¿Cuánto tarda en degradarse?', TipoPasoBio.laboratorio, 'q1_m4_lab', (a) => LabDegradacion(actividad: a, color: _c4)),
        PasoBio('Video del tema', TipoPasoBio.video, 'q1_m4_video',
            (a) => video(a, clave: 'materiales_3', titulo: 'Video: usos de los materiales', tema: 'para qué usamos los materiales', siguiente: '¡A jugar!')),
        PasoBio(
            '¿Cuida o daña?',
            TipoPasoBio.juego,
            'q1_m4_clas',
            (a) => clasificar(
                  a,
                  seccion: '5. Juego',
                  titulo: '¿Cuida o daña el ambiente?',
                  color: _c4,
                  instruccion: 'Arrastra cada acción al grupo correcto.',
                  grupos: const [GrupoClasificar('Cuida', '🌱', Color(0xFF43A047)), GrupoClasificar('Daña', '⚠️', Color(0xFFE53935))],
                  items: const [
                    ItemClasificar('♻️', 'Reciclar latas y vidrio', 0, 'Se ahorran materiales y energía.'),
                    ItemClasificar('👜', 'Usar bolsa de tela', 0, 'Se reutiliza muchas veces.'),
                    ItemClasificar('🔧', 'Reparar en vez de tirar', 0, 'Los objetos duran más.'),
                    ItemClasificar('🌳', 'Madera de bosques que se reforestan', 0, 'Es un uso responsable.'),
                    ItemClasificar('🛍️', 'Bolsas de un solo uso', 1, 'Duran siglos como basura.'),
                    ItemClasificar('🔥', 'Quemar llantas y plástico', 1, 'Contamina el aire.'),
                    ItemClasificar('🪓', 'Tala ilegal de árboles', 1, 'Es poco ético y destruye bosques.'),
                    ItemClasificar('🔋', 'Tirar pilas a la basura', 1, 'Liberan metales tóxicos.'),
                  ],
                  mensajeFinal: '¡Sabes usar los materiales con responsabilidad!',
                )),
        PasoBio('Reto final: tu casa 3D', TipoPasoBio.reto, 'q1_m4_reto', (a) => CasaBloques3D(actividad: a, color: _ci)),
      ],
    ),
  ],
);
