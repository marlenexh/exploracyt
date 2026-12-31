import '../../../data/fuentes_libros.dart';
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
  fuente: fuentesBio[5],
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
    'ecosistemas_1': 'assets/videos/ecosistemas_medio_ambiente.mp4',
    'ecosistemas_2': 'assets/videos/ecosistemas_problemas.mp4',
    'ecosistemas_3': 'assets/videos/ecosistemas_biodiversidad.mp4',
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
                      'La biodiversidad es la variedad de seres vivos que hay en un lugar: animales, plantas, hongos, bacterias y protozoarios, junto con los ecosistemas donde viven. Un ecosistema tiene seres vivos y cosas sin vida, como agua, aire, rocas y suelo, en equilibrio. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Variedad de ecosistemas', _c1, Icons.public_rounded, [
                      TarjetaInfo(Icons.park_rounded, 'Selva', 'Caliente y húmeda: la que tiene más especies.'),
                      TarjetaInfo(Icons.forest_rounded, 'Bosque', 'Pinos y encinos en las montañas.'),
                      TarjetaInfo(Icons.wb_sunny_rounded, 'Desierto', 'Seco, con cactus y animales que aguantan el calor.'),
                      TarjetaInfo(Icons.grass_rounded, 'Matorral', 'Plantas bajitas en lugares secos donde llueve poco.'),
                      TarjetaInfo(Icons.waves_rounded, 'Mar y arrecifes', 'Corales, peces de colores y tortugas.'),
                      TarjetaInfo(Icons.water_rounded, 'Manglares', 'Árboles en la costa que protegen de los huracanes.'),
                    ]),
                    GrupoTarjetas('Variedad de seres vivos', Color(0xFF7E57C2), Icons.diversity_3_rounded, [
                      TarjetaInfo(Icons.pets_rounded, 'Animales', 'Desde insectos hasta ballenas.'),
                      TarjetaInfo(Icons.local_florist_rounded, 'Plantas', 'Árboles, hierbas, cactus y algas verdes.'),
                      TarjetaInfo(Icons.grass_rounded, 'Hongos',
                          'Setas, huitlacoche, levaduras y mohos. No son plantas ni animales: descomponen hojas y restos y los regresan al suelo.'),
                      TarjetaInfo(
                          Icons.bubble_chart_rounded, 'Bacterias', 'Diminutas, de una sola célula y sin núcleo: viven en el suelo, el agua y hasta en ti.'),
                      TarjetaInfo(
                          Icons.blur_on_rounded, 'Protozoarios', 'De una sola célula, como la amiba. Unos ayudan al ecosistema y otros causan enfermedades.'),
                      TarjetaInfo(Icons.travel_explore_rounded, 'Microorganismos',
                          'Seres que solo se ven con microscopio: bacterias, protozoarios, algas y hongos diminutos.'),
                    ]),
                  ],
                  mensajeFinal: '¡La biodiversidad está en todas partes!',
                )),
        PasoBio('Laboratorio: México megadiverso', TipoPasoBio.laboratorio, 't5_m1_lab', (a) => LabMegadiverso(actividad: a, color: _c1)),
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
                      ('Ecosistema', 'Seres vivos y cosas sin vida, como agua y suelo, que conviven en equilibrio.'),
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
      subtitulo: 'El ambiente y sus problemas',
      emoji: '🌳',
      color: _c2,
      intro: 'El ambiente nos da agua, aire y alimento, pero tiene problemas. ¡Investígalos!',
      mensajeFinal: '¡Entiendes cómo nos ayuda el ambiente y qué lo daña!',
      pasos: [
        PasoBio('Un bosque que trabaja', TipoPasoBio.simulacion, 't5_m2_sim', (a) => SimServiciosAmbientales(actividad: a, color: _c2)),
        PasoBio('El efecto invernadero', TipoPasoBio.simulacion, 't5_m3_sim', (a) => SimInvernadero(actividad: a, color: _c3)),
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
                    faseRelacionar(const [
                      ('Efecto invernadero', 'Proceso natural que mantiene la Tierra tibia.'),
                      ('Cambio climático', 'Calentamiento del planeta por exceso de gases.'),
                      ('Especie invasora', 'Ser vivo de otro lugar que desplaza a los nativos.'),
                      ('Lluvia ácida', 'Lluvia mezclada con el humo de fábricas y autos; daña plantas y ríos.'),
                      ('Salud ambiental', 'Agua, aire y suelo limpios para vivir bien.'),
                    ], color: _c3, instruccion: 'Relaciona cada palabra con su significado.'),
                  ],
                  mensajeFinal: 'Conoces el medio ambiente y los servicios que nos da la biodiversidad.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'Cuidamos nuestro planeta',
      emoji: '🏆',
      color: _c4,
      intro:
          'Es hora de actuar. En México hay Áreas Naturales Protegidas, viveros y reforestación, y cada comunidad tiene sus propias formas de cuidar la naturaleza. ¡Practica un estilo de vida sustentable!',
      mensajeFinal: '¡Eres Protector de la Biodiversidad!',
      pasos: [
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
            't5_m1_video',
            (a) => video(a,
                clave: 'ecosistemas_3',
                titulo: 'Video: la biodiversidad',
                tema: 'la biodiversidad y por qué es importante',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Reto final: comunidad sustentable', TipoPasoBio.reto, 't5_m4_reto', (a) => RetoComunidadSustentable(actividad: a, color: const Color(0xFF5E35B1))),
      ],
    ),
  ],
);
