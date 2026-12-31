import '../../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/minijuegos.dart' show juegoAbeja;
import 'fabrica.dart';
import 'enciclopedia.dart';
import 'ilustraciones.dart';
import 'motor.dart';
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
  fuente: fuentesBio[4],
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
    'seres_vivos_1': 'assets/videos/seres_vivos_funciones.mp4',
    'seres_vivos_3': 'assets/videos/seres_vivos_animales.mp4',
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
                    'Esta forma se llama reproducción sexual, porque se necesitan dos plantas. También hay reproducción asexual, con una sola planta: por ejemplo, de una penca de nopal o de una papa puede nacer una planta nueva.',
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
        PasoBio('Polinización, dispersión y germinación', TipoPasoBio.simulacion, 't4_m1_sim', (a) => SimCicloSemilla(actividad: a, color: _c2)),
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
      subtitulo: 'Los animales y las funciones vitales',
      emoji: '🐣',
      color: _c3,
      intro: '¿Cómo nacen los animales? ¿Qué hacen todos los seres vivos para vivir? ¡Descúbrelo!',
      mensajeFinal: '¡Conoces cómo nacen los animales y las funciones vitales!',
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
                      'Casi todos los animales necesitan una mamá y un papá para tener crías. Los ovíparos nacen de huevos; los vivíparos se desarrollan dentro del vientre de su mamá. ¡Y unos pocos, como la estrella de mar, forman crías a partir de un solo animal! Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Ovíparos (nacen de huevos)', Color(0xFFFFA726), Icons.egg_rounded, [
                      TarjetaInfo(Icons.bug_report_rounded, 'Insectos', 'La mariposa pasa por huevo, oruga, crisálida y adulta: metamorfosis.'),
                      TarjetaInfo(Icons.pest_control_rounded, 'Arácnidos', 'Las arañas guardan sus huevos en un saco de seda.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Moluscos', 'Caracoles y pulpos ponen huevos en tierra húmeda o en el agua.'),
                      TarjetaInfo(Icons.flutter_dash, 'Aves',
                          'Ponen huevos de cáscara dura y los empollan: les dan calor para que la cría se desarrolle. A eso se le llama incubación.'),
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
        PasoBio('Funciones vitales en acción', TipoPasoBio.simulacion, 't4_m3_sim', (a) => SimFuncionesVitales(actividad: a, color: _c1)),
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
                    faseRelacionar(const [
                      ('Nutrición', 'Obtener alimento y energía: las plantas lo fabrican y los animales lo comen.'),
                      ('Relación', 'Sentir lo que pasa alrededor y responder (irritabilidad).'),
                      ('Reproducción', 'Formar nuevos seres vivos.'),
                      ('Respiración', 'Usar oxígeno y alimento para tener energía y soltar dióxido de carbono.'),
                    ], color: _c1, instruccion: 'Relaciona cada función vital con lo que significa.'),
                  ],
                  mensajeFinal: 'Sabes cómo nacen y se desarrollan los animales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'Cambios a través del tiempo',
      emoji: '🏆',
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
                  textoZati:
                      'Una especie se extingue cuando muere el último de sus miembros. Puede pasar por causas de la naturaleza, como cambios de clima, volcanes, inundaciones o sequías, y también por lo que hacemos las personas. Toca cada tarjeta.',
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
        PasoBio('Laboratorio: ¿cómo se forma un fósil?', TipoPasoBio.laboratorio, 't4_m4_lab', (a) => LabFosilizacion(actividad: a, color: _c4)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't4_m2_video',
            (a) =>
                video(a, clave: 'seres_vivos_3', titulo: 'Video: los animales', tema: 'cómo nacen y se desarrollan los animales', siguiente: '¡A clasificar!')),
        PasoBio('Reto final: enciclopedia digital', TipoPasoBio.reto, 't4_m4_enciclopedia',
            (a) => EnciclopediaDigital(actividad: a, color: const Color(0xFF5E35B1))),
      ],
    ),
  ],
);
