import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import 'bloques.dart';
import 'fondos.dart';
import 'ilustraciones_ele.dart';
import 'robot_ele.dart';
import 'sims_vida.dart';

/// Electrónica · Tema 5: Crea tu invento (sistemas automatizados sencillos).

const _c1 = Color(0xFF7C4DFF);
const _c2 = Color(0xFFF39C12);
const _c3 = Color(0xFF2E86DE);
const _ci = Color(0xFF5E35B1);

Widget programa(String a,
        {required String seccion, required String titulo, required Color color, required List<RetoProg> retos, required String mensajeFinal}) =>
    ProgramaBloques(actividad: a, seccion: seccion, titulo: titulo, color: color, retos: retos, mensajeFinal: mensajeFinal);

final retoLampara = RetoProg(
  titulo: 'Lámpara automática',
  instruccion: 'Programa una lámpara que se encienda sola cuando hay poca luz. Elige el valor correcto y presiona “Probar programa”.',
  sensores: const [sensorLuz],
  salidas: const [salidaFoco],
  momentos: const [
    Momento('Mañana', '🌄', {'luz': 85}),
    Momento('Mediodía', '🌞', {'luz': 100}),
    Momento('Nublado', '⛅', {'luz': 60}),
    Momento('Atardecer', '🌇', {'luz': 30}),
    Momento('Noche', '🌙', {'luz': 5}),
  ],
  esperado: (l) => {'foco': l['luz']! < 50},
  logro: 'La lámpara solo gasta energía cuando hace falta. ¡Así funciona el alumbrado público!',
);

final retoVentilador = RetoProg(
  titulo: 'Ventilador inteligente',
  instruccion: 'El ventilador debe encenderse solo cuando hace calor (más de 28 °C). Ojo: ¡elige el sensor correcto!',
  sensores: const [sensorLuz, sensorTemp],
  salidas: const [salidaVentilador],
  momentos: const [
    Momento('Mañana fresca', '🌄', {'luz': 70, 'temp': 18}),
    Momento('Mediodía', '🌞', {'luz': 100, 'temp': 35}),
    Momento('Tarde', '🌤️', {'luz': 80, 'temp': 30}),
    Momento('Noche', '🌙', {'luz': 5, 'temp': 20}),
    Momento('Ola de calor', '🔥', {'luz': 90, 'temp': 42}),
  ],
  esperado: (l) => {'ventilador': l['temp']! > 28},
  logro: 'El sensor de temperatura es la entrada, el programa decide y el ventilador es la salida.',
);

final retoAlarma = RetoProg(
  titulo: 'Alarma del museo',
  instruccion: 'La alarma debe sonar SOLO cuando el sensor detecte movimiento. Elige el sensor, la condición y la salida correctas.',
  sensores: const [sensorLuz, sensorMov],
  salidas: const [salidaFoco, salidaAlarma],
  momentos: const [
    Momento('Sala vacía', '🏛️', {'luz': 10, 'mov': 0}),
    Momento('Pasa alguien', '🦹', {'luz': 10, 'mov': 1}),
    Momento('Todo tranquilo', '😴', {'luz': 15, 'mov': 0}),
    Momento('Una sombra', '👤', {'luz': 5, 'mov': 1}),
  ],
  esperado: (l) => {'alarma': l['mov']! > 0.5},
  logro: '¡Tu alarma protege el museo!',
);

final retoBarrera = RetoProg(
  titulo: 'Barrera del estacionamiento',
  instruccion: 'La barrera debe subir cuando un vehículo esté cerca (a menos de 30 cm del sensor), pero no cuando alguien pasa a lo lejos.',
  sensores: const [sensorTemp, sensorDist],
  salidas: const [salidaBarrera],
  momentos: const [
    Momento('Sin coches', '🅿️', {'temp': 25, 'dist': 200}),
    Momento('Llega un coche', '🚗', {'temp': 25, 'dist': 8}),
    Momento('Persona lejos', '🚶', {'temp': 26, 'dist': 60}),
    Momento('Llega una moto', '🏍️', {'temp': 26, 'dist': 25}),
    Momento('El coche se fue', '💨', {'temp': 25, 'dist': 150}),
  ],
  esperado: (l) => {'barrera': l['dist']! < 30},
  logro: 'El sensor ultrasónico mide la distancia y el programa decide cuándo subir la barrera.',
);

