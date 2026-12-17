import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/juego_celula_viva.dart' show JuegoCelulaViva;
import '../../minijuegos/minijuegos.dart' show juegoPlataformaCelulas;
import 'fabrica.dart';
import 'celulas_3d.dart';
import 'ejemplos_unipluri.dart';
import 'ilustraciones.dart';
import 'intro_celula_tejido.dart';
import 'juegos_celulas.dart';
import 'lab_unipluri.dart';
import 'motor.dart';
import 'paneles_celula.dart';
import 'paneles_unipluri.dart';
import 'simulaciones.dart';

/// Tema 2 · El mundo de las células.

const _c1 = Color(0xFFE0608B);
const _c2 = Color(0xFF43A047);
const _c3 = Color(0xFF7E57C2);
const _ci = Color(0xFF00897B);

final tema2 = TemaBio(
  numero: 2,
  titulo: 'El mundo de las células',
  saludo:
      'Todos los seres vivos están hechos de pedacitos tan pequeños que no los vemos a simple vista: las células. ¡Vamos a descubrir qué son, cómo son y por qué son tan importantes!',
  misionDelTema:
      'El Laboratorio de la Vida recibió muestras misteriosas. Usa el microscopio y descubre de qué están hechos los seres vivos para resolver el misterio.',
  color: _ci,
  estilo: estiloBio(FondoBio.celulas),
  insignia: 'Explorador de las Células',
  emojiInsignia: '🔬',
  emojisPanel: const ['🦠', '🧫', '🌿', '🧅', '🧬'],
  videos: const {
    'celulas_1': 'assets/videos/celulas_que_son.mp4',
    'celulas_2': 'assets/videos/celulas_animal_vegetal.mp4',
    'celulas_3': 'assets/videos/celulas_importancia.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: '¿Qué es una célula?',
      emoji: '🧫',
      color: _c1,
      intro: '¡Las muestras del laboratorio están hechas de algo muy pequeño! Descubramos qué es una célula.',
      mensajeFinal: '¡Ya sabes qué es una célula y cuáles son sus partes!',
      pasos: [
        PasoBio(
            '¿Qué es una célula?',
            TipoPasoBio.explicacion,
            't2_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. La célula',
                  titulo: '¿Qué es una célula?',
                  color: _c1,
                  il: ilCelulaAnimal,
                  textos: const [
                    'La célula es la parte más pequeña de un ser vivo que tiene vida. Es como un ladrillito: todos los seres vivos están formados por una o muchas células.',
                    'Cada célula hace las funciones de la vida: se nutre (toma alimento), crece, se reproduce (forma nuevas células) y responde a lo que pasa a su alrededor.',
                    'La membrana deja entrar el alimento y el oxígeno y saca los desechos. En el citoplasma ocurren muchas tareas, y el núcleo es el centro de control que da las órdenes.',
                    'Cuando te cortas, tus células se reproducen para cerrar la herida. ¡Y al crecer, tu cuerpo forma millones de células nuevas cada día!',
                  ],
                  izquierda: const [
                    Parte('membrana', 'Membrana', '(la envoltura)', '🫧', _c1,
                        'Es como la piel de la célula: la protege y decide qué entra y qué sale, como el alimento, el agua y el oxígeno.'),
                    Parte('citoplasma', 'Citoplasma', '(el relleno)', '💧', Color(0xFF29B6F6),
                        'Es un líquido parecido a una gelatina donde flotan las demás partes y donde se hacen muchas tareas de la célula.'),
                  ],
                  derecha: const [
                    Parte('nucleo', 'Núcleo', '(el centro de control)', '🧠', _c3,
                        'Guarda la información de la célula (el ADN) y controla todo lo que hace, como cuándo crecer o dividirse.'),
                    Parte('mitocondria', 'Mitocondrias', '(fábricas de energía)', '⚡', Color(0xFFFF7043),
                        'Usan el alimento y el oxígeno para producir la energía que la célula necesita.'),
                    Parte('vacuola', 'Vacuolas', '(bodeguitas)', '🫙', Color(0xFF26C6DA), 'Pequeñas bolsitas que guardan agua, alimento o desechos.'),
                  ],
                  resaltar: const {
                    1: {'mitocondria'},
                    2: {'membrana', 'nucleo', 'citoplasma'},
                  },
                  mensajeFinal: '¡Conociste las partes de la célula! Ahora veamos sus características.',
                  introduccion: (seguir) => IntroCelulaTejido(seguir: seguir, color: _c1),
                )),
        PasoBio(
            'Características de las células',
            TipoPasoBio.explicacion,
            't2_m1_carac',
            (a) => tarjetas(
                  a,
                  seccion: '2. Características',
                  titulo: 'Características de las células',
                  color: _c1,
                  textoZati:
                      'Las células tienen características que las hacen especiales. Además, ¡en tu cuerpo hay células de muchas formas! Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Todas las células…', _c1, Icons.star_rounded, [
                      TarjetaInfo(Icons.zoom_in_rounded, 'Diminutas', 'La mayoría solo se ve con microscopio. ¡En la punta de un alfiler caben miles!'),
                      TarjetaInfo(Icons.restaurant_rounded, 'Se nutren', 'Toman alimento y oxígeno para obtener energía.'),
                      TarjetaInfo(Icons.trending_up_rounded, 'Crecen', 'Aumentan de tamaño antes de dividirse.'),
                      TarjetaInfo(Icons.call_split_rounded, 'Se reproducen', 'Una célula se divide en dos células nuevas.'),
                      TarjetaInfo(Icons.sensors_rounded, 'Responden', 'Reaccionan a lo que pasa a su alrededor, como el calor o una sustancia.'),
                      TarjetaInfo(Icons.family_restroom_rounded, 'Vienen de otra célula', 'Toda célula nace de otra célula que ya existía.'),
                    ]),
                    GrupoTarjetas('Formas en tu cuerpo', _c3, Icons.category_rounded, [
                      TarjetaInfo(Icons.hub_rounded, 'Neuronas', 'Tienen ramas largas para llevar mensajes del cerebro a todo el cuerpo.'),
                      TarjetaInfo(Icons.circle_rounded, 'Glóbulos rojos', 'Tienen forma de dona aplastada para llevar oxígeno.'),
                      TarjetaInfo(Icons.fitness_center_rounded, 'Células musculares', 'Son largas y se encogen para que te muevas.'),
                      TarjetaInfo(Icons.grid_view_rounded, 'Células de la piel', 'Son planas y están muy juntas, como baldosas, para protegerte.'),
                    ]),
                  ],
                  mensajeFinal: '¡Las células son pequeñas, pero hacen todo lo que hace un ser vivo!',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't2_m1_video',
            (a) => video(a,
                clave: 'celulas_1', titulo: 'Video: ¿qué es una célula?', tema: 'qué son las células y sus partes', siguiente: '¡Ahora usa el microscopio!')),
        PasoBio(
            'Atrapa lo que tiene células',
            TipoPasoBio.juego,
            't2_m1_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa lo que tiene células',
                  instrucciones: 'Mueve la lupa con tu dedo. Atrapa solo los seres vivos (¡están hechos de células!) y deja caer las cosas sin vida.',
                  color: _c1,
                  recolector: '🔍',
                  cosas: const [
                    CosaQueCae('🐶', true),
                    CosaQueCae('🌻', true),
                    CosaQueCae('🍄', true),
                    CosaQueCae('🐟', true),
                    CosaQueCae('🌳', true),
                    CosaQueCae('🐞', true),
                    CosaQueCae('🪨', false, mensaje: 'Una piedra no es un ser vivo: no tiene células.'),
                    CosaQueCae('☁️', false, mensaje: 'Una nube es agua, no un ser vivo.'),
                    CosaQueCae('🪙', false, mensaje: 'Una moneda es de metal: no tiene células.'),
                    CosaQueCae('🧸', false, mensaje: 'Un juguete no está vivo.'),
                  ],
                  mensajeFinal: '¡Todos los seres vivos están formados por células!',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't2_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(ilCelulaAnimal, const {'membrana': 'Membrana', 'citoplasma': 'Citoplasma', 'nucleo': 'Núcleo', 'mitocondria': 'Mitocondria'},
                        color: _c1),
                    faseRelacionar(const [
                      ('Membrana', 'Protege a la célula y decide qué entra y qué sale.'),
                      ('Citoplasma', 'Líquido donde flotan las partes de la célula.'),
                      ('Núcleo', 'Centro de control que guarda la información.'),
                      ('Mitocondria', 'Produce la energía que necesita la célula.'),
                    ], color: _c1),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es una célula?',
                        opciones: ['La parte más pequeña de un ser vivo que tiene vida', 'Un tipo de piedra', 'Un órgano del cuerpo'],
                        correcta: 0,
                        explicacion: 'Todos los seres vivos están formados por células.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué necesitamos un microscopio para ver las células?',
                        opciones: ['Porque son de colores', 'Porque son muy pequeñas', 'Porque están escondidas'],
                        correcta: 1,
                        explicacion: 'La mayoría de las células son microscópicas.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Nombraste las partes de la célula, conoces su función y sabes qué es una célula.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Células animales y vegetales',
      emoji: '🌿',
      color: _c2,
      intro: 'Una muestra es de un animal y otra de una planta. ¿En qué se parecen y en qué son diferentes sus células?',
      mensajeFinal: '¡Ya distingues una célula animal de una vegetal!',
      pasos: [
        PasoBio(
            'La célula vegetal',
            TipoPasoBio.explicacion,
            't2_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Célula vegetal',
                  titulo: 'Célula vegetal',
                  color: _c2,
                  il: ilCelulaVegetal,
                  textos: const [
                    'Las plantas también están hechas de células. Las células vegetales tienen membrana, citoplasma y núcleo, como las animales, pero tienen partes extra.',
                    'La pared celular les da una forma firme, por eso las plantas se mantienen paradas. Los cloroplastos les sirven para fabricar su propio alimento con la luz del sol.',
                    'En los cloroplastos ocurre la fotosíntesis: con luz, agua y dióxido de carbono la planta produce su alimento y libera oxígeno. La vacuola grande guarda agua.',
                    'Cuando una planta no tiene agua, sus vacuolas se vacían y se marchita. ¡Por eso hay que regarlas! Y el oxígeno que respiras viene de los cloroplastos.',
                  ],
                  izquierda: const [
                    Parte('pared', 'Pared celular', '(cubierta dura)', '🧱', Color(0xFF689F38),
                        'Cubierta firme por fuera de la membrana. Solo la tienen las células vegetales y les da forma y soporte.'),
                    Parte('cloroplasto', 'Cloroplastos', '(color verde)', '🍃', _c2,
                        'Pequeñas partes verdes que capturan la luz del sol para fabricar el alimento de la planta.'),
                    Parte('membrana', 'Membrana', '(la envoltura)', '🫧', _c1, 'Está pegadita a la pared y controla lo que entra y sale de la célula.'),
                  ],
                  derecha: const [
                    Parte('nucleo', 'Núcleo', '(centro de control)', '🧠', _c3, 'Igual que en la célula animal, controla las funciones de la célula.'),
                    Parte('vacuola', 'Vacuola', '(gran bolsa de agua)', '💧', Color(0xFF29B6F6),
                        'En las plantas es muy grande y guarda agua. Ayuda a que la planta esté firme.'),
                    Parte('citoplasma', 'Citoplasma', '(el relleno)', '🫗', Color(0xFF26C6DA), 'Líquido donde están todas las partes de la célula.'),
                  ],
                  resaltar: const {
                    1: {'pared', 'cloroplasto'},
                    2: {'cloroplasto', 'vacuola'},
                  },
                  mensajeFinal: '¡Conociste la célula vegetal! Ahora conoce la célula animal.',
                  panel: (pestana) => PanelCelulaInteractiva(vegetal: true, pestana: pestana),
                )),
        PasoBio(
            'La célula animal',
            TipoPasoBio.explicacion,
            't2_m2_animal',
            (a) => explicacion(
                  a,
                  seccion: '2. Célula animal',
                  titulo: 'Célula animal',
                  color: _c1,
                  il: ilCelulaAnimal,
                  textos: const [
                    'Los animales, como tú, un perro o un pez, están hechos de células animales. Tienen membrana, citoplasma y núcleo, pero no tienen pared celular.',
                    'Como no tienen pared, las células animales son redondeadas y pueden cambiar de forma. No tienen cloroplastos: los animales comen para obtener su alimento.',
                    'Las mitocondrias usan el alimento y el oxígeno para producir energía, y el núcleo da las órdenes. Sus vacuolas son pequeñas.',
                    'Cuando te raspas, tus células se dividen para cerrar la herida. ¡Y gracias a la energía de las mitocondrias puedes correr y jugar!',
                  ],
                  izquierda: const [
                    Parte('membrana', 'Membrana', '(flexible)', '🫧', _c1,
                        'Envoltura flexible que protege a la célula y decide qué entra y qué sale. Sin pared, la célula puede cambiar de forma.'),
                    Parte('citoplasma', 'Citoplasma', '(el relleno)', '💧', Color(0xFF29B6F6), 'Líquido como gelatina donde flotan las partes de la célula.'),
                  ],
                  derecha: const [
                    Parte('nucleo', 'Núcleo', '(centro de control)', '🧠', _c3, 'Guarda la información de la célula y controla todo lo que hace.'),
                    Parte('mitocondria', 'Mitocondrias', '(energía)', '⚡', Color(0xFFFF7043), 'Producen la energía que la célula necesita.'),
                    Parte('vacuola', 'Vacuolas', '(pequeñas)', '🫙', Color(0xFF26C6DA), 'En la célula animal son pequeñas, o no hay.'),
                  ],
                  resaltar: const {
                    1: {'membrana'},
                    2: {'mitocondria', 'nucleo'},
                  },
                  mensajeFinal: '¡Conociste la célula animal! Ahora compara las dos en 3D.',
                  panel: (pestana) => PanelCelulaInteractiva(vegetal: false, pestana: pestana),
                )),
        PasoBio('Diferencias en 3D', TipoPasoBio.simulacion, 't2_m2_clas', (a) => SimCelulas3D(actividad: a, color: _c2)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't2_m2_video',
            (a) => video(a,
                clave: 'celulas_2',
                titulo: 'Video: células animales y vegetales',
                tema: 'en qué se parecen y en qué son diferentes',
                siguiente: '¡Ahora a preparar una muestra!')),
        PasoBio(
            'Prepara una muestra',
            TipoPasoBio.laboratorio,
            't2_m2_ord',
            (a) => ordenar(
                  a,
                  seccion: 'Laboratorio',
                  titulo: 'Observa la piel de cebolla',
                  color: _c2,
                  instruccion:
                      'Los científicos siguen pasos en orden. Ordena los pasos para preparar una muestra de piel de cebolla y verla en el microscopio.',
                  pasos: const [
                    ('🧅', 'Quitar una capa de cebolla'),
                    ('🪟', 'Ponerla en el portaobjetos'),
                    ('💧', 'Poner gota de colorante'),
                    ('🔲', 'Tapar con cubreobjetos'),
                    ('🔬', 'Ver en el microscopio'),
                    ('✏️', 'Dibujar lo observado'),
                  ],
                  explicacion: 'El colorante ayuda a que se vean el núcleo y la pared de cada célula.',
                  mensajeFinal: 'Seguiste los pasos de un verdadero científico. Siempre pide ayuda a un adulto al usar materiales de laboratorio.',
                )),
        PasoBio('Observa al microscopio', TipoPasoBio.laboratorio, 't2_m2_micro', (a) => SimMicroscopioCelulas(actividad: a, animalVegetal: true)),
        PasoBio('Ejemplos: ¿animal o vegetal?', TipoPasoBio.juego, 't2_m2_mem', (a) => EjemplosCelulasJuego(actividad: a, color: _c2)),
        PasoBio('Pon a prueba lo que aprendiste', TipoPasoBio.reto, 't2_m2_mini', (a) => RompecabezasCelulas(actividad: a, color: _c2)),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Seres de una y muchas células',
      emoji: '🦠',
      color: _c3,
      intro: 'En la última muestra hay seres que se mueven y son de una sola célula. ¡Descubramos por qué las células son tan importantes!',
      mensajeFinal: '¡Comprendes por qué las células son importantes para todos los seres vivos!',
      pasos: [
        PasoBio(
            'Una o muchas células',
            TipoPasoBio.explicacion,
            't2_m3_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Unicelulares y pluricelulares',
                  titulo: 'Una o muchas células',
                  color: _c3,
                  il: ilUniPluri,
                  textos: const [
                    'Algunos seres vivos están formados por una sola célula: son unicelulares, como las bacterias y las amebas. Otros, como tú, las plantas y los animales, tienen muchísimas células: son pluricelulares.',
                    'En los seres pluricelulares las células se organizan: muchas células iguales forman un tejido, los tejidos forman órganos y los órganos forman sistemas.',
                    'En un ser unicelular, esa única célula hace todo: se alimenta, se mueve y se reproduce. En un ser pluricelular cada tipo de célula tiene un trabajo especial.',
                    'Algunas bacterias son útiles, como las que ayudan a hacer el yogur o viven en tu intestino. Otras pueden enfermarnos; por eso nos lavamos las manos.',
                  ],
                  izquierda: const [
                    Parte('unicelular', 'Unicelulares', '(una sola célula)', '🦠', Color(0xFF8E24AA),
                        'Como la ameba y el paramecio. Viven en el agua y una sola célula hace todo lo necesario para vivir.'),
                    Parte('bacteria', 'Bacterias', '(las más pequeñas)', '🧫', Color(0xFF6D4C41),
                        'Son unicelulares muy pequeñas. Hay bacterias buenas (yogur, intestino) y otras que causan enfermedades.'),
                  ],
                  derecha: const [
                    Parte('pluricelular', 'Pluricelulares', '(muchas células)', '🌳', _c2,
                        'Plantas, animales, hongos y personas. Pueden tener billones de células.'),
                    Parte('tejido', 'Tejidos', '(células que trabajan juntas)', '🧩', _c1,
                        'Grupos de células iguales que hacen el mismo trabajo, como el tejido muscular o la piel.'),
                  ],
                  resaltar: const {
                    1: {'tejido'},
                    3: {'bacteria'},
                  },
                  mensajeFinal: '¡Ya sabes qué son los seres unicelulares y pluricelulares!',
                  panel: (pestana) => PanelUniPluri(pestana: pestana),
                )),
        PasoBio(
            '¿Una o muchas?',
            TipoPasoBio.juego,
            't2_m3_clas',
            (a) => EjemplosUniPluri(
                  color: _c3,
                  juego: clasificar(
                    a,
                    seccion: '2. Clasifica',
                    titulo: '¿Una o muchas células?',
                    color: _c3,
                    instruccion: 'Ahora analiza otros seres vivos. Arrastra cada uno al grupo correcto.',
                    grupos: const [GrupoClasificar('Unicelulares', '🦠', Color(0xFF8E24AA)), GrupoClasificar('Pluricelulares', '🌳', _c2)],
                    items: const [
                      ItemClasificar('🟢', 'Euglena', 0, 'La euglena es una sola célula verde que nada en el agua.'),
                      ItemClasificar('🥛', 'Bacteria del yogur', 0, 'Las bacterias son unicelulares.'),
                      ItemClasificar('💠', 'Diatomea', 0, 'Es un alga diminuta de una sola célula con una cubierta de vidrio.'),
                      ItemClasificar('🧫', 'Bacteria de la tos', 0, 'Aunque cause enfermedades, sigue siendo una sola célula.'),
                      ItemClasificar('🪱', 'Lombriz', 1, 'La lombriz tiene muchísimas células.'),
                      ItemClasificar('🐟', 'Pez', 1, 'Los animales son pluricelulares.'),
                      ItemClasificar('🌹', 'Rosal', 1, 'Las plantas tienen muchas células.'),
                      ItemClasificar('🐸', 'Rana', 1, 'La rana tiene tejidos y órganos: es pluricelular.'),
                    ],
                    mensajeFinal: 'Hay seres vivos de una sola célula y otros de muchísimas.',
                  ),
                )),
        PasoBio('Laboratorio: una o muchas células', TipoPasoBio.laboratorio, 't2_m3_lab', (a) => LabUniPluri(actividad: a, color: _c3)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't2_m3_video',
            (a) => video(a,
                clave: 'celulas_3',
                titulo: 'Video: la importancia de las células',
                tema: 'por qué las células son importantes',
                siguiente: '¡Último reto de la misión!')),
        PasoBio('Zati en el mundo de las células', TipoPasoBio.juego, 't2_m3_juego', (a) => juegoPlataformaCelulas(a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't2_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('Unicelular', 'Ser vivo formado por una sola célula.'),
                      ('Pluricelular', 'Ser vivo formado por muchas células.'),
                      ('Tejido', 'Grupo de células que hacen el mismo trabajo.'),
                      ('Bacteria', 'Ser unicelular muy pequeño; algunas son útiles.'),
                    ], color: _c3),
                    faseAcciones(
                        'Cuida a tus células',
                        'Toca las acciones que ayudan a mantener sanas las células de tu cuerpo y presiona “Comprobar”.',
                        const [
                          Accion(Icons.eco_rounded, 'Comer frutas y verduras', true, 'Les dan vitaminas y nutrientes a tus células.'),
                          Accion(Icons.water_drop_rounded, 'Tomar agua simple', true, 'Tus células están hechas en gran parte de agua.'),
                          Accion(Icons.bedtime_rounded, 'Dormir bien', true, 'Mientras duermes tus células se reparan.'),
                          Accion(Icons.wash_rounded, 'Lavarse las manos', true, 'Evita que bacterias dañinas entren a tu cuerpo.'),
                          Accion(Icons.wb_sunny_rounded, 'Asolearse mucho sin protección', false,
                              'El exceso de sol daña las células de la piel. Usa sombrero o bloqueador.'),
                          Accion(Icons.no_food_rounded, 'Saltarse el desayuno todos los días', false,
                              'Tus células se quedan sin la energía que necesitan para trabajar.'),
                          Accion(Icons.fastfood_rounded, 'Comer solo comida chatarra', false, 'No les da a tus células lo que necesitan.'),
                          Accion(Icons.bloodtype_rounded, 'No limpiar una herida', false, 'Pueden entrar bacterias. Lávala con agua y jabón.'),
                        ],
                        color: _c3),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Por qué son importantes las células?',
                        opciones: ['Porque forman a todos los seres vivos y hacen sus funciones', 'Porque dan color a las piedras', 'No son importantes'],
                        correcta: 0,
                        explicacion: 'Sin células no habría vida.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Comprendes cómo se organizan las células y cómo cuidarlas.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La feria de ciencias',
      emoji: '🏆',
      color: Color(0xFFFF8A00),
      intro: '¡Último desafío! Primero mantén vivas una célula animal y una vegetal; después ayuda a Mateo con su proyecto de la feria de ciencias.',
      mensajeFinal: '¡Resolviste el misterio de las muestras!',
      pasos: [
        PasoBio('¡Mantén viva tu célula!', TipoPasoBio.juego, 't2_int_celula', (a) => JuegoCelulaViva(actividad: a)),
        PasoBio(
            'La feria de ciencias',
            TipoPasoBio.reto,
            't2_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'La feria de ciencias',
                  color: const Color(0xFFFF8A00),
                  escenas: const [
                    EscenaBio(
                      titulo: 'El proyecto de Mateo',
                      narracion: 'Mateo quiere demostrar en la feria que todos los seres vivos están hechos de células.',
                      emojis: '🧒🔬',
                      pregunta: '¿Qué instrumento necesita para ver las células?',
                      opciones: ['Unos binoculares', 'Un microscopio', 'Una lupa de juguete'],
                      correcta: 1,
                      explicacion: 'Las células son tan pequeñas que se necesita un microscopio.',
                    ),
                    EscenaBio(
                      titulo: 'Dos muestras',
                      narracion: 'Mateo observa dos muestras. En una ve células rectangulares con puntitos verdes; en la otra, células redondeadas sin pared.',
                      emojis: '🌿🐶',
                      pregunta: '¿De dónde viene la muestra con puntitos verdes?',
                      opciones: ['De una planta', 'De un perro', 'De una piedra'],
                      correcta: 0,
                      explicacion: 'Los puntitos verdes son cloroplastos y la forma rectangular viene de la pared celular: es una célula vegetal.',
                    ),
                    EscenaBio(
                      titulo: 'Un ser que nada',
                      narracion: 'En una gota de agua de charco, Mateo ve un ser diminuto que nada solo.',
                      emojis: '💧🦠',
                      pregunta: '¿Qué tipo de ser vivo es?',
                      opciones: ['Pluricelular, como un pez', 'Unicelular, como un paramecio', 'No es un ser vivo'],
                      correcta: 1,
                      explicacion: 'Es un ser unicelular: una sola célula que hace todas sus funciones.',
                    ),
                    EscenaBio(
                      titulo: 'La raspadura',
                      narracion: 'Mientras prepara su cartel, Mateo se raspa el codo. A los días, la herida se cierra.',
                      emojis: '🩹✨',
                      pregunta: '¿Por qué se cerró la herida?',
                      opciones: ['Porque sus células se reprodujeron', 'Por magia', 'Porque se secó la sangre y ya'],
                      correcta: 0,
                      explicacion: 'Las células se dividen para formar células nuevas y reparar la piel.',
                    ),
                    EscenaBio(
                      titulo: 'La conclusión',
                      narracion: 'Mateo debe escribir la conclusión de su proyecto.',
                      emojis: '📝🏅',
                      pregunta: '¿Cuál es la mejor conclusión?',
                      opciones: [
                        'Solo las personas tienen células',
                        'Todos los seres vivos están formados por una o muchas células, que realizan sus funciones vitales',
                        'Las células solo existen en los laboratorios',
                      ],
                      correcta: 1,
                      explicacion: '¡Exacto! La célula es la unidad de la vida.',
                    ),
                  ],
                  mensajeFinal: '¡Mateo ganó el primer lugar gracias a tu ayuda!',
                )),
        PasoBio(
            'Supercerebro de células',
            TipoPasoBio.reto,
            't2_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFFFF8A00),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué parte de la célula es su centro de control?',
                        opciones: ['El núcleo', 'La membrana', 'La vacuola'],
                        correcta: 0,
                        explicacion: 'El núcleo guarda la información y da las órdenes.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuál de estos es un ser unicelular?',
                        opciones: ['Un gato', 'Una bacteria', 'Un árbol'],
                        correcta: 1,
                        explicacion: 'Las bacterias tienen una sola célula.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué forma un grupo de células iguales que trabajan juntas?',
                        opciones: ['Un sistema', 'Un tejido', 'Un organismo'],
                        correcta: 1,
                        explicacion: 'Las células forman tejidos.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué tienen las células vegetales que les da una forma firme?',
                        opciones: ['La pared celular', 'Las mitocondrias', 'El núcleo'],
                        correcta: 0,
                        explicacion: 'La pared celular da forma y soporte.',
                      ),
                    ], color: const Color(0xFFFF8A00), instruccion: 'Demuestra todo lo que sabes de las células.'),
                  ],
                  mensajeFinal: '¡Ya sabes muchísimo de las células!',
                )),
      ],
    ),
  ],
);
