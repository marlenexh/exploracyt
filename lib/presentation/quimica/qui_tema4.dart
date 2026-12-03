import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../biology/temas/aventura_cuidado.dart' show AfirmacionVF, FaseVerdaderoFalso;
import 'fondos_qui.dart';
import 'q4_coccion.dart';
import 'q4_conservacion.dart';
import 'q4_conservacion_juegos.dart';
import 'q4_detectives.dart';
import 'q4_descomposicion.dart';

/// Química · Tema 4: Cocción y descomposición de los alimentos.

const _c1 = Color(0xFFFB8C00);
const _c2 = Color(0xFF7CB342);
const _c3 = Color(0xFF1E88E5);
const _ci = Color(0xFFE65100);

final quiTema4 = TemaBio(
  numero: 4,
  mundo: 'qui',
  estilo: estiloQui(FondoQui.cocina),
  titulo: 'Cocción y descomposición de los alimentos',
  saludo:
      'En la cocina ocurren muchas transformaciones: cocinamos los alimentos para que sean seguros y sabrosos, y los conservamos para que no se echen a perder. ¡Ponte el mandil de científico!',
  misionDelTema:
      'El comedor de la escuela necesita un Chef Científico que sepa cocinar con seguridad y conservar los alimentos. Investiga el efecto de la temperatura y el tiempo.',
  color: _ci,
  insignia: 'Chef Científico',
  emojiInsignia: '👩‍🍳',
  emojisPanel: const ['🍲', '🍞', '🧊', '🧂', '🦠'],
  videos: const {
    'coccion_1': 'assets/videos/coccion_alimentos.mp4',
    'coccion_2': 'assets/videos/coccion_descomposicion.mp4',
    'coccion_3': 'assets/videos/coccion_conservacion.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'La cocción',
      emoji: '🍲',
      color: _c1,
      intro: '¿Por qué cocinamos los alimentos? ¡El calor y el tiempo los transforman!',
      mensajeFinal: '¡Cocinas con ciencia!',
      pasos: [
        PasoBio('¿Qué sucede al cocinar?', TipoPasoBio.explicacion, 'q4_m1_exp', (a) => ExplicaCoccion(actividad: a, color: _c1)),
        PasoBio('Métodos de cocción', TipoPasoBio.explicacion, 'q4_m1_metodos', (a) => MetodosCoccion(actividad: a, color: _c1)),
        PasoBio('Cambios físicos y químicos', TipoPasoBio.simulacion, 'q4_m1_cambios', (a) => CambiosCoccion(actividad: a, color: _c1)),
        PasoBio('Factores de la cocción', TipoPasoBio.simulacion, 'q4_m1_factores', (a) => FactoresCoccion(actividad: a, color: _c1)),
        PasoBio('Experimentando con el calor', TipoPasoBio.laboratorio, 'q4_m1_lab', (a) => LabCalor(actividad: a, color: _c1)),
        PasoBio('Chef a tiempo', TipoPasoBio.juego, 'q4_m1_juego', (a) => juegoChefTiempo(a, color: _c1)),
        PasoBio('Las estaciones de la cocina', TipoPasoBio.juego, 'q4_m1_estaciones', (a) => juegoEstacionesCocina(a, color: _c1)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'q4_m1_video',
            (a) => video(a,
                clave: 'coccion_1', titulo: 'Video: la cocción', tema: 'cómo el calor transforma los alimentos', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q4_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    FaseMini(
                      'Adivina la palabra de la cocina: toca las letras. ¡No dejes que la olla se desborde!',
                      (fin) => FaseAhorcado(palabras: palabrasCoccion, onCompleto: fin, color: _c1),
                    ),
                    FaseMini(
                      'Lee cada frase y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c1,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF(
                              'Cocinar es aplicar calor a un alimento durante un tiempo.', true, 'Así se transforman su color, textura, olor y sabor.', '🔥🍲'),
                          AfirmacionVF('La temperatura se mide en kilogramos.', false, 'Se mide en grados Celsius (°C) con un termómetro.', '🌡️⚖️'),
                          AfirmacionVF('Derretir mantequilla es un cambio químico.', false, 'Es físico: solo pasa de sólido a líquido.', '🧈🔥'),
                          AfirmacionVF('Al tostar pan se forman sustancias nuevas.', true, 'Cambian su color, olor y sabor: es un cambio químico.', '🍞🔥'),
                          AfirmacionVF(
                              'Cortar los alimentos en trozos chicos hace que se cocinen más rápido.', true, 'El calor llega antes al centro.', '🔪🥔'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Sabes qué pasa al cocinar los alimentos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'La descomposición',
      emoji: '🦠',
      color: _c2,
      intro: '¡Un misterio en la cocina! Unas frutas y un pan cambiaron de apariencia. ¿Qué les pasó?',
      mensajeFinal: '¡Entiendes por qué se descomponen los alimentos y cómo conservarlos!',
      pasos: [
        PasoBio('El misterio de los alimentos', TipoPasoBio.explicacion, 'q4_m2_misterio', (a) => MisterioDescomposicion(actividad: a, color: _c2)),
        PasoBio('¿Qué es la descomposición?', TipoPasoBio.explicacion, 'q4_m2_exp', (a) => MaquinaTiempo(actividad: a, color: _c2)),
        PasoBio('¿Por qué se descomponen?', TipoPasoBio.simulacion, 'q4_m2_porque', (a) => LupaProcesos(actividad: a, color: _c2)),
        PasoBio('Los microorganismos', TipoPasoBio.simulacion, 'q4_m2_micro', (a) => MicroscopioVirtual(actividad: a, color: _c2)),
        PasoBio('Factores de la descomposición', TipoPasoBio.simulacion, 'q4_m2_factores', (a) => FactoresDescomposicion(actividad: a, color: _c2)),
        PasoBio('Cambios físicos y químicos', TipoPasoBio.explicacion, 'q4_m2_cambios', (a) => CambiosDescomposicion(actividad: a, color: _c2)),
        PasoBio('Detectives de los alimentos', TipoPasoBio.juego, 'q4_m2_juego', (a) => juegoDetectives(a, color: _c2)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'q4_m2_video',
            (a) => video(a,
                clave: 'coccion_2',
                titulo: 'Video: la descomposición',
                tema: 'microorganismos, temperatura y tiempo',
                siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q4_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    FaseMini(
                      'Sopa de letras: toca la primera y la última letra de cada palabra escondida.',
                      (fin) => FaseSopaLetras(onCompleto: fin, color: _c2),
                    ),
                    FaseMini(
                      'Lee cada frase y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c2,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF('Todos los alimentos se descomponen a la misma velocidad.', false,
                              'El pescado y la leche se descomponen más rápido que el arroz seco.', '🐟🍚'),
                          AfirmacionVF(
                              'El moho es un microorganismo que puede crecer en el pan.', true, 'Es un hongo que forma manchas verdes o negras.', '🍞🍄'),
                          AfirmacionVF('El frío del refrigerador hace más lenta la descomposición.', true,
                              'Los microorganismos crecen muy despacio con el frío.', '🧊🦠'),
                          AfirmacionVF(
                              'Un pan con moho vuelve a estar fresco si lo tuestas.', false, 'La descomposición es un cambio químico: no regresa.', '🍞🔥'),
                          AfirmacionVF('Madurar y descomponerse es exactamente lo mismo.', false, 'Al madurar la fruta sigue siendo comestible.', '🍌🤢'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Entiendes la descomposición y cómo evitarla.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'La conservación',
      emoji: '🧊',
      color: _c3,
      intro: 'Desde hace miles de años las personas inventan formas de conservar los alimentos. ¡Conócelas!',
      mensajeFinal: '¡Conservas los alimentos como un experto!',
      pasos: [
        PasoBio('¿Qué es la conservación?', TipoPasoBio.explicacion, 'q4_m3_exp', (a) => ComparaConservacion(actividad: a, color: _c3)),
        PasoBio('¿Por qué conservarlos?', TipoPasoBio.simulacion, 'q4_m3_porque', (a) => ComunidadConservacion(actividad: a, color: _c3)),
        PasoBio('Métodos físicos de conservación', TipoPasoBio.explicacion, 'q4_m3_almacen', (a) => AlmacenConservacion(actividad: a, color: _c3)),
        PasoBio('Las cámaras experimentales', TipoPasoBio.laboratorio, 'q4_m3_lab', (a) => labCamaras(a, color: _c3)),
        PasoBio('Técnicas de los pueblos', TipoPasoBio.explicacion, 'q4_m3_culturas', (a) => TecnicasCulturas(actividad: a, color: _c3)),
        PasoBio('La fábrica de conservación', TipoPasoBio.juego, 'q4_m3_juego', (a) => juegoFabricaConservacion(a, color: _c3)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'q4_m3_video',
            (a) =>
                video(a, clave: 'coccion_3', titulo: 'Video: conservar alimentos', tema: 'métodos de conservación', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'q4_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
                    FaseMini(
                      'Crucigrama: elige una pista y escribe la palabra con las letras.',
                      (fin) => FaseCrucigrama(onCompleto: fin, color: _c3),
                    ),
                    FaseMini(
                      'Lee cada frase y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c3,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF(
                              'Conservar un alimento hace que tarde más en echarse a perder.', true, 'Frena a los microorganismos y la oxidación.', '🧊🍓'),
                          AfirmacionVF('Deshidratar es quitarle el agua a un alimento.', true, 'Sin agua los microorganismos no pueden crecer.', '🌞🍇'),
                          AfirmacionVF(
                              'Sin métodos de conservación una comunidad desperdicia menos comida.', false, 'Se echa a perder mucha más comida.', '🗑️🍌'),
                          AfirmacionVF('El chuño de los Andes se hace con heladas y sol.', true, 'Las papas se congelan de noche y se secan de día.', '🥔❄️'),
                          AfirmacionVF('El congelador elimina a todos los microorganismos.', false,
                              'Solo los frena; por eso hay que cocinar bien al descongelar.', '❄️🦠'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Sabes cómo y por qué se conservan los alimentos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El refrigerador descompuesto',
      emoji: '🏆',
      color: Color(0xFF6A1B9A),
      intro: '¡Último desafío! El refrigerador del comedor se descompuso. ¡Salva la comida!',
      mensajeFinal: '¡Salvaste la comida del comedor!',
      pasos: [
        PasoBio(
            'El refrigerador descompuesto',
            TipoPasoBio.reto,
            'q4_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'El refrigerador descompuesto',
                  color: const Color(0xFF6A1B9A),
                  escenas: const [
                    EscenaBio(
                      titulo: 'Sin frío',
                      narracion: 'El refrigerador dejó de enfriar en un día de mucho calor.',
                      emojis: '🧊❌☀️',
                      pregunta: '¿Qué alimento corre más peligro?',
                      opciones: ['La leche y la carne', 'El arroz crudo', 'Los chiles secos'],
                      correcta: 0,
                      explicacion: 'Tienen mucha agua y se descomponen rápido.',
                    ),
                    EscenaBio(
                      titulo: 'La solución',
                      narracion: 'Hay hielo en una hielera.',
                      emojis: '🧊🧺',
                      pregunta: '¿Qué conviene hacer?',
                      opciones: ['Pasar la leche y la carne a la hielera con hielo', 'Dejarlos al sol', 'Taparlos con papel'],
                      correcta: 0,
                      explicacion: 'El frío frena a los microbios.',
                    ),
                    EscenaBio(
                      titulo: 'Las frutas',
                      narracion: 'Sobran muchas manzanas que no se van a comer pronto.',
                      emojis: '🍎🍎',
                      pregunta: '¿Cómo podrían conservarlas mucho tiempo sin refrigerador?',
                      opciones: ['Deshidratarlas en rebanadas', 'Mojarlas todos los días', 'Ponerlas junto a la estufa'],
                      correcta: 0,
                      explicacion: 'Sin agua los microorganismos no crecen.',
                    ),
                    EscenaBio(
                      titulo: 'La comida',
                      narracion: 'Van a preparar pollo para el almuerzo.',
                      emojis: '🍗🔥',
                      pregunta: '¿Cómo debe cocinarse?',
                      opciones: ['Bien cocido, sin partes rosadas', 'Casi crudo', 'Solo calentarlo un segundo'],
                      correcta: 0,
                      explicacion: 'El calor elimina las bacterias.',
                    ),
                  ],
                  mensajeFinal: '¡La comida está a salvo!',
                )),
        PasoBio(
            'Supercerebro de la cocina',
            TipoPasoBio.reto,
            'q4_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF6A1B9A),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                          pregunta: '¿Qué hace que un alimento se descomponga?',
                          opciones: ['Microorganismos como bacterias y hongos', 'La luz de la luna', 'El color del plato'],
                          correcta: 0,
                          explicacion: 'Se alimentan de él.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué acelera la descomposición?',
                          opciones: ['Calor y humedad', 'Frío y sequedad', 'Sal'],
                          correcta: 0,
                          explicacion: 'Los microbios crecen rápido así.'),
                      PreguntaQuiz(
                          pregunta: '¿Qué método usa la cecina?',
                          opciones: ['Salado y secado', 'Congelación', 'Enlatado'],
                          correcta: 0,
                          explicacion: 'La sal le quita el agua.'),
                      PreguntaQuiz(
                          pregunta: '¿La cocción es un cambio…?',
                          opciones: ['Permanente', 'Temporal', 'De estado'],
                          correcta: 0,
                          explicacion: 'El alimento no vuelve a estar crudo.'),
                    ], color: const Color(0xFF6A1B9A), instruccion: 'Demuestra todo lo que sabes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Chef Científico»!',
                )),
      ],
    ),
  ],
);
