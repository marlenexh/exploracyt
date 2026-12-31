import '../../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/minijuegos.dart' show juegoEscanerNutricional;
import 'aventura_cuidado.dart';
import 'chef_cocina.dart';
import 'fabrica.dart';
import 'ilustraciones.dart';
import 'motor.dart';
import 'panel_nutrientes.dart';
import 'simulaciones.dart';

/// Tema 3 · Alimentación saludable.

const _c1 = Color(0xFFFF8A00);
const _c2 = Color(0xFF43A047);
const _c3 = Color(0xFF1E88E5);
const _ci = Color(0xFFE53935);

final tema3 = TemaBio(
  numero: 3,
  fuente: fuentesBio[3],
  titulo: 'Alimentación saludable',
  saludo:
      'Lo que comes le da a tu cuerpo la energía para jugar, aprender y crecer. ¡Vamos a descubrir los nutrientes, a armar un plato equilibrado y a elegir hábitos saludables!',
  misionDelTema: 'La cafetería de la escuela necesita un nuevo menú. Conviértete en Chef Científico y ayuda a que todos coman de forma saludable.',
  color: _ci,
  estilo: estiloBio(FondoBio.alimentacion),
  insignia: 'Experto en Alimentación Saludable',
  emojiInsignia: '🥗',
  emojisPanel: const ['🍎', '🥦', '🌽', '🫘', '💧'],
  videos: const {
    'alimentacion_1': 'assets/videos/alimentacion_nutrientes.mp4',
    'alimentacion_2': 'assets/videos/alimentacion_plato.mp4',
    'alimentacion_3': 'assets/videos/alimentacion_habitos.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Los nutrientes',
      emoji: '🍎',
      color: _c1,
      intro: 'Para crear un buen menú primero hay que saber qué nos dan los alimentos. ¡Conoce los nutrientes!',
      mensajeFinal: '¡Ya conoces los nutrientes y para qué sirven!',
      pasos: [
        PasoBio(
            '¿Qué son los nutrientes?',
            TipoPasoBio.explicacion,
            't3_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Los nutrientes',
                  titulo: '¿Qué son los nutrientes?',
                  color: _c1,
                  il: ilNutrientes,
                  textos: const [
                    'Los nutrientes son las sustancias de los alimentos que tu cuerpo necesita para vivir: carbohidratos, proteínas, grasas, vitaminas, minerales, fibra y agua.',
                    'Cada nutriente tiene un trabajo: unos dan energía, otros ayudan a crecer y reparar el cuerpo, otros te protegen y la fibra ayuda a digerir.',
                    'Al comer, el sistema digestivo separa los nutrientes de los alimentos y la sangre los lleva a todas tus células.',
                  ],
                  izquierda: const [
                    Parte('carbohidratos', 'Carbohidratos', '(dan energía)', '🍞', Color(0xFFFFA726),
                        'Están en tortilla, arroz, pan, papa, camote y avena. Son tu principal fuente de energía.'),
                    Parte('agua', 'Agua', '(hidrata)', '💧', Color(0xFF29B6F6),
                        'Más de la mitad de tu cuerpo es agua. Ayuda a llevar los nutrientes y a regular la temperatura.'),
                    Parte('fibra', 'Fibra', '(ayuda a digerir)', '🌾', Color(0xFF8D6E63),
                        'Está en nopales, frijoles, avena, frutas con cáscara y verduras. Ayuda a tu intestino a trabajar.'),
                    Parte('vitaminas', 'Vitaminas', '(protegen)', '🍎', Color(0xFFAB47BC),
                        'Están en frutas y verduras, como la guayaba y la zanahoria. Fortalecen tus defensas y tu vista.'),
                    Parte('proteinas', 'Proteínas', '(construyen)', '🥚', Color(0xFFE57373),
                        'Están en frijoles, lentejas, huevo, pescado, pollo y leche. Ayudan a crecer y a formar músculos.'),
                    Parte('grasas', 'Grasas', '(energía de reserva)', '🥑', Color(0xFF9CCC65),
                        'Están en aguacate, nueces, pepitas y aceites. Se necesitan en poca cantidad.'),
                    Parte('minerales', 'Minerales', '(huesos y sangre)', '🥛', Color(0xFF90A4AE),
                        'El calcio de la leche y las sardinas fortalece huesos y dientes; el hierro de las espinacas y lentejas ayuda a tu sangre.'),
                  ],
                  resaltar: const {
                    1: {'carbohidratos', 'proteinas', 'vitaminas'},
                    3: {'vitaminas'},
                  },
                  mensajeFinal: '¡Conociste los nutrientes! Ahora descubre dónde se encuentran.',
                  panel: (pestana) => PanelNutrientes(pestana: pestana),
                )),
        PasoBio('Laboratorio: el escáner nutricional', TipoPasoBio.laboratorio, 't3_m1_lab', (a) => juegoEscanerNutricional(a, color: _c1)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't3_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(
                        ilNutrientes,
                        const {
                          'carbohidratos': 'Carbohidratos',
                          'proteinas': 'Proteínas',
                          'grasas': 'Grasas',
                          'vitaminas': 'Vitaminas',
                          'agua': 'Agua',
                        },
                        color: _c1,
                        instruccion: 'Identifica cada nutriente: arrastra su nombre junto a su alimento.'),
                    faseRelacionar(const [
                      ('Carbohidratos', 'Dan la energía principal al cuerpo.'),
                      ('Proteínas', 'Ayudan a crecer y formar músculos.'),
                      ('Vitaminas', 'Protegen al cuerpo de enfermedades.'),
                      ('Agua', 'Hidrata y lleva los nutrientes.'),
                    ], color: _c1, instruccion: 'Relaciona cada nutriente con su función.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Por qué es importante comer alimentos variados?',
                        opciones: ['Porque ningún alimento tiene todos los nutrientes', 'Para gastar más dinero', 'No es importante'],
                        correcta: 0,
                        explicacion: 'Al combinar alimentos obtienes todos los nutrientes.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Conoces los nutrientes, dónde están y para qué sirven.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Alimentación equilibrada y hábitos',
      emoji: '🍽️',
      color: _c2,
      intro: 'Arma un plato equilibrado y elige hábitos que te cuiden.',
      mensajeFinal: '¡Sabes comer bien y cuidarte!',
      pasos: [
        PasoBio(
            'El Plato del Bien Comer',
            TipoPasoBio.explicacion,
            't3_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. El plato',
                  titulo: 'El Plato del Bien Comer',
                  color: _c2,
                  il: ilPlato,
                  textos: const [
                    'El Plato del Bien Comer es una guía que divide los alimentos en tres grupos: verduras y frutas; cereales y tubérculos; y leguminosas y alimentos de origen animal. Una comida equilibrada tiene alimentos de todos los grupos.',
                    'Una alimentación correcta es completa (de todos los grupos), equilibrada (en buenas proporciones), suficiente, variada, higiénica y adecuada a tu edad.',
                    'La parte más grande es la de verduras y frutas: deben estar en cada comida. Combina cereales con leguminosas, y come poco de origen animal.',
                    'Un hábito es algo que haces tantas veces que se vuelve costumbre. A tu edad conviene hacer de 3 a 5 comidas al día (desayuno, almuerzo, comida, merienda y cena), tomar unos 2 litros de agua simple y moverte cada día.',
                    'Comer mucha comida chatarra, con azúcar y grasas, puede causar sobrepeso y enfermedades del corazón. Comer muy poco causa desnutrición: el cuerpo no recibe la energía que necesita para crecer.',
                  ],
                  izquierda: const [
                    Parte('origen_animal', 'Origen animal', '(pocos)', '🥚', Color(0xFFEF5350),
                        'Huevo, pescado, pollo, leche y carne. Se necesita poca cantidad.'),
                    Parte('leguminosas', 'Leguminosas', '(suficientes)', '🫘', Color(0xFFFFCA28),
                        'Frijoles, lentejas, habas y garbanzos. Combínalas con cereales.'),
                  ],
                  derecha: const [
                    Parte(
                        'verduras', 'Verduras y frutas', '(muchas)', '🥦', Color(0xFF66BB6A), 'Comer muchas en cada comida. Dan vitaminas, minerales y fibra.'),
                    Parte('cereales', 'Cereales y tubérculos', '(suficientes)', '🌽', Color(0xFFFFA726),
                        'Maíz, arroz, avena, trigo, papa y camote. Prefiere los integrales.'),
                  ],
                  resaltar: const {
                    2: {'verduras', 'leguminosas', 'cereales'},
                  },
                  mensajeFinal: '¡Conociste el Plato del Bien Comer! Ahora arma el tuyo.',
                )),
        PasoBio('Arma tu plato', TipoPasoBio.simulacion, 't3_m2_plato', (a) => SimArmaPlato(actividad: a)),
        PasoBio('Elige tu aventura: cuida a Nutri', TipoPasoBio.juego, 't3_m3_ord', (a) => AventuraCuidado(actividad: a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't3_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(
                        ilPlato,
                        const {
                          'verduras': 'Verduras y frutas',
                          'cereales': 'Cereales y tubérculos',
                          'leguminosas': 'Leguminosas',
                          'origen_animal': 'Origen animal',
                        },
                        color: _c2,
                        instruccion: 'Nombra cada grupo del Plato del Bien Comer.'),
                    faseAcciones(
                        'Elige hábitos saludables',
                        'Toca los hábitos que favorecen la salud y presiona “Comprobar”.',
                        const [
                          Accion(Icons.water_drop_rounded, 'Llevar agua simple a la escuela', true, 'El agua es la mejor bebida.'),
                          Accion(Icons.directions_bike_rounded, 'Jugar y moverse cada día', true, 'El ejercicio fortalece corazón y músculos.'),
                          Accion(Icons.free_breakfast_rounded, 'Desayunar antes de clases', true, 'Te da energía para aprender.'),
                          Accion(Icons.apple, 'Comer fruta en el recreo', true, 'Es un refrigerio nutritivo.'),
                          Accion(Icons.local_drink_rounded, 'Tomar refresco en cada comida', false, 'Es demasiada azúcar.'),
                          Accion(Icons.phone_android_rounded, 'Jugar con el celular hasta tarde', false, 'Te quita horas de sueño.'),
                          Accion(Icons.cookie_rounded, 'Comer galletas en lugar de comida', false, 'No tienen los nutrientes que necesitas.'),
                          Accion(Icons.no_meals_rounded, 'Saltarse el desayuno', false, 'Te quedas sin energía.'),
                          Accion(Icons.schedule_rounded, 'Hacer de 3 a 5 comidas al día', true, 'Así tu cuerpo tiene energía todo el día.'),
                        ],
                        color: _c3),
                  ],
                  mensajeFinal: 'Sabes cómo es un plato equilibrado.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El menú de la cafetería',
      emoji: '🏆',
      color: Color(0xFF8E24AA),
      intro: '¡Último desafío! Conviértete en Chef Científico: elige ingredientes en el mercado y cocina platos equilibrados para los clientes.',
      mensajeFinal: '¡La cafetería tiene un menú saludable gracias a ti!',
      pasos: [
        PasoBio('Reto: Chef Científico', TipoPasoBio.reto, 't3_int_sit', (a) => ChefCocina(actividad: a)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't3_m3_video',
            (a) => video(a,
                clave: 'alimentacion_3',
                titulo: 'Video: hábitos saludables',
                tema: 'los hábitos que favorecen la salud',
                siguiente: '¡Organiza un día saludable!')),
        PasoBio(
            'Supercerebro de alimentación',
            TipoPasoBio.reto,
            't3_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF8E24AA),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué nutriente es la principal fuente de energía?',
                        opciones: ['Carbohidratos', 'Vitaminas', 'Agua'],
                        correcta: 0,
                        explicacion: 'Tortilla, arroz y pan tienen carbohidratos.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué grupo del plato debes comer en menor cantidad?',
                        opciones: ['Verduras y frutas', 'Origen animal', 'Cereales'],
                        correcta: 1,
                        explicacion: 'Los alimentos de origen animal se comen en poca cantidad.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué significa que una alimentación sea “variada”?',
                        opciones: ['Comer siempre lo mismo', 'Comer distintos alimentos cada día', 'Comer solo lo que más me gusta'],
                        correcta: 1,
                        explicacion: 'Variar los alimentos da todos los nutrientes.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuántas horas debe dormir un niño de tu edad?',
                        opciones: ['De 4 a 5', 'De 9 a 11', 'De 15 a 16'],
                        correcta: 1,
                        explicacion: 'Dormir bien ayuda a crecer y aprender.',
                      ),
                    ], color: const Color(0xFF8E24AA), instruccion: 'Demuestra todo lo que sabes de alimentación.'),
                  ],
                  mensajeFinal: '¡Ya sabes mucho de alimentación saludable!',
                )),
      ],
    ),
  ],
);
