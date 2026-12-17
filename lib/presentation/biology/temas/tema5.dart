import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import 'fabrica.dart';
import 'motor.dart';
import 't5_biodiversidad.dart';
import 't5_problemas.dart';
import 't5_sustentable.dart';

/// Tema 5 · Biodiversidad y medio ambiente.
/// M1 la biodiversidad y México megadiverso · M2 el medio ambiente y sus
/// servicios · M3 problemas ambientales y pérdida de biodiversidad · M4
/// estilos de vida sustentables, que termina con el reto final
/// “Comunidad sustentable”.

const _c1 = Color(0xFF00897B);
const _c2 = Color(0xFFF57C00);
const _c3 = Color(0xFF3949AB);
const _c4 = Color(0xFF2E7D32);
const _ci = Color(0xFF2E7D32);

final tema5 = TemaBio(
  numero: 5,
  titulo: 'Biodiversidad y medio ambiente',
  saludo:
      'México es uno de los países con más seres vivos diferentes del mundo. ¡Vamos a descubrir la biodiversidad, lo que la naturaleza hace por nosotros y cómo cuidarla!',
  misionDelTema:
      'La comunidad necesita a alguien que entienda la biodiversidad y el medio ambiente. Investiga, descubre los problemas y propone acciones para lograr una comunidad sustentable.',
  color: _ci,
  estilo: estiloBio(FondoBio.biodiversidad),
  insignia: 'Protector de la Biodiversidad',
  emojiInsignia: '🌎',
  emojisPanel: const ['🦎', '🌵', '🐢', '🦜', '🌳'],
  // En el orden de las misiones (el paso de video se oculta si no tiene enlace).
  videos: const {
    'ecosistemas_3': 'assets/videos/ecosistemas_biodiversidad.mp4',
    'ecosistemas_1': 'assets/videos/ecosistemas_medio_ambiente.mp4',
    'ecosistemas_2': 'assets/videos/ecosistemas_problemas.mp4',
    'ecosistemas_4': 'assets/videos/ecosistemas_sustentable.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'La biodiversidad',
      emoji: '🦋',
      color: _c1,
      intro: '¿Cuántos seres vivos distintos hay en el planeta? ¿Por qué México tiene tantos? ¡Descubre la biodiversidad!',
      mensajeFinal: '¡Ya sabes qué es la biodiversidad y por qué México es megadiverso!',
      pasos: [
        PasoBio(
            '¿Qué es la biodiversidad?',
            TipoPasoBio.explicacion,
            't5_m1_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Biodiversidad',
                  titulo: '¿Qué es la biodiversidad?',
                  color: _c1,
                  textoZati:
                      'La biodiversidad es la cantidad y variedad de ecosistemas y de seres vivos: animales, plantas, hongos y bacterias. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Variedad de ecosistemas', _c1, Icons.public_rounded, [
                      TarjetaInfo(Icons.park_rounded, 'Selva', 'Caliente y húmeda: la que tiene más especies.'),
                      TarjetaInfo(Icons.forest_rounded, 'Bosque', 'Pinos y encinos en las montañas.'),
                      TarjetaInfo(Icons.wb_sunny_rounded, 'Desierto', 'Seco, con cactus y animales que aguantan el calor.'),
                      TarjetaInfo(Icons.waves_rounded, 'Mar y arrecifes', 'Corales, peces de colores y tortugas.'),
                      TarjetaInfo(Icons.water_rounded, 'Manglares', 'Árboles en la costa que protegen de los huracanes.'),
                    ]),
                    GrupoTarjetas('Variedad de seres vivos', Color(0xFF7E57C2), Icons.diversity_3_rounded, [
                      TarjetaInfo(Icons.pets_rounded, 'Animales', 'Desde insectos hasta ballenas.'),
                      TarjetaInfo(Icons.local_florist_rounded, 'Plantas', 'Árboles, hierbas, cactus y algas verdes.'),
                      TarjetaInfo(Icons.grass_rounded, 'Hongos', 'Champiñones, levaduras y mohos.'),
                      TarjetaInfo(Icons.bubble_chart_rounded, 'Bacterias', 'Diminutas: viven en el suelo, el agua y hasta en ti.'),
                    ]),
                  ],
                  mensajeFinal: '¡La biodiversidad está en todas partes!',
                )),
        PasoBio('¿Cuántas especies conocemos?', TipoPasoBio.simulacion, 't5_m1_sim', (a) => SimContadorEspecies(actividad: a, color: _c1)),
        PasoBio(
            '¿De qué reino es?',
            TipoPasoBio.juego,
            't5_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Clasifica',
                  titulo: '¿Animal, planta, hongo o bacteria?',
                  color: _c1,
                  instruccion: 'Arrastra cada ser vivo a su grupo.',
                  grupos: const [
                    GrupoClasificar('Animales', '🐾', Color(0xFFEC407A)),
                    GrupoClasificar('Plantas', '🌿', Color(0xFF43A047)),
                    GrupoClasificar('Hongos', '🍄', Color(0xFF8D6E63)),
                    GrupoClasificar('Bacterias', '🦠', Color(0xFF7E57C2)),
                  ],
                  items: const [
                    ItemClasificar('🦜', 'Guacamaya', 0, 'Es un ave: un animal.'),
                    ItemClasificar('🐞', 'Catarina', 0, 'Los insectos son animales.'),
                    ItemClasificar('🌵', 'Nopal', 1, 'El nopal es una planta.'),
                    ItemClasificar('🌽', 'Maíz', 1, 'El maíz es una planta domesticada en México.'),
                    ItemClasificar('🍄', 'Champiñón', 2, 'Es un hongo.'),
                    ItemClasificar('🍞', 'Levadura del pan', 2, 'La levadura es un hongo diminuto.'),
                    ItemClasificar('🥛', 'Bacterias del yogur', 3, 'Convierten la leche en yogur.'),
                    ItemClasificar('🦠', 'Bacteria del suelo', 3, 'Ayudan a descomponer restos.'),
                  ],
                  mensajeFinal: 'Animales, plantas, hongos y bacterias forman la biodiversidad.',
                )),
        PasoBio('Laboratorio: México megadiverso', TipoPasoBio.laboratorio, 't5_m1_lab', (a) => LabMegadiverso(actividad: a, color: _c1)),
        PasoBio(
            '¿Por qué conservarla?',
            TipoPasoBio.explicacion,
            't5_m1_imp',
            (a) => tarjetas(
                  a,
                  seccion: '3. Su importancia',
                  titulo: '¿Por qué conservar la biodiversidad?',
                  color: _c1,
                  textoZati: 'La biodiversidad es importante para la naturaleza y para la vida de las personas. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Importancia natural', Color(0xFF43A047), Icons.eco_rounded, [
                      TarjetaInfo(Icons.link_rounded, 'Todo está conectado', 'Si desaparece una especie, otras que dependen de ella también sufren.'),
                      TarjetaInfo(Icons.emoji_nature_rounded, 'Polinización', 'Abejas, colibríes y murciélagos ayudan a que haya frutos.'),
                      TarjetaInfo(Icons.landscape_rounded, 'Suelo fértil', 'Hongos y bacterias convierten restos en nutrientes.'),
                    ]),
                    GrupoTarjetas('Importancia para las personas', Color(0xFFFFA726), Icons.groups_rounded, [
                      TarjetaInfo(Icons.restaurant_rounded, 'Alimentos', 'Maíz, frijol, chile, cacao, jitomate y aguacate se domesticaron en México.'),
                      TarjetaInfo(Icons.healing_rounded, 'Medicinas', 'Muchas medicinas vienen de plantas, hongos y bacterias.'),
                      TarjetaInfo(Icons.carpenter_rounded, 'Materiales', 'Madera, algodón, fibras y resinas para construir y vestir.'),
                      TarjetaInfo(Icons.hiking_rounded, 'Trabajo y turismo', 'El ecoturismo y la pesca responsable dan empleo a muchas comunidades.'),
                    ]),
                  ],
                  mensajeFinal: 'Conservar la biodiversidad es cuidar nuestra comida, nuestra salud y nuestro futuro.',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't5_m1_video',
            (a) => video(a,
                clave: 'ecosistemas_3',
                titulo: 'Video: la biodiversidad',
                tema: 'la biodiversidad y por qué es importante',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't5_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseRelacionar(const [
                      ('Biodiversidad', 'Variedad de ecosistemas y de seres vivos.'),
                      ('Megadiverso', 'País con muchísimas especies, como México.'),
                      ('Especie', 'Grupo de seres vivos iguales que pueden reproducirse entre sí.'),
                      ('Endémica', 'Especie que solo vive en un lugar.'),
                    ], color: _c1, instruccion: 'Relaciona cada palabra con su significado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Cuántas especies ha identificado la ciencia aproximadamente?',
                        opciones: ['Cerca de 2 millones', 'Unas 100', 'Exactamente 500'],
                        correcta: 0,
                        explicacion: 'Y cada año se descubren miles más.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué México es megadiverso?',
                        opciones: ['Por su ubicación, relieve, climas y mares', 'Porque tiene muchas ciudades', 'Porque es plano'],
                        correcta: 0,
                        explicacion: 'Esos factores crean muchísimos ecosistemas.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Sabes qué es la biodiversidad y por qué México es megadiverso.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'El medio ambiente y sus servicios',
      emoji: '🌳',
      color: _c2,
      intro: 'El medio ambiente une a la naturaleza con las personas. ¡Descubre todo lo que la biodiversidad hace por nosotros!',
      mensajeFinal: '¡Ya conoces el medio ambiente y sus servicios!',
      pasos: [
        PasoBio(
            '¿Qué es el medio ambiente?',
            TipoPasoBio.explicacion,
            't5_m2_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Medio ambiente',
                  titulo: '¿Qué es el medio ambiente?',
                  color: _c2,
                  textoZati:
                      'El medio ambiente es el conjunto de componentes naturales (seres vivos, agua, aire, suelo, Sol y clima) que interactúan con los componentes sociales. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Factores biológicos', Color(0xFF43A047), Icons.pets_rounded, [
                      TarjetaInfo(Icons.diversity_3_rounded, 'Seres vivos', 'Plantas, animales, hongos, bacterias… y personas.'),
                    ]),
                    GrupoTarjetas('Factores físicos', Color(0xFF1E88E5), Icons.landscape_rounded, [
                      TarjetaInfo(Icons.water_drop_rounded, 'Agua', 'Indispensable para toda la vida.'),
                      TarjetaInfo(Icons.air_rounded, 'Aire', 'Tiene el oxígeno que respiramos.'),
                      TarjetaInfo(Icons.grass_rounded, 'Suelo', 'Donde crecen las plantas.'),
                      TarjetaInfo(Icons.wb_sunny_rounded, 'Sol', 'Da luz y calor.'),
                      TarjetaInfo(Icons.thermostat_rounded, 'Clima', 'Temperatura y lluvias de cada lugar.'),
                    ]),
                    GrupoTarjetas('Componentes sociales', Color(0xFFFFA726), Icons.groups_rounded, [
                      TarjetaInfo(Icons.festival_rounded, 'Cultura', 'Lo que hacemos y aprendemos en comunidad.'),
                      TarjetaInfo(Icons.storefront_rounded, 'Economía', 'Cómo producimos y compramos.'),
                      TarjetaInfo(Icons.biotech_rounded, 'Ciencia y tecnología', 'Inventos e investigaciones que cambian el entorno.'),
                      TarjetaInfo(Icons.gavel_rounded, 'Política', 'Leyes y acuerdos para cuidar el ambiente.'),
                    ]),
                  ],
                  mensajeFinal: 'Naturaleza y sociedad están unidas: lo que hacemos afecta al medio ambiente.',
                )),
        PasoBio(
            '¿Natural o social?',
            TipoPasoBio.juego,
            't5_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Clasifica',
                  titulo: '¿Qué componente es?',
                  color: _c2,
                  instruccion: 'Arrastra cada elemento a su grupo.',
                  grupos: const [
                    GrupoClasificar('Factor biológico', '🐾', Color(0xFF43A047)),
                    GrupoClasificar('Factor físico', '⛰️', Color(0xFF1E88E5)),
                    GrupoClasificar('Componente social', '🏛️', Color(0xFFFFA726)),
                  ],
                  items: const [
                    ItemClasificar('🦉', 'Búho', 0, 'Es un ser vivo.'),
                    ItemClasificar('🌳', 'Encino', 0, 'Es una planta: un ser vivo.'),
                    ItemClasificar('🌧️', 'Lluvia', 1, 'Es parte del clima.'),
                    ItemClasificar('🪨', 'Suelo', 1, 'Es un factor físico.'),
                    ItemClasificar('☀️', 'Sol', 1, 'Da luz y calor.'),
                    ItemClasificar('📜', 'Ley para proteger bosques', 2, 'Es parte de la política.'),
                    ItemClasificar('🏪', 'Mercado del pueblo', 2, 'Es parte de la economía.'),
                    ItemClasificar('🔬', 'Investigación científica', 2, 'Es ciencia y tecnología.'),
                  ],
                  mensajeFinal: 'Los componentes naturales y sociales interactúan en el medio ambiente.',
                )),
        PasoBio('Un bosque que trabaja', TipoPasoBio.simulacion, 't5_m2_sim', (a) => SimServiciosAmbientales(actividad: a, color: _c2)),
        PasoBio('Laboratorio: la lluvia y las plantas', TipoPasoBio.laboratorio, 't5_m2_lab', (a) => LabLluviaSuelo(actividad: a, color: _c2)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't5_m2_video',
            (a) => video(a,
                clave: 'ecosistemas_1',
                titulo: 'Video: el medio ambiente',
                tema: 'el medio ambiente y sus servicios',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't5_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseRelacionar(const [
                      ('Producción de oxígeno', 'Las plantas lo liberan para que respiremos.'),
                      ('Control de plagas', 'Aves y murciélagos comen insectos de los cultivos.'),
                      ('Abastecimiento de agua', 'Los bosques atrapan la lluvia y llenan ríos.'),
                      ('Materias primas', 'Madera, fibras y frutos que usamos.'),
                    ], color: _c2, instruccion: 'Relaciona cada servicio ambiental con su ejemplo.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué forma el medio ambiente?',
                        opciones: ['Componentes naturales y sociales que interactúan', 'Solo los árboles', 'Solo las ciudades'],
                        correcta: 0,
                        explicacion: 'Naturaleza y sociedad forman el medio ambiente.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué los manglares protegen a la costa?',
                        opciones: ['Frenan el agua y el viento de los huracanes', 'Porque son de colores', 'No la protegen'],
                        correcta: 0,
                        explicacion: 'Moderan el impacto de los fenómenos naturales.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Conoces el medio ambiente y los servicios que nos da la biodiversidad.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Problemas ambientales',
      emoji: '🌡️',
      color: _c3,
      intro: 'Algunas actividades humanas dañan la biodiversidad y nuestra salud. Investiga sus causas y consecuencias.',
      mensajeFinal: '¡Ya sabes analizar los problemas ambientales!',
      pasos: [
        PasoBio(
            'La pérdida de biodiversidad',
            TipoPasoBio.explicacion,
            't5_m3_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Problemas',
                  titulo: 'Actividades humanas y pérdida de biodiversidad',
                  color: _c3,
                  textoZati: 'Cuando la biodiversidad se pierde, se afecta la salud de las personas y el funcionamiento de los ecosistemas. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Causas', Color(0xFFE53935), Icons.warning_rounded, [
                      TarjetaInfo(Icons.forest_rounded, 'Tala de árboles', 'Se destruye el hogar de muchas especies.'),
                      TarjetaInfo(Icons.factory_rounded, 'Contaminación', 'Basura, humo y aguas sucias dañan aire, agua y suelo.'),
                      TarjetaInfo(Icons.phishing_rounded, 'Caza y pesca ilegal', 'Se sacan más animales de los que pueden nacer.'),
                      TarjetaInfo(Icons.bug_report_rounded, 'Especies invasoras', 'Seres vivos de otros lugares que desplazan a los de aquí.'),
                      TarjetaInfo(Icons.thermostat_rounded, 'Cambio climático', 'El planeta se calienta por exceso de gases.'),
                    ]),
                    GrupoTarjetas('Consecuencias en la salud', Color(0xFF1E88E5), Icons.health_and_safety_rounded, [
                      TarjetaInfo(Icons.masks_rounded, 'Aire sucio', 'Más tos, asma y enfermedades respiratorias.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Agua contaminada', 'Infecciones del estómago y de la piel.'),
                      TarjetaInfo(Icons.emoji_nature_rounded, 'Menos polinizadores', 'Menos frutas y verduras para comer.'),
                    ]),
                    GrupoTarjetas('En riesgo en México', Color(0xFF7E57C2), Icons.crisis_alert_rounded, [
                      TarjetaInfo(Icons.water_rounded, 'Ajolote', 'Su lago está contaminado.'),
                      TarjetaInfo(Icons.waves_rounded, 'Vaquita marina', 'Muere atrapada en redes.'),
                      TarjetaInfo(Icons.pets_rounded, 'Jaguar', 'Pierde la selva donde vive.'),
                    ]),
                  ],
                  mensajeFinal: 'Las actividades humanas pueden dañar la biodiversidad y nuestra salud.',
                )),
        PasoBio('El efecto invernadero', TipoPasoBio.simulacion, 't5_m3_sim', (a) => SimInvernadero(actividad: a, color: _c3)),
        PasoBio('Laboratorio: investiga tu comunidad', TipoPasoBio.laboratorio, 't5_m3_lab', (a) => LabComunidad(actividad: a, color: _c3)),
        PasoBio('Causa y consecuencia', TipoPasoBio.juego, 't5_m3_juego', (a) => JuegoCausaConsecuencia(actividad: a, color: _c3)),
        PasoBio(
            'Limpia el río',
            TipoPasoBio.juego,
            't5_m3_rio',
            (a) => atrapar(
                  a,
                  titulo: 'Limpia el río',
                  instrucciones: 'Mueve la red. Atrapa la basura que cae al río y deja pasar a los animales y plantas.',
                  color: _c3,
                  recolector: '🗑️',
                  cosas: const [
                    CosaQueCae('🥤', true),
                    CosaQueCae('🛍️', true),
                    CosaQueCae('🥫', true),
                    CosaQueCae('🍾', true),
                    CosaQueCae('🧴', true),
                    CosaQueCae('🐟', false, mensaje: '¡Ese pez vive en el río! Déjalo nadar.'),
                    CosaQueCae('🐢', false, mensaje: '¡La tortuga es parte del ecosistema!'),
                    CosaQueCae('🐸', false, mensaje: 'Deja a la rana en su hogar.'),
                    CosaQueCae('🍃', false, mensaje: 'Las hojas se descomponen y son parte del ecosistema.'),
                  ],
                  mensajeFinal: '¡El río está más limpio!',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't5_m3_video',
            (a) => video(a,
                clave: 'ecosistemas_2',
                titulo: 'Video: problemas ambientales',
                tema: 'los problemas ambientales y el cambio climático',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't5_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('Efecto invernadero', 'Proceso natural que mantiene la Tierra tibia.'),
                      ('Cambio climático', 'Calentamiento del planeta por exceso de gases.'),
                      ('Especie invasora', 'Ser vivo de otro lugar que desplaza a los nativos.'),
                      ('Salud ambiental', 'Agua, aire y suelo limpios para vivir bien.'),
                    ], color: _c3, instruccion: 'Relaciona cada palabra con su significado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿El efecto invernadero es malo?',
                        opciones: ['No: es natural y permite la vida; el problema es su exceso', 'Sí, siempre', 'No existe'],
                        correcta: 0,
                        explicacion: 'Sin él la Tierra estaría a −18 °C.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué aumenta los gases de efecto invernadero?',
                        opciones: ['Quemar combustibles y talar bosques', 'Plantar árboles', 'Caminar a la escuela'],
                        correcta: 0,
                        explicacion: 'Autos, fábricas, quema de basura y tala liberan gases.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Sabes analizar problemas ambientales, sus causas y consecuencias.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 4',
      subtitulo: 'Cuidamos nuestro planeta',
      emoji: '♻️',
      color: _c4,
      intro: 'Es hora de actuar: descubre cómo se cuida la biodiversidad en México y practica un estilo de vida sustentable.',
      mensajeFinal: '¡Eres Protector de la Biodiversidad!',
      pasos: [
        PasoBio(
            '¿Cómo cuidamos la biodiversidad?',
            TipoPasoBio.explicacion,
            't5_m4_exp',
            (a) => tarjetas(
                  a,
                  seccion: '1. Acciones',
                  titulo: 'Cuidar la biodiversidad',
                  color: _c4,
                  textoZati:
                      'En México hay estrategias nacionales y prácticas locales para cuidar la biodiversidad. Y tú puedes ayudar con el consumo responsable. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Estrategias nacionales', Color(0xFF1E88E5), Icons.account_balance_rounded, [
                      TarjetaInfo(
                          Icons.shield_rounded, 'Áreas naturales protegidas', 'Lugares cuidados por ley, como la Reserva de la Mariposa Monarca o Sian Ka’an.'),
                      TarjetaInfo(Icons.event_busy_rounded, 'Vedas', 'Temporadas en que no se puede pescar o cazar una especie para que se recupere.'),
                      TarjetaInfo(Icons.park_rounded, 'Reforestación', 'Plantar árboles nativos donde se perdieron.'),
                    ]),
                    GrupoTarjetas('Prácticas locales', Color(0xFF43A047), Icons.home_rounded, [
                      TarjetaInfo(Icons.grass_rounded, 'Milpa', 'Maíz, frijol y calabaza juntos cuidan el suelo.'),
                      TarjetaInfo(Icons.water_rounded, 'Chinampas', 'Huertos sobre el agua de Xochimilco, hogar del ajolote.'),
                      TarjetaInfo(Icons.yard_rounded, 'Huertos escolares', 'Cultivar y atraer polinizadores en la escuela.'),
                    ]),
                    GrupoTarjetas('Consumo responsable', Color(0xFFFFA726), Icons.shopping_bag_rounded, [
                      TarjetaInfo(Icons.block_rounded, 'Rechazar', 'Decir no a lo que no necesitas, como popotes.'),
                      TarjetaInfo(Icons.trending_down_rounded, 'Reducir', 'Usar menos agua, energía y plástico.'),
                      TarjetaInfo(Icons.autorenew_rounded, 'Reutilizar', 'Dar otro uso a frascos, cajas y ropa.'),
                      TarjetaInfo(Icons.recycling_rounded, 'Reciclar', 'Separar para que los materiales se vuelvan a usar.'),
                    ]),
                  ],
                  mensajeFinal: 'Cuidar la naturaleza es cuidar el bienestar común.',
                )),
        PasoBio('Mi casa sustentable', TipoPasoBio.simulacion, 't5_m4_sim', (a) => CasaSustentable(actividad: a, color: _c4)),
        PasoBio('Laboratorio: mi huella de consumo', TipoPasoBio.laboratorio, 't5_m4_lab', (a) => LabHuella(actividad: a, color: _c4)),
        PasoBio(
            'Separa los residuos',
            TipoPasoBio.juego,
            't5_m4_clas',
            (a) => clasificar(
                  a,
                  seccion: '2. Residuos',
                  titulo: 'Separa los residuos',
                  color: _c4,
                  instruccion: 'Arrastra cada residuo al bote correcto.',
                  grupos: const [
                    GrupoClasificar('Orgánicos', '🍌', Color(0xFF43A047)),
                    GrupoClasificar('Reciclables', '♻️', Color(0xFF1E88E5)),
                    GrupoClasificar('No reciclables', '🗑️', Color(0xFF757575)),
                  ],
                  items: const [
                    ItemClasificar('🍌', 'Cáscara de plátano', 0, 'Sirve para hacer composta.'),
                    ItemClasificar('🥚', 'Cascarón de huevo', 0, 'Es orgánico.'),
                    ItemClasificar('🍂', 'Hojas secas', 0, 'Se convierten en abono.'),
                    ItemClasificar('🧴', 'Botella de plástico', 1, 'Se puede reciclar.'),
                    ItemClasificar('📰', 'Periódico', 1, 'El papel se recicla.'),
                    ItemClasificar('🥫', 'Lata de aluminio', 1, 'El aluminio se recicla muchas veces.'),
                    ItemClasificar('🧻', 'Papel de baño usado', 2, 'No se puede reciclar.'),
                    ItemClasificar('🍬', 'Envoltura de dulce', 2, 'Casi nunca se recicla: ¡mejor reducirla!'),
                  ],
                  mensajeFinal: 'Separar residuos es una forma de consumo responsable.',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't5_m4_video',
            (a) => video(a,
                clave: 'ecosistemas_4',
                titulo: 'Video: vida sustentable',
                tema: 'cómo cuidar el planeta con el consumo responsable',
                siguiente: '¡Último reto!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't5_m4_mini',
            (a) => miniMision(
                  a,
                  color: _c4,
                  fases: [
                    faseAcciones(
                        'Practica el consumo responsable',
                        'Toca las acciones que favorecen un estilo de vida sustentable y presiona “Comprobar”.',
                        const [
                          Accion(Icons.shopping_bag_rounded, 'Llevar bolsa de tela al mercado', true, 'Reduce el plástico.'),
                          Accion(Icons.water_drop_rounded, 'Cerrar la llave al enjabonarse', true, 'Ahorra agua.'),
                          Accion(Icons.lightbulb_rounded, 'Apagar la luz al salir', true, 'Ahorra energía.'),
                          Accion(Icons.compost_rounded, 'Hacer composta con restos de comida', true, 'Abono para plantas y menos basura.'),
                          Accion(Icons.local_drink_rounded, 'Comprar agua en botella cada día', false, 'Genera mucha basura: mejor un termo.'),
                          Accion(Icons.local_fire_department_rounded, 'Quemar la basura en el patio', false, 'El humo daña la salud.'),
                          Accion(Icons.devices_rounded, 'Cambiar de celular cada año aunque funcione', false, 'Genera residuos y gasta recursos.'),
                        ],
                        color: _c4),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué es un área natural protegida?',
                        opciones: ['Un lugar cuidado por ley para conservar la biodiversidad', 'Un parque de diversiones', 'Una ciudad nueva'],
                        correcta: 0,
                        explicacion: 'Como la Reserva de la Mariposa Monarca.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Por qué cuidar el ambiente ayuda al bienestar común?',
                        opciones: ['Porque todos necesitamos aire, agua y alimentos sanos', 'No ayuda', 'Solo ayuda a los animales'],
                        correcta: 0,
                        explicacion: 'Una relación armónica con el ambiente nos beneficia a todos.',
                      ),
                    ], color: _c4),
                  ],
                  mensajeFinal: 'Sabes proponer y practicar acciones de consumo responsable.',
                )),
        PasoBio(
            'Reto final: comunidad sustentable', TipoPasoBio.reto, 't5_m4_reto', (a) => RetoComunidadSustentable(actividad: a, color: const Color(0xFF5E35B1))),
      ],
    ),
  ],
);