final retoInvernadero = RetoProg(
  titulo: 'Invernadero automático',
  reglas: 2,
  instruccion:
      'Programa DOS reglas: la lámpara debe encender con poca luz (menos de 50 %) y la bomba debe regar cuando la tierra esté seca (humedad menor que 40 %).',
  sensores: const [sensorLuz, sensorHum, sensorTemp],
  salidas: const [salidaFoco, salidaBomba],
  momentos: const [
    Momento('Mañana', '🌄', {'luz': 80, 'hum': 60, 'temp': 20}),
    Momento('Mediodía seco', '🌞', {'luz': 100, 'hum': 25, 'temp': 33}),
    Momento('Tarde nublada', '⛅', {'luz': 30, 'hum': 45, 'temp': 24}),
    Momento('Noche húmeda', '🌙', {'luz': 5, 'hum': 70, 'temp': 16}),
    Momento('Noche seca', '🌌', {'luz': 10, 'hum': 15, 'temp': 18}),
  ],
  esperado: (l) => {'foco': l['luz']! < 50, 'bomba': l['hum']! < 40},
  logro: 'Tu invernadero cuida a las plantas solito: da luz de noche y agua cuando la tierra está seca.',
);

final eleTema5 = TemaBio(
  numero: 5,
  fuente: fuentesEle[5],
  mundo: 'ele',
  estilo: estiloEle(FondoEle.planos),
  titulo: 'Crea tu invento',
  saludo:
      'Ya conoces los componentes, los circuitos, los sensores y los motores. ¡Ahora vas a unirlos para crear inventos que funcionan solos, programándolos con bloques! También construirás tu propio robot y harás música con un zumbador.',
  misionDelTema:
      'La escuela organiza un concurso de inventos. Aprende cómo trabajan los sistemas automáticos, prográmalos con bloques y construye un invernadero que cuide las plantas solo.',
  color: _ci,
  insignia: 'Inventor Electrónico',
  emojiInsignia: '🤖',
  emojisPanel: const ['🧩', '💡', '🚧', '🌱', '🧠'],
  videos: const {
    'inventos_1': 'assets/videos/inventos_sistemas.mp4',
    'inventos_2': 'assets/videos/inventos_bloques.mp4',
    'inventos_3': 'assets/videos/inventos_disena.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'Sistemas automáticos',
      emoji: '🤖',
      color: _c1,
      intro: 'Muchos aparatos hacen su trabajo solos. ¿Cómo lo logran? ¡Descubre los sistemas automáticos!',
      mensajeFinal: '¡Programaste tu primera lámpara automática!',
      pasos: [
        PasoBio(
            'La casa inteligente',
            TipoPasoBio.explicacion,
            'e5_m1_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. Automático',
                  titulo: '¿Qué es un sistema automático?',
                  color: _c1,
                  il: ilCasaInteligente,
                  textos: const [
                    'Un sistema automático hace su trabajo solo, sin que una persona lo encienda o lo apague. Une sensores, un controlador con un programa y actuadores.',
                    'Nos ayudan a ahorrar energía, a estar seguros y a hacer tareas difíciles o repetitivas, como regar las plantas o abrir una puerta.',
                    'El sensor mide (entrada), el controlador sigue un programa con reglas “SI… ENTONCES…” (proceso) y el actuador hace la acción (salida). Muchas veces el controlador es una placa Arduino que se programa con bloques de código.',
                  ],
                  izquierda: const [
                    Parte('foco', 'Luz automática', '(sensor de luz)', '💡', Color(0xFFFFB300), 'SI hay poca luz, ENTONCES enciende el foco.'),
                    Parte('riego', 'Riego automático', '(humedad)', '🚿', Color(0xFF29B6F6), 'SI la tierra está seca, ENTONCES riega.'),
                  ],
                  derecha: const [
                    Parte('ventilador', 'Ventilador', '(temperatura)', '🌀', Color(0xFF00ACC1), 'SI hace calor, ENTONCES enciende el ventilador.'),
                    Parte('puerta', 'Puerta automática', '(movimiento)', '🚪', Color(0xFF6D4C41), 'SI detecta a alguien, ENTONCES abre la puerta.'),
                  ],
                  resaltar: const {
                    1: {'foco', 'riego'},
                    2: {'ventilador', 'puerta'},
                  },
                  mensajeFinal: '¡Ahora conoce las tres partes de todo invento automático!',
                )),
        PasoBio(
            'Lámpara automática',
            TipoPasoBio.simulacion,
            'e5_m1_prog',
            (a) => programa(
                  a,
                  seccion: 'Programa',
                  titulo: 'Lámpara automática',
                  color: _c1,
                  retos: [retoLampara],
                  mensajeFinal: 'Programaste tu primer sistema automático con bloques.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'e5_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(
                        ilCasaInteligente, const {'foco': 'Luz automática', 'ventilador': 'Ventilador', 'puerta': 'Puerta automática', 'riego': 'Riego'},
                        color: _c1, instruccion: 'Identifica cada sistema automático de la casa.'),
                    faseRelacionar(const [
                      ('Entrada', 'El sensor que mide.'),
                      ('Proceso', 'El Arduino con su programa.'),
                      ('Salida', 'El actuador que hace la acción.'),
                      ('Programa', 'Las reglas si… entonces…'),
                    ], color: _c1, instruccion: 'Relaciona cada parte con lo que es.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué hace un sistema automático?',
                        opciones: ['Su trabajo solo, usando sensores y un programa', 'Nada sin una persona', 'Solo da luz'],
                        correcta: 0,
                        explicacion: 'Mide, decide y actúa por sí mismo.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Entiendes cómo funcionan los sistemas automáticos.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'Programa tu invento',
      emoji: '🧩',
      color: _c2,
      intro: 'Programa un ventilador, compón música con el zumbador y construye tu propio robot.',
      mensajeFinal: '¡Programaste tus propios inventos!',
      pasos: [
        PasoBio(
            'Ventilador y alarma',
            TipoPasoBio.simulacion,
            'e5_m2_prog',
            (a) => programa(
                  a,
                  seccion: 'Programa',
                  titulo: 'Inventos con bloques',
                  color: _c2,
                  retos: [retoVentilador, retoAlarma],
                  mensajeFinal: 'Programaste un ventilador inteligente y una alarma.',
                )),
        PasoBio('Música con el zumbador', TipoPasoBio.laboratorio, 'e5_m2_musica', (a) => SimZumbador(actividad: a, color: _c2)),
        PasoBio('Construye tu robot', TipoPasoBio.laboratorio, 'e5_m3_robot', (a) => TallerRobot(actividad: a, color: _c3)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'e5_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseRelacionar(const [
                      ('Bloques morados', 'Leen las entradas (sensores).'),
                      ('Bloques naranjas', 'Controlan: si… entonces…'),
                      ('Bloques azules', 'Mandan las salidas.'),
                      ('Arduino', 'El cerebro que sigue el programa.'),
                    ], color: _c2, instruccion: 'Relaciona cada bloque con lo que hace.'),
                    faseAcciones(
                        'Hábitos de un buen inventor',
                        'Toca las actitudes de un buen inventor y presiona “Comprobar”.',
                        const [
                          Accion(Icons.science_rounded, 'Probar y corregir muchas veces', true, 'Los errores enseñan cómo mejorar.'),
                          Accion(Icons.groups_rounded, 'Trabajar en equipo', true, 'Las ideas de todos hacen mejor el invento.'),
                          Accion(Icons.volunteer_activism_rounded, 'Pensar cómo ayudar a otros', true, 'Los mejores inventos resuelven problemas reales.'),
                          Accion(Icons.recycling_rounded, 'Reutilizar materiales', true, 'Cuidas el planeta y ahorras.'),
                          Accion(Icons.computer_rounded, 'Simular antes de construir', true, 'En la simulación no se quema nada de verdad.'),
                          Accion(Icons.sentiment_very_dissatisfied_rounded, 'Rendirse si falla la primera vez', false,
                              'Casi ningún invento funciona al primer intento.'),
                          Accion(Icons.bolt_rounded, 'Conectar inventos a la corriente de la casa sin ayuda', false, 'Usa pilas y pide ayuda a un adulto.'),
                        ],
                        color: _c3),
                  ],
                  mensajeFinal: 'Sabes programar reglas con bloques.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'El invernadero automático',
      emoji: '🏆',
      color: Color(0xFF00897B),
      intro: '¡Último desafío! Diseña un invernadero que cuide las plantas de la escuela solo.',
      mensajeFinal: '¡Tu invernadero ganó el concurso de inventos!',
      pasos: [
        PasoBio(
            'Diseña el invernadero',
            TipoPasoBio.reto,
            'e5_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'Diseña el invernadero',
                  color: const Color(0xFF00897B),
                  escenas: const [
                    EscenaBio(
                      titulo: 'El problema',
                      narracion: 'En vacaciones nadie riega las plantas de la escuela y en invierno les falta luz.',
                      emojis: '🥀🏫',
                      pregunta: '¿Qué tipo de invento puede ayudar?',
                      opciones: ['Un sistema automático', 'Una linterna', 'Un timbre'],
                      correcta: 0,
                      explicacion: 'Puede regar y dar luz sin que alguien esté ahí.',
                    ),
                    EscenaBio(
                      titulo: 'Las entradas',
                      narracion: 'El invento debe saber si la tierra está seca y si hay poca luz.',
                      emojis: '💧☀️',
                      pregunta: '¿Qué sensores necesita?',
                      opciones: ['Sensor de humedad y sensor de luz', 'Sensor de distancia y botón', 'Solo un motor'],
                      correcta: 0,
                      explicacion: 'Son las entradas del sistema.',
                    ),
                    EscenaBio(
                      titulo: 'Las salidas',
                      narracion: 'El invento debe dar agua y luz a las plantas.',
                      emojis: '🚿💡',
                      pregunta: '¿Qué salidas usa?',
                      opciones: ['Una bomba de agua y una lámpara', 'Un zumbador y un ventilador', 'Una pila y un cable'],
                      correcta: 0,
                      explicacion: 'Son los actuadores del invernadero.',
                    ),
                    EscenaBio(
                      titulo: 'El cerebro',
                      narracion: 'Hay que decidir cuándo regar y cuándo encender la luz.',
                      emojis: '🧠🧩',
                      pregunta: '¿Qué componente decide con un programa?',
                      opciones: ['El Arduino', 'La bomba', 'El sensor de luz'],
                      correcta: 0,
                      explicacion: 'Es el proceso del sistema.',
                    ),
                  ],
                  mensajeFinal: '¡El diseño está listo! Ahora prográmalo.',
                )),
        PasoBio(
            'Programa el invernadero',
            TipoPasoBio.simulacion,
            'e5_int_prog',
            (a) => programa(
                  a,
                  seccion: 'Integradora',
                  titulo: 'Invernadero automático',
                  color: const Color(0xFF00897B),
                  retos: [retoInvernadero],
                  mensajeFinal: 'Integraste sensores, programa y actuadores en un sistema automático completo.',
                )),
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'e5_m3_video',
            (a) => video(a,
                clave: 'inventos_3', titulo: 'Video: diseña tu invento', tema: 'cómo diseñar y probar un invento', siguiente: '¡Último reto de la misión!')),
        PasoBio(
            'Supercerebro de inventos',
            TipoPasoBio.reto,
            'e5_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF00897B),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Cuáles son las tres partes de un sistema automático?',
                        opciones: ['Entrada, proceso y salida', 'Pila, cable y foco', 'Inicio, medio y fin'],
                        correcta: 0,
                        explicacion: 'Sensor, controlador y actuador.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué programa enciende una lámpara de noche?',
                        opciones: ['SI la luz es menor que 50 % ENTONCES encender', 'SI la luz es mayor que 80 % ENTONCES encender', 'Encender siempre'],
                        correcta: 0,
                        explicacion: 'Con poca luz, se enciende.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué componente es una salida de movimiento?',
                        opciones: ['El motor', 'El sensor PIR', 'El botón'],
                        correcta: 0,
                        explicacion: 'El motor produce movimiento.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Para qué sirve probar un invento en la computadora antes de construirlo?',
                        opciones: ['Para probar y corregir sin quemar piezas reales', 'Para gastar más pilas', 'No sirve'],
                        correcta: 0,
                        explicacion: 'Ahorra tiempo, dinero y materiales.',
                      ),
                    ], color: const Color(0xFF00897B), instruccion: 'Demuestra todo lo que sabes de inventos.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Inventor Electrónico»!',
                )),
      ],
    ),
  ],
);
