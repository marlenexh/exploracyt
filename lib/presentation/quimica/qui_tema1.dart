import '../../data/fuentes_libros.dart';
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
  fuente: fuentesQui[1],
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
      subtitulo: 'Materiales y su dureza',
      emoji: '🪵',
      color: _c1,
      intro:
          'Mira a tu alrededor: cada objeto está hecho de materiales. Lo que puedes observar y medir de ellos, como su color, su brillo o su dureza, se llama propiedades físicas. ¿De dónde vienen? ¿Cuáles son más duros?',
      mensajeFinal: '¡Reconoces el origen de los materiales y su dureza!',
      pasos: [
        PasoBio('Materiales naturales', TipoPasoBio.explicacion, 'q1_m1_nat', (a) => OrigenMateriales(actividad: a, naturales: true, color: _c1)),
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
      subtitulo: 'Flexibilidad y permeabilidad',
      emoji: '🪢',
      color: _c2,
      intro: '¿Se dobla o se rompe? ¿Deja pasar el agua? ¡Pon a prueba los materiales!',
      mensajeFinal: '¡Conoces la flexibilidad y la permeabilidad!',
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
                    'La elasticidad es otra propiedad: un material elástico se estira y después regresa a su forma, como una liga.',
                    'Algunos materiales rígidos además son frágiles: si los doblas o golpeas, se rompen, como una galleta o el vidrio.',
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
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q1_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilFlexibilidad, const {'flexible': 'Flexible', 'rigido': 'Rígido', 'elastico': 'Elástico', 'fragil': 'Frágil'},
                        color: _c2, instruccion: 'Nombra la propiedad de cada objeto.'),
                    faseEtiquetar(ilPermeabilidad, const {'esponja': 'Esponja', 'filtro': 'Filtro', 'paraguas': 'Paraguas', 'botas': 'Botas'},
                        color: _c3, instruccion: 'Nombra cada objeto.'),
                  ],
                  mensajeFinal: 'Conoces la flexibilidad de los materiales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'Los materiales y el ambiente',
      emoji: '🏆',
      color: _c4,
      intro: 'La ciencia y la tecnología crean materiales que nos ayudan. Pero ¿qué pasa cuando los usamos mal?',
      mensajeFinal: '¡Eres Detective de Materiales y cuidas el planeta!',
      pasos: [
        PasoBio('¿Cuánto tarda en degradarse?', TipoPasoBio.laboratorio, 'q1_m4_lab', (a) => LabDegradacion(actividad: a, color: _c4)),
        PasoBio('Video del tema', TipoPasoBio.video, 'q1_m4_video',
            (a) => video(a, clave: 'materiales_3', titulo: 'Video: usos de los materiales', tema: 'para qué usamos los materiales', siguiente: '¡A jugar!')),
        PasoBio('Reto final: tu casa 3D', TipoPasoBio.reto, 'q1_m4_reto', (a) => CasaBloques3D(actividad: a, color: _ci)),
      ],
    ),
  ],
);
