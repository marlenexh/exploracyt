import 'package:flutter/material.dart';

import '../fondos_bio.dart';
import '../../minijuegos/minijuegos.dart' show juegoEscanerNutricional;
import 'aventura_cuidado.dart';
import 'chef_cocina.dart';
import 'fabrica.dart';
import 'ilustraciones.dart';
import 'jarra_tesoro.dart';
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
                    'Si comes muchos dulces y pocas verduras, te faltan vitaminas y te sobra azúcar. ¡El equilibrio es la clave!',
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
        PasoBio(
            '¿Dónde están los nutrientes?',
            TipoPasoBio.explicacion,
            't3_m1_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '2. ¿Dónde están?',
                  titulo: '¿Dónde están los nutrientes?',
                  color: _c1,
                  textoZati: 'Cada alimento tiene más de un nutriente, pero en algunos abunda uno en especial. Toca cada tarjeta para conocerlos.',
                  grupos: const [
                    GrupoTarjetas('Nos dan energía', Color(0xFFFFA726), Icons.bolt_rounded, [
                      TarjetaInfo(Icons.bakery_dining_rounded, 'Tortilla y pan', 'Tienen carbohidratos que te dan energía para jugar y estudiar.'),
                      TarjetaInfo(Icons.rice_bowl_rounded, 'Arroz y avena', 'Son cereales. Los integrales dan energía por más tiempo.'),
                      TarjetaInfo(Icons.spa_rounded, 'Aguacate y nueces', 'Tienen grasas buenas. Con un poco basta.'),
                    ]),
                    GrupoTarjetas('Nos ayudan a crecer', Color(0xFFE57373), Icons.fitness_center_rounded, [
                      TarjetaInfo(Icons.egg_rounded, 'Huevo, pollo y pescado', 'Tienen proteínas para formar músculos y reparar el cuerpo.'),
                      TarjetaInfo(Icons.grain_rounded, 'Frijoles y lentejas', 'Son leguminosas: ¡proteína vegetal muy nutritiva!'),
                      TarjetaInfo(Icons.local_drink_rounded, 'Leche y queso', 'Tienen proteínas y calcio para huesos y dientes fuertes.'),
                    ]),
                    GrupoTarjetas('Nos protegen', Color(0xFFAB47BC), Icons.shield_rounded, [
                      TarjetaInfo(Icons.eco_rounded, 'Verduras', 'Brócoli, espinaca, zanahoria: llenas de vitaminas y fibra.'),
                      TarjetaInfo(Icons.apple, 'Frutas', 'Naranja, guayaba, mango: tienen vitamina C para tus defensas.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Agua simple', 'Hidrata cada célula. Tómala en lugar de refresco.'),
                    ]),
                  ],
                  mensajeFinal: '¡Para tener todos los nutrientes hay que comer de todo un poco!',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't3_m1_video',
            (a) => video(a,
                clave: 'alimentacion_1',
                titulo: 'Video: los nutrientes',
                tema: 'qué son los nutrientes y para qué sirven',
                siguiente: '¡A clasificar alimentos!')),
        PasoBio(
            'Clasifica los alimentos',
            TipoPasoBio.laboratorio,
            't3_m1_clas',
            (a) => clasificar(
                  a,
                  seccion: '3. Clasifica',
                  titulo: '¿Qué te da cada alimento?',
                  color: _c1,
                  instruccion: 'Arrastra cada alimento al grupo del trabajo que más hace en tu cuerpo.',
                  grupos: const [
                    GrupoClasificar('Energía', '⚡', Color(0xFFFFA726)),
                    GrupoClasificar('Crecer', '💪', Color(0xFFE57373)),
                    GrupoClasificar('Proteger', '🛡️', Color(0xFFAB47BC)),
                  ],
                  items: const [
                    ItemClasificar('🫓', 'Tortilla', 0, 'La tortilla tiene carbohidratos: energía.'),
                    ItemClasificar('🍚', 'Arroz', 0, 'El arroz es un cereal que da energía.'),
                    ItemClasificar('🥔', 'Papa', 0, 'La papa tiene carbohidratos.'),
                    ItemClasificar('🥚', 'Huevo', 1, 'El huevo tiene proteínas para crecer.'),
                    ItemClasificar('🫘', 'Frijoles', 1, 'Los frijoles tienen proteína vegetal.'),
                    ItemClasificar('🐟', 'Pescado', 1, 'El pescado tiene proteínas.'),
                    ItemClasificar('🥕', 'Zanahoria', 2, 'La zanahoria tiene vitamina A para tus ojos.'),
                    ItemClasificar('🍊', 'Naranja', 2, 'La naranja tiene vitamina C para tus defensas.'),
                    ItemClasificar('🥦', 'Brócoli', 2, 'El brócoli tiene vitaminas y minerales.'),
                  ],
                  mensajeFinal: 'Cada alimento hace un trabajo especial. ¡Combínalos!',
                )),
        PasoBio('Laboratorio: el escáner nutricional', TipoPasoBio.laboratorio, 't3_m1_lab', (a) => juegoEscanerNutricional(a, color: _c1)),
        PasoBio(
            'Atrapa lo nutritivo',
            TipoPasoBio.juego,
            't3_m1_juego',
            (a) => atrapar(
                  a,
                  titulo: 'Atrapa lo nutritivo',
                  instrucciones: 'Mueve la canasta con tu dedo. Atrapa los alimentos nutritivos y deja caer la comida chatarra.',
                  color: _c1,
                  recolector: '🧺',
                  cosas: const [
                    CosaQueCae('🍎', true),
                    CosaQueCae('🥦', true),
                    CosaQueCae('🥕', true),
                    CosaQueCae('🫘', true),
                    CosaQueCae('🥚', true),
                    CosaQueCae('🌽', true),
                    CosaQueCae('🍌', true),
                    CosaQueCae('🍭', false, mensaje: 'Los dulces tienen mucha azúcar y casi nada de nutrientes.'),
                    CosaQueCae('🍟', false, mensaje: 'Las papas fritas tienen mucha grasa y sal.'),
                    CosaQueCae('🥤', false, mensaje: 'Un refresco tiene muchísima azúcar. Mejor agua.'),
                    CosaQueCae('🍩', false, mensaje: 'La dona tiene azúcar y grasa: solo de vez en cuando.'),
                  ],
                  mensajeFinal: '¡Tu canasta está llena de nutrientes!',
                )),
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
      subtitulo: 'La alimentación equilibrada',
      emoji: '🍽️',
      color: _c2,
      intro: '¿Cómo saber si un platillo es equilibrado? ¡El Plato del Bien Comer nos ayuda!',
      mensajeFinal: '¡Ya sabes armar un plato equilibrado!',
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
                    'El Plato del Bien Comer es una guía que divide los alimentos en grupos. Una comida equilibrada tiene alimentos de todos los grupos.',
                    'Una alimentación correcta es completa (de todos los grupos), equilibrada (en buenas proporciones), suficiente, variada, higiénica y adecuada a tu edad.',
                    'La parte más grande es la de verduras y frutas: deben estar en cada comida. Combina cereales con leguminosas, y come poco de origen animal.',
                    'Un taco de frijoles con tortilla de maíz, nopales y agua de jamaica sin azúcar… ¡es un plato equilibrado muy mexicano!',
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
                    Parte('cereales', 'Cereales', '(suficientes)', '🌽', Color(0xFFFFA726), 'Maíz, arroz, avena y trigo. Prefiere los integrales.'),
                  ],
                  resaltar: const {
                    2: {'verduras', 'leguminosas', 'cereales'},
                  },
                  mensajeFinal: '¡Conociste el Plato del Bien Comer! Ahora arma el tuyo.',
                )),
        PasoBio('La Jarra del Buen Beber', TipoPasoBio.explicacion, 't3_m2_jarra', (a) => PantallaJarraBuenBeber(actividad: a, color: _c2)),
        PasoBio('Arma tu plato', TipoPasoBio.simulacion, 't3_m2_plato', (a) => SimArmaPlato(actividad: a)),
        PasoBio('Búsqueda del tesoro', TipoPasoBio.juego, 't3_m2_clas', (a) => BusquedaTesoro(actividad: a, color: _c2)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't3_m2_video',
            (a) => video(a,
                clave: 'alimentacion_2',
                titulo: 'Video: el Plato del Bien Comer',
                tema: 'cómo es una alimentación equilibrada',
                siguiente: '¡A jugar memorama!')),
        PasoBio(
            'Memorama del plato',
            TipoPasoBio.juego,
            't3_m2_mem',
            (a) => memorama(
                  a,
                  titulo: 'Memorama del plato',
                  color: _c2,
                  instruccion: 'Encuentra cada alimento con su grupo del Plato del Bien Comer.',
                  pares: const [
                    ('🥕', 'Zanahoria', 'Verduras y frutas'),
                    ('🌽', 'Elote', 'Cereales'),
                    ('🫘', 'Frijol', 'Leguminosas'),
                    ('🐟', 'Pescado', 'Origen animal'),
                    ('🍌', 'Plátano', 'Fruta'),
                    ('💧', 'Agua simple', 'La mejor bebida'),
                  ],
                  mensajeFinal: '¡Memoria de chef!',
                )),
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
                          'cereales': 'Cereales',
                          'leguminosas': 'Leguminosas',
                          'origen_animal': 'Origen animal',
                        },
                        color: _c2,
                        instruccion: 'Nombra cada grupo del Plato del Bien Comer.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué grupo debe ocupar la parte más grande de tu plato?',
                        opciones: ['Origen animal', 'Verduras y frutas', 'Dulces'],
                        correcta: 1,
                        explicacion: 'Las verduras y frutas deben estar en cada comida y en mayor cantidad.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Cuál de estos desayunos es más equilibrado?',
                        opciones: ['Refresco y galletas', 'Huevo con frijoles, tortilla, fruta y agua', 'Solo un pan dulce'],
                        correcta: 1,
                        explicacion: 'Tiene alimentos de todos los grupos y agua simple.',
                      ),
                    ], color: _c2),
                  ],
                  mensajeFinal: 'Sabes cómo es un plato equilibrado.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 3',
      subtitulo: 'Hábitos saludables',
      emoji: '💪',
      color: _c3,
      intro: 'Además de comer bien, hay hábitos que cuidan tu salud. ¡Investiga cuánta azúcar tienen las bebidas!',
      mensajeFinal: '¡Conoces los hábitos que favorecen tu salud!',
      pasos: [
        PasoBio(
            'Hábitos que nos cuidan',
            TipoPasoBio.explicacion,
            't3_m3_tarj',
            (a) => tarjetas(
                  a,
                  seccion: '1. Hábitos',
                  titulo: 'Hábitos que favorecen la salud',
                  color: _c3,
                  textoZati:
                      'Un hábito es algo que haces todos los días. Los buenos hábitos te ayudan a crecer sano; otros ponen en riesgo tu salud. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('Hábitos saludables', _c2, Icons.thumb_up_rounded, [
                      TarjetaInfo(Icons.free_breakfast_rounded, 'Desayunar', 'Te da energía para empezar el día y poner atención en clase.'),
                      TarjetaInfo(Icons.water_drop_rounded, 'Tomar agua simple', 'Unos 6 a 8 vasos al día mantienen tu cuerpo hidratado.'),
                      TarjetaInfo(Icons.directions_run_rounded, 'Hacer ejercicio', 'Al menos una hora de juego activo al día fortalece tu corazón.'),
                      TarjetaInfo(Icons.bedtime_rounded, 'Dormir de 9 a 11 horas', 'Mientras duermes tu cuerpo crece y se repara.'),
                      TarjetaInfo(Icons.clean_hands_rounded, 'Lavarse las manos', 'Antes de comer y después de ir al baño, para evitar infecciones.'),
                    ]),
                    GrupoTarjetas('Hábitos de riesgo', Color(0xFFE53935), Icons.warning_rounded, [
                      TarjetaInfo(Icons.local_drink_rounded, 'Tomar refrescos', 'Tienen mucha azúcar; pueden causar caries, sobrepeso y diabetes.'),
                      TarjetaInfo(Icons.fastfood_rounded, 'Comer chatarra seguido', 'Tiene mucha sal, grasa y azúcar, y pocos nutrientes.'),
                      TarjetaInfo(Icons.tv_rounded, 'Muchas horas de pantalla', 'Pasar mucho tiempo sentado debilita tus músculos.'),
                      TarjetaInfo(Icons.no_meals_rounded, 'Saltarse comidas', 'Te quedas sin energía y luego comes de más.'),
                    ]),
                  ],
                  mensajeFinal: '¡Los buenos hábitos se construyen poco a poco, todos los días!',
                )),
        PasoBio('Laboratorio: ¿cuánta azúcar?', TipoPasoBio.laboratorio, 't3_m3_lab', (a) => LabAzucar(actividad: a)),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            't3_m3_video',
            (a) => video(a,
                clave: 'alimentacion_3',
                titulo: 'Video: hábitos saludables',
                tema: 'los hábitos que favorecen la salud',
                siguiente: '¡Organiza un día saludable!')),
        PasoBio('Elige tu aventura: cuida a Nutri', TipoPasoBio.juego, 't3_m3_ord', (a) => AventuraCuidado(actividad: a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            't3_m3_mini',
            (a) => miniMision(
                  a,
                  color: _c3,
                  fases: [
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
                        ],
                        color: _c3),
                    FaseMini(
                      'Lee cada frase, mira su imagen y elige: ¿verdadero o falso?',
                      (fin) => FaseVerdaderoFalso(
                        color: _c3,
                        onCompleto: fin,
                        afirmaciones: const [
                          AfirmacionVF('El agua simple es la mejor bebida para tu cuerpo.', true, 'Hidrata sin azúcar.', '💧🥛'),
                          AfirmacionVF(
                              'Comer mucha azúcar todos los días no hace daño.', false, 'El exceso de azúcar causa caries, sobrepeso y diabetes.', '🍭🦷'),
                          AfirmacionVF('Dormir de 9 a 11 horas te ayuda a crecer.', true, 'Mientras duermes tu cuerpo crece y se repara.', '🛌🌙'),
                          AfirmacionVF('Saltarse el desayuno te da más energía.', false, 'Sin desayuno te quedas sin energía para aprender.', '🍳⏰'),
                          AfirmacionVF('Moverte una hora al día fortalece tu corazón.', true, 'El juego activo fortalece corazón y músculos.', '⚽❤️'),
                          AfirmacionVF('Lavarte las manos antes de comer evita enfermedades.', true, 'Así los microbios no llegan a tu comida.', '🧼🖐️'),
                        ],
                      ),
                    ),
                  ],
                  mensajeFinal: 'Sabes elegir hábitos que favorecen tu salud.',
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
