import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/minijuegos.dart' show juegoAbeja, juegoGuardianes;
import 'fabrica.dart';
import 'enciclopedia.dart';
import 'ilustraciones.dart';
import 'motor.dart';
import 't4_animales.dart';
import 't4_funciones.dart';
import 't4_plantas.dart';
import 't4_tiempo.dart';

/// Tema 4 · La vida a nuestro alrededor.
/// M1 reproducción de las plantas · M2 ovíparos y vivíparos · M3 funciones
/// vitales · M4 cambios a través del tiempo (extinción y fósiles), que termina
/// con el reto final: la enciclopedia digital de los seres vivos.

const _c1 = Color(0xFF00ACC1);
const _c2 = Color(0xFF43A047);
const _c3 = Color(0xFFF4511E);
const _ci = Color(0xFF7CB342);
const _c4 = Color(0xFF6D4C41);

final tema4 = TemaBio(
  numero: 4,
  titulo: 'La vida a nuestro alrededor',
  saludo:
      'Plantas, animales, hongos… ¡la vida está en todas partes! Vamos a descubrir cómo se reproducen, qué los hace seres vivos y cómo han cambiado a lo largo del tiempo.',
  misionDelTema:
      'Conviértete en explorador o exploradora de la vida: investiga cómo nacen plantas y animales, descubre fósiles y completa la enciclopedia digital de los seres vivos.',
  color: _ci,
  estilo: estiloBio(FondoBio.vida),
  insignia: 'Guardián de los Seres Vivos',
  emojiInsignia: '🌱',
  emojisPanel: const ['🌻', '🐞', '🐝', '🦋', '🐦'],
  // En el orden de las misiones (el paso de video se oculta si no tiene enlace).
  videos: const {
    'seres_vivos_2': 'assets/videos/seres_vivos_plantas.mp4',
    'seres_vivos_3': 'assets/videos/seres_vivos_animales.mp4',
    'seres_vivos_1': 'assets/videos/seres_vivos_funciones.mp4',
    'seres_vivos_4': 'assets/videos/seres_vivos_extincion.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Las plantas se reproducen',
      emoji: '🌸',
      color: _c2,
      intro: '¿Qué es un ser vivo? ¿Y cómo nacen las nuevas plantas? Descubre las flores, las semillas y los ayudantes de la naturaleza.',
      mensajeFinal: '¡Ya sabes cómo se reproducen las plantas!',
      pasos: [
        PasoBio(
            '¿Qué es un ser vivo?',
            TipoPasoBio.explicacion,
            't4_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Seres vivos',
                  titulo: '¿Qué es un ser vivo?',
                  color: _c1,
                  il: ilSeresVivos,
                  textos: const [
                    'Un ser vivo nace, crece, se reproduce y muere. Todos están formados por células. Las piedras, el agua y el sol no son seres vivos, pero los seres vivos los necesitan.',
                    'Los seres vivos realizan tres funciones vitales: nutrición (obtener alimento y energía), relación (darse cuenta de lo que pasa y responder) y reproducción (tener descendencia).',
                    'Las plantas se nutren fabricando su alimento con luz; los animales comen otros seres vivos. Las plantas responden girando hacia la luz; los animales huyen o buscan comida.',
                    'Los seres vivos dependen de su entorno: necesitan agua, aire, luz, suelo y una temperatura adecuada. Si el entorno cambia, ¡ellos también se ven afectados!',
                  ],
                  izquierda: const [
                    Parte('ave', 'Ave', '(ser vivo)', '🐦', Color(0xFF42A5F5), 'Respira, come semillas e insectos y pone huevos.'),
                    Parte('planta', 'Planta', '(ser vivo)', '🌳', _c2, 'Se nutre con luz, agua y aire; crece y se reproduce con semillas.'),
                    Parte('hongo', 'Hongo', '(ser vivo)', '🍄', Color(0xFF8D6E63), 'No es planta: se alimenta de restos de otros seres vivos.'),
                  ],
                  derecha: const [
                    Parte('sol', 'Sol', '(no vivo)', '☀️', Color(0xFFFFB300), 'Da luz y calor. No está vivo, pero sin él no habría vida.'),
                    Parte('animal', 'Conejo', '(ser vivo)', '🐇', Color(0xFFEC407A), 'Come plantas, siente el peligro y huye, y tiene crías.'),
                    Parte('roca', 'Roca', '(no vivo)', '🪨', Color(0xFF78909C), 'No nace, no crece, no se alimenta ni se reproduce.'),
                    Parte('agua', 'Agua', '(no vivo)', '💧', Color(0xFF29B6F6), 'Todos los seres vivos la necesitan, pero no está viva.'),
                  ],
                  resaltar: const {
                    1: {'planta', 'animal', 'ave'},
                    3: {'sol', 'agua', 'roca'},
                  },
                  mensajeFinal: '¡Ya sabes qué es un ser vivo! Ahora descubre cómo se reproducen las plantas.',
                )),
        PasoBio(
            '¿Vivo o no vivo?',
            TipoPasoBio.laboratorio,
            't4_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Clasifica',
                  titulo: '¿Es un ser vivo?',
                  color: _c1,
                  instruccion: 'Arrastra cada elemento del huerto al grupo correcto.',
                  grupos: const [GrupoClasificar('Ser vivo', '🌱', _c2), GrupoClasificar('No vivo', '🪨', Color(0xFF78909C))],
                  items: const [
                    ItemClasificar('🐛', 'Oruga', 0, 'La oruga come, crece y se convierte en mariposa.'),
                    ItemClasificar('🌵', 'Cactus', 0, 'El cactus es una planta: se nutre y crece.'),
                    ItemClasificar('🍄', 'Hongo', 0, 'Los hongos son seres vivos.'),
                    ItemClasificar('🐝', 'Abeja', 0, 'La abeja se alimenta del néctar y se reproduce.'),
                    ItemClasificar('🐸', 'Rana', 0, 'La rana nace de un huevo y crece.'),
                    ItemClasificar('🪨', 'Piedra', 1, 'La piedra no nace ni crece.'),
                    ItemClasificar('💧', 'Agua', 1, 'El agua es necesaria para la vida, pero no está viva.'),
                    ItemClasificar('☀️', 'Sol', 1, 'El sol da energía, pero no es un ser vivo.'),
                    ItemClasificar('🪣', 'Cubeta', 1, 'La cubeta es un objeto hecho por personas.'),
                  ],
                  mensajeFinal: 'Los seres vivos nacen, crecen, se reproducen y mueren.',
                )),
        PasoBio(
            'Atrapa a los seres vivos',
            TipoPasoBio.juego,
            't4_m1_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa a los seres vivos',
                  instrucciones: 'Mueve la red. Atrapa solo los seres vivos que llegan al huerto.',
                  color: _c1,
                  recolector: '🥅',
                  cosas: const [
                    CosaQueCae('🐞', true),
                    CosaQueCae('🦋', true),
                    CosaQueCae('🌱', true),
                    CosaQueCae('🐌', true),
                    CosaQueCae('🐝', true),
                    CosaQueCae('🌷', true),
                    CosaQueCae('🪨', false, mensaje: 'La piedra no es un ser vivo.'),
                    CosaQueCae('🔩', false, mensaje: 'Un tornillo no tiene vida.'),
                    CosaQueCae('💧', false, mensaje: 'El agua no está viva, aunque la necesitemos.'),
                    CosaQueCae('⚽', false, mensaje: 'Un balón no está vivo.'),
                  ],
                  mensajeFinal: '¡Encontraste a todos los seres vivos del huerto!',
                )),
        PasoBio(
            'La flor y sus partes',
            TipoPasoBio.explicacion,
            't4_m1_flor',
            (a) => explicacion(
                  a,
                  seccion: '3. La flor',
                  titulo: 'Las partes de la flor',
                  color: _c2,
                  il: ilFlor,
                  textos: const [
                    'La flor es la parte de la planta que sirve para reproducirse. Por dentro tiene partes masculinas y femeninas.',
                    'Los estambres (antera y filamento) producen el polen. El pistilo (estigma, estilo y ovario) recibe el polen y guarda los óvulos.',
                    'Cuando el polen llega al estigma, baja hasta el ovario: los óvulos se vuelven semillas y el ovario se vuelve fruto.',
                    'Por eso los frutos tienen semillas: el jitomate, el chile, la calabaza y el aguacate fueron flores antes.',
                  ],
                  izquierda: const [
                    Parte(
                        'petalo', 'Pétalos', '(atraen polinizadores)', '🌸', Color(0xFFEC407A), 'Sus colores y olores atraen a abejas, colibríes y mariposas.'),
                    Parte('sepalo', 'Sépalos', '(protegen el botón)', '🍃', Color(0xFF689F38), 'Hojitas verdes que cubren la flor cuando todavía es botón.'),
                    Parte('antera', 'Antera', '(produce el polen)', '🟡', Color(0xFFFFB300), 'Parte de arriba del estambre: ahí se forma el polen.'),
                    Parte('filamento', 'Filamento', '(sostiene la antera)', '〰️', Color(0xFFFDD835), 'El “palito” del estambre que sostiene a la antera.'),
                    Parte('estigma', 'Estigma', '(recibe el polen)', '🎯', Color(0xFF7CB342), 'Es pegajoso para atrapar el polen.'),
                    Parte('estilo', 'Estilo', '(el camino)', '⬇️', Color(0xFF558B2F), 'Tubo por donde baja el polen hasta el ovario.'),
                    Parte('ovario', 'Ovario', '(se vuelve fruto)', '🍅', Color(0xFFE53935),
                        'Guarda los óvulos. Después de la polinización crece y se vuelve fruto.'),
                    Parte('ovulo', 'Óvulos', '(se vuelven semillas)', '🫘', Color(0xFF8D6E63), 'Cuando el polen los fecunda, se convierten en semillas.'),
                  ],
                  resaltar: const {
                    1: {'antera', 'filamento', 'estigma', 'estilo', 'ovario'},
                    2: {'ovario', 'ovulo'},
                  },
                  mensajeFinal: '¡Conociste las partes de la flor que participan en la reproducción!',
                  panel: (pestana) => PanelFlor(pestana: pestana),
                )),
        PasoBio(
            'Formas de reproducirse',
            TipoPasoBio.explicacion,
            't4_m1_formas',
            (a) => tarjetas(
                  a,
                  seccion: '4. Nuevas plantas',
                  titulo: '¿Cómo nacen nuevas plantas?',
                  color: _c2,
                  textoZati: 'Las plantas pueden reproducirse por semillas, y algunas también a partir de un tallo, una hoja o una raíz. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Por semillas', Color(0xFF8D6E63), Icons.grain_rounded, [
                      TarjetaInfo(
                          Icons.local_florist_rounded, 'Frijol y maíz', 'La flor forma un fruto con semillas; cada semilla puede dar una planta nueva.'),
                      TarjetaInfo(Icons.wb_sunny_rounded, 'Girasol', 'Una sola flor de girasol da cientos de semillas.'),
                    ]),
                    GrupoTarjetas('Por tallos', Color(0xFF689F38), Icons.content_cut_rounded, [
                      TarjetaInfo(Icons.circle_rounded, 'Papa', 'Es un tallo subterráneo: sus “ojitos” brotan y forman plantas nuevas.'),
                      TarjetaInfo(Icons.spa_rounded, 'Nopal', 'Si plantas una penca (que es su tallo), crece un nopal nuevo.'),
                      TarjetaInfo(Icons.local_florist_rounded, 'Rosal', 'Un pedazo de tallo, llamado esqueje, echa raíces.'),
                    ]),
                    GrupoTarjetas('Por hojas y raíces', Color(0xFF00897B), Icons.eco_rounded, [
                      TarjetaInfo(Icons.eco_rounded, 'Siempreviva', 'De los bordes de sus hojas salen plantitas nuevas.'),
                      TarjetaInfo(Icons.agriculture_rounded, 'Camote', 'Es una raíz: si la siembras, brotan tallos y hojas.'),
                    ]),
                    GrupoTarjetas('Con ayuda de otros', Color(0xFFFFA726), Icons.handshake_rounded, [
                      TarjetaInfo(Icons.emoji_nature_rounded, 'Polinizadores', 'Abejas, colibríes, mariposas y murciélagos llevan el polen.'),
                      TarjetaInfo(Icons.air_rounded, 'Viento y agua', 'Llevan polen y semillas lejos de la planta.'),
                      TarjetaInfo(Icons.pets_rounded, 'Aves y ardillas', 'Comen frutos y dejan las semillas en otros lugares.'),
                    ]),
                  ],
                  mensajeFinal: '¡Las plantas se reproducen de muchas formas y con ayuda de su entorno!',
                )),
        PasoBio('Polinización, dispersión y germinación', TipoPasoBio.simulacion, 't4_m1_sim', (a) => SimCicloSemilla(actividad: a, color: _c2)),
        PasoBio('Laboratorio: germinación', TipoPasoBio.laboratorio, 't4_m1_lab', (a) => LabGerminacion(actividad: a, color: _c2)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't4_m1_video',
            (a) => video(a,
                clave: 'seres_vivos_2', titulo: 'Video: la reproducción de las plantas', tema: 'cómo se reproducen las plantas', siguiente: '¡A polinizar!')),
        PasoBio('La abeja polinizadora', TipoPasoBio.juego, 't4_m1_abeja', (a) => juegoAbeja(a, color: _c2)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't4_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilFlor, const {'petalo': 'Pétalo', 'antera': 'Antera', 'estigma': 'Estigma', 'ovario': 'Ovario'},
                        color: _c2, instruccion: 'Nombra las partes de la flor que participan en la reproducción.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué parte de la flor se convierte en fruto?',
                        opciones: ['El ovario', 'El pétalo', 'El tallo'],
                        correcta: 0,
                        explicacion: 'Después de la polinización, el ovario crece y se vuelve fruto.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué necesita una semilla para germinar?',
                        opciones: ['Agua y temperatura adecuada', 'Solo oscuridad', 'Nada'],
                        correcta: 0,
                        explicacion: 'Con agua y una temperatura adecuada la semilla despierta.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cómo se reproduce la papa además de por semillas?',
                        opciones: ['Por su tallo subterráneo', 'Por sus pétalos', 'No se reproduce'],
                        correcta: 0,
                        explicacion: 'La papa es un tallo: sus brotes forman plantas nuevas.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes cómo se reproducen las plantas y cómo las ayuda su entorno.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Ovíparos y vivíparos',
      emoji: '🐣',
      color: _c3,
      intro: '¿Todos los animales nacen igual? Investiga cómo nacen y se desarrollan insectos, aves, peces, mamíferos y más.',
      mensajeFinal: '¡Ya sabes clasificar a los animales en ovíparos y vivíparos!',
      pasos: [
        PasoBio(
            '¿Cómo nacen los animales?',
            TipoPasoBio.explicacion,
            't4_m2_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Nacimiento',
                  titulo: '¿Cómo nacen los animales?',
                  color: _c3,
                  textoZati:
                      'Todos los animales se reproducen. Los ovíparos nacen de huevos; los vivíparos se desarrollan dentro del vientre de su mamá. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Ovíparos (nacen de huevos)', Color(0xFFFFA726), Icons.egg_rounded, [
                      TarjetaInfo(Icons.bug_report_rounded, 'Insectos', 'La mariposa pasa por huevo, oruga, crisálida y adulta: metamorfosis.'),
                      TarjetaInfo(Icons.pest_control_rounded, 'Arácnidos', 'Las arañas guardan sus huevos en un saco de seda.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Moluscos', 'Caracoles y pulpos ponen huevos en tierra húmeda o en el agua.'),
                      TarjetaInfo(Icons.flutter_dash, 'Aves', 'Ponen huevos de cáscara dura y los empollan para darles calor.'),
                      TarjetaInfo(Icons.waves_rounded, 'Reptiles', 'Tortugas y cocodrilos entierran sus huevos.'),
                      TarjetaInfo(Icons.set_meal_rounded, 'Peces', 'Ponen cientos de huevos en el agua.'),
                      TarjetaInfo(Icons.cruelty_free_rounded, 'Anfibios', 'De los huevos de rana salen renacuajos: también hay metamorfosis.'),
                    ]),
                    GrupoTarjetas('Vivíparos (nacen del vientre)', Color(0xFFEC407A), Icons.pregnant_woman_rounded, [
                      TarjetaInfo(Icons.pets_rounded, 'Mamíferos', 'Perros, ballenas, murciélagos y personas crecen dentro de su mamá y toman leche.'),
                      TarjetaInfo(Icons.lightbulb_rounded, 'Sorpresas', 'El alacrán y algunos peces, como el guppy, también nacen vivos.'),
                    ]),
                  ],
                  mensajeFinal: '¡La reproducción es una función de todos los animales!',
                )),
        PasoBio('¿Cómo nacen y crecen?', TipoPasoBio.simulacion, 't4_m2_sim', (a) => SimNacimientos(actividad: a, color: _c3)),
        PasoBio('Laboratorio: detective de nacimientos', TipoPasoBio.laboratorio, 't4_m2_lab', (a) => LabDetectiveNacimientos(actividad: a, color: _c3)),
        PasoBio(
            'Ciclo de vida de la mariposa',
            TipoPasoBio.juego,
            't4_m3_ord',
            (a) => ordenar(
                  a,
                  seccion: '4. Metamorfosis',
                  titulo: 'Ciclo de vida de la mariposa',
                  color: _c3,
                  instruccion: 'La mariposa monarca cambia mucho al crecer. Ordena sus etapas.',
                  pasos: const [
                    ('🥚', 'Huevo'),
                    ('🐛', 'Oruga'),
                    ('🥜', 'Crisálida'),
                    ('🦋', 'Mariposa adulta'),
                  ],
                  explicacion: 'A este gran cambio se le llama metamorfosis. La mariposa adulta pone huevos y el ciclo comienza otra vez.',
                  mensajeFinal: '¡Conoces la metamorfosis de la mariposa!',
                  ciclo: true,
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't4_m2_video',
            (a) =>
                video(a, clave: 'seres_vivos_3', titulo: 'Video: los animales', tema: 'cómo nacen y se desarrollan los animales', siguiente: '¡A clasificar!')),
        PasoBio(
            '¿Ovíparo o vivíparo?',
            TipoPasoBio.juego,
            't4_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '5. Clasifica',
                  titulo: '¿Ovíparo o vivíparo?',
                  color: _c3,
                  instruccion: 'Arrastra cada animal según cómo nace.',
                  grupos: const [GrupoClasificar('Ovíparos', '🥚', Color(0xFFFFA726)), GrupoClasificar('Vivíparos', '🤰', Color(0xFFEC407A))],
                  items: const [
                    ItemClasificar('🐞', 'Catarina', 0, 'Los insectos nacen de huevos.'),
                    ItemClasificar('🕷️', 'Tarántula', 0, 'Las arañas ponen huevos.'),
                    ItemClasificar('🐌', 'Caracol', 0, 'El caracol pone huevos en la tierra.'),
                    ItemClasificar('🦆', 'Pato', 0, 'Las aves nacen de huevos.'),
                    ItemClasificar('🐍', 'Serpiente de cascabel', 1, '¡Sorpresa! La cascabel tiene crías vivas.'),
                    ItemClasificar('🐠', 'Pez payaso', 0, 'Pone sus huevos en el arrecife.'),
                    ItemClasificar('🐴', 'Caballo', 1, 'Los mamíferos son vivíparos.'),
                    ItemClasificar('🐋', 'Ballena', 1, 'La ballena es un mamífero: su cría nace viva.'),
                    ItemClasificar('🧒', 'Ser humano', 1, 'Los bebés crecen en el vientre de su mamá.'),
                  ],
                  mensajeFinal: 'Plantas y animales se reproducen: es una característica de todos los seres vivos.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't4_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('Ovíparo', 'Nace de un huevo.'),
                      ('Vivíparo', 'Se desarrolla en el vientre de su mamá.'),
                      ('Metamorfosis', 'Gran cambio de forma al crecer.'),
                      ('Empollar', 'Dar calor a los huevos.'),
                    ], color: _c3, instruccion: 'Relaciona cada palabra con su significado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué tienen en común plantas y animales?',
                        opciones: ['Todos se reproducen', 'Todos ponen huevos', 'Todos tienen flores'],
                        correcta: 0,
                        explicacion: 'La reproducción es una función de todos los seres vivos.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué animal pasa por metamorfosis?',
                        opciones: ['La rana', 'El perro', 'La vaca'],
                        correcta: 0,
                        explicacion: 'El renacuajo cambia hasta convertirse en rana.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes cómo nacen y se desarrollan los animales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Las funciones vitales',
      emoji: '🧒',
      color: _c1,
      intro: 'Nutrición, relación y reproducción: estas tres funciones caracterizan a todos los seres vivos, ¡también a ti!',
      mensajeFinal: '¡Comprendes las funciones vitales de los seres vivos!',
      pasos: [
        PasoBio(
            'Nutrición, relación y reproducción',
            TipoPasoBio.explicacion,
            't4_m3_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Funciones vitales',
                  titulo: 'Las tres funciones vitales',
                  color: _c1,
                  textoZati: 'Plantas, animales, hongos y personas realizan las mismas funciones vitales, pero de formas diferentes. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Nutrición', Color(0xFFFFA726), Icons.restaurant_rounded, [
                      TarjetaInfo(Icons.wb_sunny_rounded, 'Plantas', 'Fabrican su alimento con luz, agua y aire: son autótrofas.'),
                      TarjetaInfo(Icons.pets_rounded, 'Animales', 'Comen plantas u otros animales: son heterótrofos.'),
                      TarjetaInfo(Icons.air_rounded, 'Respiración', 'Plantas y animales toman oxígeno para obtener energía del alimento.'),
                    ]),
                    GrupoTarjetas('Relación', Color(0xFF42A5F5), Icons.sensors_rounded, [
                      TarjetaInfo(Icons.light_mode_rounded, 'Plantas', 'Sus tallos se doblan hacia la luz y sus raíces buscan el agua.'),
                      TarjetaInfo(Icons.visibility_rounded, 'Animales', 'Usan sus sentidos para buscar comida y escapar del peligro.'),
                    ]),
                    GrupoTarjetas('El ser humano', Color(0xFF7E57C2), Icons.accessibility_new_rounded, [
                      TarjetaInfo(Icons.restaurant_rounded, 'Nutrición', 'Come alimentos variados, los digiere y respira para obtener energía.'),
                      TarjetaInfo(Icons.visibility_rounded, 'Relación', 'Sus sentidos y su sistema nervioso le ayudan a responder al entorno.'),
                      TarjetaInfo(Icons.family_restroom_rounded, 'Reproducción', 'Es vivíparo: el bebé crece en el vientre de su mamá.'),
                    ]),
                    GrupoTarjetas('Reproducción', Color(0xFFEC407A), Icons.child_friendly_rounded, [
                      TarjetaInfo(Icons.local_florist_rounded, 'Plantas', 'Muchas tienen flores que forman frutos con semillas.'),
                      TarjetaInfo(Icons.egg_rounded, 'Ovíparos', 'Nacen de huevos, como aves, peces y tortugas.'),
                      TarjetaInfo(Icons.favorite_rounded, 'Vivíparos', 'Nacen del vientre de su mamá, como perros y personas.'),
                    ]),
                  ],
                  mensajeFinal: '¡Todos los seres vivos se nutren, se relacionan y se reproducen!',
                )),
        PasoBio('Funciones vitales en acción', TipoPasoBio.simulacion, 't4_m3_sim', (a) => SimFuncionesVitales(actividad: a, color: _c1)),
        PasoBio('Laboratorio: relación con el entorno', TipoPasoBio.laboratorio, 't4_m3_lab', (a) => LabRelacion(actividad: a, color: _c1)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't4_m3_video',
            (a) => video(a,
                clave: 'seres_vivos_1', titulo: 'Video: los seres vivos', tema: 'las funciones vitales de los seres vivos', siguiente: '¡A clasificar!')),
        PasoBio(
            '¿Qué función es?',
            TipoPasoBio.juego,
            't4_m3_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Qué función vital es?',
                  color: _c1,
                  instruccion: 'Arrastra cada acción a la función vital que realiza.',
                  grupos: const [
                    GrupoClasificar('Nutrición', '🍽️', Color(0xFFFFA726)),
                    GrupoClasificar('Relación', '👀', Color(0xFF42A5F5)),
                    GrupoClasificar('Reproducción', '🐣', Color(0xFFEC407A)),
                  ],
                  items: const [
                    ItemClasificar('🍎', 'Una niña come una manzana', 0, 'Obtener alimento es nutrición.'),
                    ItemClasificar('🌻', 'Una planta hace fotosíntesis', 0, 'Fabricar su alimento es nutrición.'),
                    ItemClasificar('🐟', 'Un pez respira con branquias', 0, 'Respirar para obtener energía es parte de la nutrición.'),
                    ItemClasificar('🔥', 'Retiras la mano del fuego', 1, 'Responder a un estímulo es relación.'),
                    ItemClasificar('🦎', 'Una lagartija huye de un ave', 1, 'Escapar del peligro es relación.'),
                    ItemClasificar('🌱', 'Un tallo se dobla hacia la luz', 1, 'Las plantas también responden al entorno.'),
                    ItemClasificar('🐣', 'Un pollito sale del huevo', 2, 'Nacer de un huevo es reproducción.'),
                    ItemClasificar('🍄', 'Un hongo suelta esporas', 2, 'Las esporas forman nuevos hongos.'),
                    ItemClasificar('👶', 'Nace un bebé', 2, 'Las personas también se reproducen.'),
                  ],
                  mensajeFinal: 'Todos los seres vivos, incluido el ser humano, se nutren, se relacionan y se reproducen.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't4_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseRelacionar(const [
                      ('Nutrición', 'Obtener alimento y energía.'),
                      ('Relación', 'Darse cuenta del entorno y responder.'),
                      ('Reproducción', 'Formar nuevos seres vivos.'),
                      ('Respiración', 'Tomar oxígeno para usar el alimento.'),
                    ], color: _c1, instruccion: 'Relaciona cada función vital con lo que significa.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Por qué una piedra NO es un ser vivo?',
                        opciones: ['Porque no se nutre, no se relaciona y no se reproduce', 'Porque es dura', 'Porque es gris'],
                        correcta: 0,
                        explicacion: 'Los seres vivos realizan funciones vitales.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'Cuando hay mucha luz, tu pupila se hace pequeña. ¿Qué función es?',
                        opciones: ['Relación', 'Reproducción', 'Ninguna'],
                        correcta: 0,
                        explicacion: 'Tu cuerpo responde a la luz: es la función de relación.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Sabes qué funciones caracterizan a los seres vivos, incluido el ser humano.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 4',
      subtitulo: 'Cambios a través del tiempo',
      emoji: '🦣',
      color: _c4,
      intro:
          'Mamuts, dinosaurios, ajolotes… Descubre por qué algunas especies se extinguieron, qué nos dicen los fósiles y cómo cuidar a los seres vivos de hoy.',
      mensajeFinal: '¡Eres explorador o exploradora de la vida!',
      pasos: [
        PasoBio(
            'La extinción',
            TipoPasoBio.explicacion,
            't4_m4_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Extinción',
                  titulo: 'Seres vivos que desaparecen',
                  color: _c4,
                  textoZati: 'Una especie se extingue cuando ya no queda ningún ser vivo de ella. Ha pasado antes y pasa ahora. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Hace más de 10 000 años', Color(0xFF5D4037), Icons.ac_unit_rounded, [
                      TarjetaInfo(Icons.pets_rounded, 'Mamut', 'Vivió en México. Se extinguió cuando el clima se calentó y por la caza.'),
                      TarjetaInfo(Icons.shield_rounded, 'Gliptodonte', 'Un armadillo gigante con caparazón, del tamaño de un auto pequeño.'),
                      TarjetaInfo(Icons.whatshot_rounded, 'Tigre dientes de sable', 'Felino con colmillos enormes. Desapareció al cambiar su entorno.'),
                    ]),
                    GrupoTarjetas('Hoy, en México y el mundo', Color(0xFFE53935), Icons.warning_rounded, [
                      TarjetaInfo(Icons.water_rounded, 'Vaquita marina', 'Quedan muy pocas por las redes de pesca ilegal en el Golfo de California.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Ajolote', 'Vive solo en Xochimilco; su agua está contaminada.'),
                      TarjetaInfo(Icons.forest_rounded, 'Jaguar', 'Pierde la selva donde vive por la tala.'),
                      TarjetaInfo(Icons.emoji_nature_rounded, 'Mariposa monarca', 'Su bosque en Michoacán se corta y el clima cambia.'),
                    ]),
                    GrupoTarjetas('Causas y consecuencias', Color(0xFF1565C0), Icons.sync_alt_rounded, [
                      TarjetaInfo(Icons.thermostat_rounded, 'Cambio de clima', 'Antes: glaciaciones. Hoy: el calentamiento global.'),
                      TarjetaInfo(Icons.home_work_rounded, 'Pérdida de hábitat', 'Se talan bosques y se secan lagos.'),
                      TarjetaInfo(Icons.link_off_rounded, 'Consecuencia', 'Si una especie desaparece, se rompen cadenas alimenticias y otras especies sufren.'),
                    ]),
                  ],
                  mensajeFinal: 'Las especies cambian y pueden extinguirse; hoy, muchas por acciones humanas.',
                )),
        PasoBio('La vida a través del tiempo', TipoPasoBio.simulacion, 't4_m4_sim', (a) => SimLineaTiempo(actividad: a, color: _c4)),
        PasoBio('Laboratorio: ¿cómo se forma un fósil?', TipoPasoBio.laboratorio, 't4_m4_lab', (a) => LabFosilizacion(actividad: a, color: _c4)),
        PasoBio('Del fósil al presente', TipoPasoBio.juego, 't4_m4_fosiles', (a) => FosilesParientes(actividad: a, color: _c4)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't4_m4_video',
            (a) => video(a,
                clave: 'seres_vivos_4',
                titulo: 'Video: extinción y fósiles',
                tema: 'cómo cambian los seres vivos a través del tiempo',
                siguiente: '¡A proteger a los ajolotes!')),
        PasoBio('Guardianes del ajolote', TipoPasoBio.juego, 't4_m4_juego', (a) => juegoGuardianes(a, color: _c4)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't4_m4_mini',
            (a) => miniMision(
                  a,
                  color: _c4,
                  fases: [
                    faseAcciones(
                        'Cuida a los seres vivos',
                        'Toca las acciones que ayudan a prevenir la extinción y presiona “Comprobar”.',
                        const [
                          Accion(Icons.park_rounded, 'Plantar árboles nativos', true, 'Devuelven su hogar a muchos animales.'),
                          Accion(Icons.delete_rounded, 'No tirar basura en ríos y mares', true, 'La basura daña a peces, tortugas y ajolotes.'),
                          Accion(Icons.local_florist_rounded, 'Sembrar flores para polinizadores', true, 'Ayuda a abejas y mariposas monarca.'),
                          Accion(Icons.campaign_rounded, 'Compartir lo que sabes de las especies en peligro', true, 'Si más personas saben, más las cuidan.'),
                          Accion(Icons.shopping_cart_rounded, 'Comprar animales silvestres como mascota', false, 'Los saca de su hogar y fomenta su captura.'),
                          Accion(Icons.water_rounded, 'Soltar peces de pecera en un lago', false, 'Se vuelven especies invasoras.'),
                          Accion(Icons.local_fire_department_rounded, 'Hacer fogatas en el bosque', false, 'Pueden causar incendios.'),
                        ],
                        color: _c4),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es un fósil?',
                        opciones: ['Restos o huellas de seres vivos del pasado conservados en roca', 'Una piedra cualquiera', 'Un animal dormido'],
                        correcta: 0,
                        explicacion: 'Los fósiles son evidencia de la vida en el pasado.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué se extinguieron los mamuts?',
                        opciones: ['El clima cambió y fueron cazados', 'Se fueron a otro planeta', 'Se volvieron elefantes de un día a otro'],
                        correcta: 0,
                        explicacion: 'El fin de la glaciación cambió su entorno y la caza los afectó.',
                      ),
                    ], color: _c4),
                  ],
                  mensajeFinal: 'Sabes por qué se extinguen las especies, qué nos dicen los fósiles y cómo cuidar la vida.',
                )),
        PasoBio('Reto final: enciclopedia digital', TipoPasoBio.reto, 't4_m4_enciclopedia',
            (a) => EnciclopediaDigital(actividad: a, color: const Color(0xFF5E35B1))),
      ],
    ),
  ],
);
