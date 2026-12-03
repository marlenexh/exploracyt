import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'fondos_qui.dart';
import '../biology/temas/aventura_cuidado.dart' show AfirmacionVF, FaseVerdaderoFalso;
import 'q3_aldea.dart';
import 'q3_comun.dart';
import 'q3_estados.dart';
import 'q3_permanentes.dart';
import 'q3_temporales.dart';

/// Química · Tema 3: Todo se transforma (cambios temporales y permanentes).

const _c1 = Color(0xFF00ACC1);
const _c2 = Color(0xFFE53935);
const _c3 = Color(0xFF1E88E5);
const _ci = Color(0xFF00838F);
const _ci4 = Color(0xFF8E24AA);

final quiTema3 = TemaBio(
  numero: 3,
  mundo: 'qui',
  estilo: estiloQui(FondoQui.transforma),
  titulo: 'Todo se transforma',
  saludo:
      'El hielo se derrite, el pan se hornea, el papel se quema… En un cambio temporal cambian la forma y algunas propiedades, pero no la composición. En un cambio permanente se forma un material diferente que ya no regresa. ¡Vamos a descubrirlo!',
  misionDelTema:
      'En la cocina del laboratorio todo está cambiando. Investiga qué cambios son temporales y cuáles son permanentes, sigue el viaje de una gota de agua y ayuda a la aldea con la ciencia.',
  color: _ci,
  insignia: 'Maestro de las Transformaciones',
  emojiInsignia: '🔄',
  emojisPanel: const ['🧊', '🍫', '🥚', '🔥', '💧'],
  videos: const {
    'cambios_1': 'assets/videos/cambios_temporales.mp4',
    'cambios_2': 'assets/videos/cambios_permanentes.mp4',
    'cambios_3': 'assets/videos/cambios_estado.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Cambios temporales',
      emoji: '🧊',
      color: _c1,
      intro: 'Algunos materiales cambian su forma y hasta sus propiedades, pero no su composición: pueden regresar a como estaban. ¡Experimenta!',
      mensajeFinal: '¡Reconoces los cambios temporales!',
      pasos: [
        PasoBio(
            'El chocolate derretido',
            TipoPasoBio.explicacion,
            'q3_m1_sit',
            (a) => HistoriaCotidiana(
                actividad: a,
                titulo: 'El chocolate derretido',
                color: _c1,
                escenas: escenasChocolate,
                mensajeFinal: 'El chocolate se derritió con el calor y se endureció con el frío: sigue siendo chocolate. ¡Es un cambio temporal!')),
        PasoBio('¿Qué es un cambio temporal?', TipoPasoBio.explicacion, 'q3_m1_exp', (a) => ExplicaTemporal(actividad: a, color: _c1)),
        PasoBio('Transformaciones de la materia', TipoPasoBio.laboratorio, 'q3_m1_lab', (a) => LabTransformaciones(actividad: a, color: _c1)),
        PasoBio('¿Por qué es temporal? (3D)', TipoPasoBio.simulacion, 'q3_m1_3d', (a) => Sim3DTemporal(actividad: a, color: _c1)),
        PasoBio('Guardián del frío', TipoPasoBio.juego, 'q3_m1_juego', (a) => juegoGuardianFrio(a, color: _c1)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q3_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    FaseMini(
                      'Lee cada frase, mira su imagen y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c1,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF(
                              'En un cambio temporal, el material sigue siendo el mismo.', true, 'Cambia su forma o estado, pero no su composición.', '🧊💧'),
                          AfirmacionVF('Cuando el chocolate se derrite, se convierte en otro material.', false,
                              'Sigue siendo chocolate: al enfriarse se endurece.', '🍫☀️'),
                          AfirmacionVF('La cera derretida vuelve a ser sólida al enfriarse.', true, 'Por eso se puede moldear en velas.', '🕯️❄️'),
                          AfirmacionVF('Estirar una liga cambia su composición.', false, 'Solo cambia su forma; al soltarla regresa.', '⭕👐'),
                          AfirmacionVF('En un cambio temporal pueden cambiar la forma y algunas propiedades.', true,
                              'Como el hielo, que deja de ser duro al derretirse.', '🧊🔥'),
                          AfirmacionVF('Congelar agua forma un material nuevo.', false, 'El hielo es agua sólida: sigue siendo agua.', '💧🧊'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Identificas los cambios temporales.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Cambios permanentes',
      emoji: '🍳',
      color: _c2,
      intro: 'En un cambio permanente cambian las propiedades y la composición: se forma un material diferente que ya no regresa.',
      mensajeFinal: '¡Reconoces los cambios permanentes!',
      pasos: [
        PasoBio(
            'El desayuno del domingo',
            TipoPasoBio.explicacion,
            'q3_m2_sit',
            (a) => HistoriaCotidiana(
                actividad: a,
                titulo: 'El desayuno del domingo',
                color: _c2,
                escenas: escenasDesayuno,
                mensajeFinal: 'El huevo frito y el pan tostado ya no regresan a como eran: son cambios permanentes.')),
        PasoBio('Señales de un cambio permanente', TipoPasoBio.explicacion, 'q3_m2_senales', (a) => SenalesPermanente(actividad: a, color: _c2)),
        PasoBio('Temporal vs. permanente', TipoPasoBio.simulacion, 'q3_m2_dif', (a) => DiferenciasCambios(actividad: a, color: _c2)),
        PasoBio('Transforma los materiales', TipoPasoBio.laboratorio, 'q3_m2_lab', (a) => labTransformaMateriales(a, color: _c2)),
        PasoBio(
            '¿Temporal o permanente?',
            TipoPasoBio.juego,
            'q3_m2_clas',
            (a) => clasificar(
                  a,
                  seccion: '5. Clasifica',
                  titulo: '¿Temporal o permanente?',
                  color: _c2,
                  instruccion: 'Arrastra cada cambio al grupo correcto.',
                  grupos: const [GrupoClasificar('Temporal', '🔁', Color(0xFF00ACC1)), GrupoClasificar('Permanente', '⛔', Color(0xFFE53935))],
                  items: const [
                    ItemClasificar('🧊', 'Derretir hielo', 0, 'El agua puede volver a congelarse.'),
                    ItemClasificar('📄', 'Doblar una hoja', 0, 'Puedes desdoblarla.'),
                    ItemClasificar('🧂', 'Disolver sal en agua', 0, 'Si se evapora el agua, la sal reaparece.'),
                    ItemClasificar('🫧', 'Inflar un globo', 0, 'Se puede desinflar.'),
                    ItemClasificar('🎂', 'Hornear un pastel', 1, 'La masa no vuelve a ser cruda.'),
                    ItemClasificar('🔥', 'Quemar madera', 1, 'Quedan cenizas y humo.'),
                    ItemClasificar('🍌', 'Plátano que madura', 1, 'No vuelve a estar verde.'),
                    ItemClasificar('🥛', 'Leche que se agria', 1, 'Cambia su olor y sabor.'),
                  ],
                  mensajeFinal: 'Los cambios permanentes forman materiales nuevos.',
                )),
        PasoBio('La banda de los cambios', TipoPasoBio.juego, 'q3_m2_flame', (a) => juegoBandaCambios(a, color: _c2)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q3_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué cambia en un cambio permanente?',
                          opciones: ['Las propiedades y la composición', 'Solo la forma', 'Solo el lugar'],
                          correcta: 0,
                          explicacion: 'Se forma un material diferente.'),
                      PreguntaQuiz(
                          pregunta: 'Mezclas vinagre con bicarbonato y salen burbujas. ¿Qué señal es?',
                          opciones: ['Se produce un gas', 'Cambia de forma', 'Se derrite'],
                          correcta: 0,
                          explicacion: 'Se forma dióxido de carbono (CO₂), un gas nuevo.'),
                      PreguntaQuiz(
                          pregunta: '¿Cuál es un cambio permanente?',
                          opciones: ['Tostar pan', 'Derretir chocolate', 'Estirar una liga'],
                          correcta: 0,
                          explicacion: 'El pan tostado no vuelve a ser pan suave.'),
                      PreguntaQuiz(
                          pregunta: 'Un vaso de vidrio se rompe. ¿Qué cambio tuvo?',
                          opciones: ['Permanente en su forma: sigue siendo vidrio', 'Temporal: se arregla solo', 'Se volvió otro material'],
                          correcta: 0,
                          explicacion: 'Su forma ya no regresa, aunque los pedazos siguen siendo vidrio.'),
                    ], color: _c2, instruccion: 'Responde el test.'),
                  ],
                  mensajeFinal: 'Distingues los cambios temporales de los permanentes.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Los cambios de estado',
      emoji: '💧',
      color: _c3,
      intro: 'El agua viaja por todo el planeta cambiando de estado. ¡Sigue su camino!',
      mensajeFinal: '¡Conoces los cambios de estado!',
      pasos: [
        PasoBio('Los cambios de estado en 3D', TipoPasoBio.explicacion, 'q3_m3_exp', (a) => EstadosCambios3D(actividad: a, color: _c3)),
        PasoBio('El ciclo del agua', TipoPasoBio.simulacion, 'q3_m3_ciclo', (a) => CicloAguaPartes(actividad: a, color: _c3)),
        PasoBio('La temperatura y los °C', TipoPasoBio.laboratorio, 'q3_m3_lab', (a) => LabTemperatura(actividad: a, color: _c3)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'q3_m3_video',
            (a) => video(a,
                clave: 'cambios_3',
                titulo: 'Video: cambios de estado',
                tema: 'fusión, evaporación, condensación y solidificación',
                siguiente: '¡Al viaje de la gota!')),
        PasoBio('El viaje de la gota', TipoPasoBio.juego, 'q3_m3_runner', (a) => juegoViajeGota(a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q3_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    faseRelacionar(const [
                      ('Fusión', 'De sólido a líquido.'),
                      ('Evaporación', 'De líquido a gas.'),
                      ('Condensación', 'De gas a líquido.'),
                      ('Solidificación', 'De líquido a sólido.'),
                    ], color: _c3, instruccion: 'Relaciona cada cambio de estado.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: 'Se forman gotitas por fuera de un vaso con agua fría. ¿Qué cambio de estado es?',
                        opciones: ['Condensación', 'Fusión', 'Evaporación'],
                        correcta: 0,
                        explicacion: 'El vapor del aire se enfría y se vuelve líquido.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué significa °C?',
                        opciones: ['Grados Celsius, para medir la temperatura', 'Centímetros', 'Calorías'],
                        correcta: 0,
                        explicacion: 'En esa escala el agua se congela a 0 °C y hierve a 100 °C.',
                      ),
                      PreguntaQuiz(
                        pregunta: 'En el ciclo del agua, ¿dónde empieza el viaje del agua que se evapora?',
                        opciones: ['En el mar', 'En las nubes', 'Bajo la tierra'],
                        correcta: 0,
                        explicacion: 'El Sol calienta el agua del mar y se evapora.',
                      ),
                    ], color: _c3),
                  ],
                  mensajeFinal: 'Conoces los cambios de estado y el ciclo del agua.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La aldea de los materiales',
      emoji: '🏆',
      color: _ci4,
      intro: '¡Último desafío! Una pequeña aldea necesita reparar y fabricar objetos. Usa todo lo que sabes de los cambios de los materiales.',
      mensajeFinal: '¡La aldea está feliz gracias a la ciencia!',
      pasos: [
        PasoBio('La aldea de los materiales', TipoPasoBio.reto, 'q3_int_aldea', (a) => retoAldea(a, color: _ci4)),
        PasoBio('Laboratorio de mezclas', TipoPasoBio.laboratorio, 'q3_int_mezclas', (a) => labMezclas(a, color: _ci4)),
        PasoBio(
            'Supercerebro de cambios',
            TipoPasoBio.reto,
            'q3_int_quiz',
            (a) => miniMision(
                  a,
                  color: _ci4,
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Cuál es un cambio permanente?',
                          opciones: ['Hornear pan', 'Derretir cera', 'Doblar papel'],
                          correcta: 0,
                          explicacion: 'El pan no vuelve a ser masa.'),
                      PreguntaQuiz(
                          pregunta: '¿Cómo recuperas la sal disuelta en agua?',
                          opciones: ['Evaporando el agua', 'Filtrando', 'Congelando'],
                          correcta: 0,
                          explicacion: 'Al evaporarse el agua, la sal se queda.'),
                      PreguntaQuiz(
                          pregunta: '¿A qué temperatura se congela el agua?',
                          opciones: ['0 °C', '100 °C', '50 °C'],
                          correcta: 0,
                          explicacion: 'Y hierve a 100 °C al nivel del mar.'),
                      PreguntaQuiz(
                          pregunta: 'El agua y el aceite se separan…',
                          opciones: ['Dejándolos reposar: forman capas', 'Con un filtro de papel', 'Evaporando'],
                          correcta: 0,
                          explicacion: 'El aceite sube y queda arriba del agua.'),
                    ], color: _ci4, instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Maestro de las Transformaciones»!',
                )),
      ],
    ),
  ],
);
