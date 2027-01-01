import '../../data/fuentes_libros.dart';
import 'package:flutter/material.dart';

import '../biology/temas/fabrica.dart';
import '../biology/temas/motor.dart';
import '../ciencia/escena.dart';
import 'circuito.dart';
import 'fondos.dart';
import 'ilustraciones_ele.dart';
import 'sims_vida.dart';
import 'taller.dart';

/// Electrónica · Tema 1: Conoce los componentes.

const _c1 = Color(0xFFFF8F00);
const _c2 = Color(0xFFE53935);
const _c3 = Color(0xFF00897B);
const _ci = Color(0xFFEF6C00);

Pieza pz(String id, TipoPieza t, double x, double y, {double ohms = 220, bool editable = false, ColorLed color = ColorLed.rojo, double pot = 0.5}) =>
    Pieza(id, t, Offset(x, y), ohms: ohms, editable: editable, colorLed: color, posicion: pot, escala: 1.45);

Widget taller(String a,
        {required String seccion, required String titulo, required Color color, required List<RetoCircuito> retos, required String mensajeFinal}) =>
    TallerCircuitos(actividad: a, seccion: seccion, titulo: titulo, color: color, retos: retos, mensajeFinal: mensajeFinal);

/// La electrónica en la vida diaria: la electricidad viaja por circuitos
/// dentro de los aparatos.
final ilElectronica = escena(const [
  ObjEscena('rayo', '⚡', 0.5, 0.14, tam: 0.18, anim: Anim.latir),
  ObjEscena('celular', '📱', 0.2, 0.42, tam: 0.15),
  ObjEscena('control', '🎮', 0.8, 0.42, tam: 0.15),
  ObjEscena('circuito', '🔌', 0.5, 0.56, tam: 0.15, anim: Anim.nada),
  ObjEscena('robot', '🤖', 0.22, 0.84, tam: 0.15),
  ObjEscena('compu', '💻', 0.78, 0.84, tam: 0.15),
], fondo: const [
  Color(0xFFFFF3E0),
  Color(0xFFFFE0B2)
], antes: _caminos);

void _caminos(Canvas c, Rect r, double t, double s) {
  final cen = en(r, 0.5, 0.56);
  for (final p in const [Offset(0.5, 0.14), Offset(0.2, 0.42), Offset(0.8, 0.42), Offset(0.22, 0.84), Offset(0.78, 0.84)]) {
    final a = en(r, p.dx, p.dy);
    c.drawLine(
        a,
        cen,
        Paint()
          ..color = const Color(0x66FF8F00)
          ..strokeWidth = 3 * s);
    final f = (t * 0.6 + p.dx + p.dy) % 1;
    c.drawCircle(Offset.lerp(cen, a, f)!, 4 * s, Paint()..color = const Color(0xFFFFD54F));
  }
}

/// Interruptor abierto, pero el resto del circuito ya está conectado.
bool abiertoYListo(EstadoCircuito e, String sw) => !e.piezas[sw]!.cerrado && e.voltaje(sw).abs() > 1;

final eleTema1 = TemaBio(
  numero: 1,
  fuente: fuentesEle[1],
  mundo: 'ele',
  estilo: estiloEle(FondoEle.taller),
  titulo: 'Conoce los componentes',
  saludo:
      'El celular, la tele, los videojuegos y los robots funcionan gracias a la electrónica. ¡Vamos a conocer sus piezas, a ver qué tienen los aparatos por dentro y a armar circuitos en el taller!',
  misionDelTema:
      'El taller de Zati está lleno de piezas revueltas. Aprende a reconocer cada componente y para qué sirve para construir tu primer aparato: una linterna.',
  color: _ci,
  insignia: 'Conocedor de Componentes',
  emojiInsignia: '🔌',
  emojisPanel: const ['🔋', '💡', '🎛️', '🔊', '⚙️'],
  videos: const {
    'componentes_1': 'assets/videos/componentes_basicos.mp4',
    'componentes_2': 'assets/videos/componentes_led_resistencia.mp4',
    'componentes_3': 'assets/videos/componentes_pilas_interruptores.mp4',
  },
  misiones: [
    MisionBio(
      titulo: 'Misión 1',
      subtitulo: 'La caja de componentes',
      emoji: '🧰',
      color: _c1,
      intro: 'Abramos la caja de componentes del taller. ¿Qué es cada pieza y qué trabajo hace?',
      mensajeFinal: '¡Ya reconoces los componentes básicos!',
      pasos: [
        PasoBio(
            '¿Qué es la electrónica?',
            TipoPasoBio.explicacion,
            'e1_m1_intro',
            (a) => explicacion(
                  a,
                  seccion: '1. Electrónica',
                  titulo: '¿Qué es la electrónica?',
                  color: _c1,
                  il: ilElectronica,
                  textos: const [
                    'La electrónica es la ciencia y la tecnología que usa la electricidad para hacer que los aparatos funcionen y hagan cosas: encender luces, mostrar imágenes, sonar, moverse o hasta pensar con un programa.',
                    'Gracias a la electrónica existen el celular, la televisión, las computadoras, los videojuegos, los semáforos, los robots y los aparatos que usan los médicos en los hospitales.',
                    'La electricidad viaja por caminos llamados circuitos. En el camino hay piezas pequeñas, los componentes, y cada una tiene un trabajo: dar energía, controlar, proteger o producir luz, sonido y movimiento.',
                  ],
                  izquierda: const [
                    Parte('rayo', 'Electricidad', '(la energía)', '⚡', Color(0xFFFFB300),
                        'Es la energía que viaja por los cables y hace funcionar los aparatos.'),
                    Parte('celular', 'Celular', '(electrónica)', '📱', Color(0xFF1E88E5),
                        'Tiene chips: pastillas diminutas, llamadas circuitos integrados, con millones de componentes.'),
                    Parte('robot', 'Robots', '(se mueven)', '🤖', Color(0xFF7E57C2), 'Usan motores, sensores y un programa.'),
                  ],
                  derecha: const [
                    Parte('circuito', 'Circuito', '(el camino)', '🔌', _c1, 'Camino por donde viaja la electricidad.'),
                    Parte('control', 'Videojuegos', '(diversión)', '🎮', Color(0xFFE53935), 'Botones, luces y pantallas: ¡pura electrónica!'),
                    Parte('compu', 'Computadora', '(procesa)', '💻', Color(0xFF546E7A), 'Sigue programas para hacer muchas tareas.'),
                  ],
                  resaltar: const {
                    1: {'celular', 'control', 'robot', 'compu'},
                    2: {'rayo', 'circuito'},
                  },
                  mensajeFinal: '¡Ahora descubre dónde está la electrónica a tu alrededor!',
                )),
        PasoBio(
            'La electrónica a mi alrededor',
            TipoPasoBio.explicacion,
            'e1_m1_comunidad',
            (a) => tarjetas(
                  a,
                  seccion: '2. A mi alrededor',
                  titulo: 'La electrónica en mi casa y mi comunidad',
                  color: _c1,
                  textoZati: 'La electrónica no solo está en las ciudades: también en tu casa, en tu escuela y en tu comunidad. Toca cada tarjeta.',
                  grupos: const [
                    GrupoTarjetas('En mi casa', _c1, Icons.home_rounded, [
                      TarjetaInfo(Icons.tv_rounded, 'La tele y la radio', 'Reciben ondas que viajan por el aire y las convierten en imágenes y sonidos.',
                          emoji: '📺'),
                      TarjetaInfo(Icons.phone_android_rounded, 'El celular', 'Tiene pantalla, cámara, micrófono, bocina y un chip que funciona como cerebro.',
                          emoji: '📱'),
                      TarjetaInfo(Icons.blender_rounded, 'La licuadora', 'Un motor eléctrico hace girar las cuchillas muy rápido.', emoji: '🥤'),
                    ]),
                    GrupoTarjetas('En la escuela', Color(0xFF43A047), Icons.school_rounded, [
                      TarjetaInfo(Icons.computer_rounded, 'La computadora', 'Sigue programas para escribir, dibujar, buscar información y jugar.', emoji: '💻'),
                      TarjetaInfo(Icons.campaign_rounded, 'La bocina del patio', 'Un amplificador hace más fuerte la voz para que todos escuchen.',
                          emoji: '📢'),
                      TarjetaInfo(Icons.notifications_active_rounded, 'El timbre', 'Un botón cierra el circuito y suena para avisar la hora del recreo.',
                          emoji: '🔔'),
                    ]),
                    GrupoTarjetas('En mi comunidad', Color(0xFF1E88E5), Icons.holiday_village_rounded, [
                      TarjetaInfo(
                          Icons.solar_power_rounded, 'La lámpara solar', 'De día un panel guarda la energía del sol en una pila; de noche enciende un LED.',
                          emoji: '🔆'),
                      TarjetaInfo(Icons.water_drop_rounded, 'La bomba de agua', 'Un motor sube el agua del pozo o del río hasta los tanques y las casas.',
                          emoji: '💧'),
                      TarjetaInfo(Icons.radio_rounded, 'La radio comunitaria', 'Un transmisor manda la voz por el aire para que la escuchen en toda la región.',
                          emoji: '📻'),
                      TarjetaInfo(Icons.local_hospital_rounded, 'La clínica', 'Termómetros, básculas y aparatos médicos usan sensores y pantallas.',
                          emoji: '🏥'),
                    ]),
                  ],
                  mensajeFinal: '¡La electrónica está en todas partes! Ahora abre la caja de componentes.',
                )),
        PasoBio('¿Qué hay dentro?', TipoPasoBio.laboratorio, 'e1_m1_dentro', (a) => SimAbreAparato(actividad: a, color: _c1)),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'e1_m1_mini',
            (a) => miniMision(
                  a,
                  color: _c1,
                  fases: [
                    faseEtiquetar(
                        ilComponentes, const {'pila': 'Pila', 'led': 'LED', 'resistencia': 'Resistencia', 'interruptor': 'Interruptor', 'motor': 'Motor'},
                        color: _c1),
                    faseRelacionar(const [
                      ('Pila', 'Guarda energía y se la da al circuito.'),
                      ('LED', 'Produce luz gastando poca energía.'),
                      ('Resistencia', 'Limita la corriente para proteger.'),
                      ('Interruptor', 'Abre y cierra el circuito.'),
                    ], color: _c1, instruccion: 'Relaciona cada componente con su trabajo.'),
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué componente convierte la electricidad en movimiento?',
                        opciones: ['El LED', 'El motor', 'La pila'],
                        correcta: 1,
                        explicacion: 'El motor hace girar su eje.',
                      ),
                    ], color: _c1),
                  ],
                  mensajeFinal: 'Identificas los componentes y el trabajo de cada uno.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Misión 2',
      subtitulo: 'El LED, las pilas y la seguridad',
      emoji: '💡',
      color: _c2,
      intro: 'Enciende tu primer LED con una pila y aprende a usar la electricidad sin peligro.',
      mensajeFinal: '¡Encendiste un LED y sabes cuidarte de la electricidad!',
      pasos: [
        PasoBio(
            'El LED y la resistencia',
            TipoPasoBio.explicacion,
            'e1_m2_exp',
            (a) => explicacion(
                  a,
                  seccion: '1. LED',
                  titulo: 'El LED y la resistencia',
                  color: _c2,
                  il: ilLedResistencia,
                  textos: const [
                    'LED significa “diodo emisor de luz”. Un diodo deja pasar la corriente en un solo sentido, como una calle de una sola vía. El LED es una luz pequeña que gasta muy poca energía. Tiene dos patas y polaridad: importa cómo lo conectas.',
                    'La resistencia se opone al paso de la corriente. Se conecta junto al LED para que no le llegue demasiada corriente. ¡Es su guardaespaldas!',
                    'La corriente debe entrar por el ánodo (+, la pata larga; en nuestro taller es la pata doblada) y salir por el cátodo (−). Si lo volteas, no enciende. Sin resistencia, el LED se quema: en el taller aparece una pequeña explosión.',
                  ],
                  izquierda: const [
                    Parte('domo', 'Cápsula', '(de donde sale la luz)', '💡', _c2, 'Es de plástico de color. Por dentro tiene un chip diminuto que brilla.'),
                    Parte('catodo', 'Cátodo (−)', '(pata recta)', '➖', Color(0xFF212121),
                        'Pata corta. Va hacia el polo negativo (−) de la pila. Del lado del cátodo la cápsula tiene un borde plano.'),
                  ],
                  derecha: const [
                    Parte('anodo', 'Ánodo (+)', '(pata doblada)', '➕', Color(0xFFD32F2F),
                        'Pata larga. Por aquí debe entrar la corriente que viene del polo positivo (+).'),
                    Parte('bandas', 'Franjas de color', '(su valor)', '🌈', Color(0xFF8D6E63),
                        'Las franjas dicen cuánto se opone la resistencia a la corriente. Se mide en ohmios (Ω).'),
                    Parte('resistencia', 'Resistencia', '(protege al LED)', '🛡️', Color(0xFF6D4C41),
                        'Con una pila de 9 V, una resistencia de 220 Ω protege bien a un LED.'),
                  ],
                  resaltar: const {
                    1: {'bandas', 'resistencia'},
                    2: {'anodo', 'catodo'},
                  },
                  mensajeFinal: '¡Conoces al LED y a su guardaespaldas! Ahora aprende a leer las franjas.',
                )),
        PasoBio(
            'Enciende tu primer LED',
            TipoPasoBio.simulacion,
            'e1_m2_taller',
            (a) => taller(
                  a,
                  seccion: 'Simulación',
                  titulo: 'Enciende tu primer LED',
                  color: _c2,
                  mensajeFinal: '¡Encendiste tu primer LED! Recuerda: ánodo al +, cátodo al − y siempre una resistencia.',
                  retos: [
                    RetoCircuito(
                      titulo: 'Tu primer LED',
                      instruccion:
                          'Une con cables: + de la pila → resistencia → ánodo del LED (pata doblada). Luego cátodo del LED → − de la pila. Después presiona “Iniciar simulación”.',
                      piezas: () => [pz('pila', TipoPieza.pila9v, 90, 230), pz('r', TipoPieza.resistencia, 290, 110), pz('led', TipoPieza.led, 470, 200)],
                      condiciones: [Condicion('El LED enciende sin quemarse', (e) => e.encendido('led'))],
                      logro: 'La corriente sale del +, pasa por la resistencia y entra al LED por el ánodo.',
                    ),
                    RetoCircuito(
                      titulo: '¿Y si lo volteas?',
                      instruccion: 'La pila y la resistencia ya están unidas. Primero conecta el LED AL REVÉS y simula. Luego corrígelo para que encienda.',
                      piezas: () => [pz('pila', TipoPieza.pila9v, 90, 230), pz('r', TipoPieza.resistencia, 290, 110), pz('led', TipoPieza.led, 470, 200)],
                      cables: const [('pila.0', 'r.0')],
                      condiciones: [
                        Condicion('Observa: al revés el LED no enciende', (e) => e.invertido('led')),
                        Condicion('Corrígelo: el LED enciende', (e) => e.encendido('led')),
                      ],
                      logro: 'El LED solo deja pasar la corriente en un sentido: del ánodo al cátodo.',
                    ),
                    RetoCircuito(
                      titulo: 'Elige la resistencia',
                      instruccion: 'Conecta el circuito. Toca la resistencia para cambiar su valor en el Inspector y observa cómo cambia el brillo del LED.',
                      piezas: () => [
                        pz('pila', TipoPieza.pila9v, 90, 230),
                        pz('r', TipoPieza.resistencia, 290, 110, ohms: 1000, editable: true),
                        pz('led', TipoPieza.led, 470, 200, editable: true)
                      ],
                      condiciones: [
                        Condicion('LED con brillo bajo (1 kΩ)', (e) => e.encendido('led') && e.brillo('led') < 0.5),
                        Condicion('LED con brillo fuerte (220 Ω)', (e) => e.brillo('led') > 0.9),
                      ],
                      logro: 'A mayor resistencia, menos corriente y menos brillo.',
                    ),
                  ],
                )),
        PasoBio(
            '¿Seguro o peligroso?',
            TipoPasoBio.laboratorio,
            'e1_m3_seg',
            (a) => clasificar(
                  a,
                  seccion: '2. Seguridad',
                  titulo: '¿Seguro o peligroso?',
                  color: _c3,
                  instruccion: 'La electricidad es muy útil, pero hay que cuidarse. Clasifica cada situación.',
                  grupos: const [
                    GrupoClasificar('Seguro', '✅', Color(0xFF43A047)),
                    GrupoClasificar('Peligroso', '⚠️', Color(0xFFE53935)),
                  ],
                  items: const [
                    ItemClasificar('🔋', 'Experimentar con pilas pequeñas', 0, 'Las pilas tienen poco voltaje: son seguras para aprender.'),
                    ItemClasificar('🧑‍🏫', 'Pedir ayuda a un adulto', 0, 'Un adulto te puede guiar y cuidar.'),
                    ItemClasificar('🔌', 'Desconectar antes de limpiar un aparato', 0, 'Sin corriente no hay peligro de descarga.'),
                    ItemClasificar('🧤', 'Tomar el enchufe por la parte de plástico', 0, 'El plástico es aislante: no deja pasar la corriente.'),
                    ItemClasificar('🍴', 'Meter objetos en un contacto', 1, 'La corriente de la casa es muy fuerte y puede lastimarte gravemente.'),
                    ItemClasificar('💧', 'Usar aparatos con las manos mojadas', 1, 'El agua conduce la electricidad.'),
                    ItemClasificar('🪢', 'Tocar un cable pelado', 1, 'Sin su cubierta de plástico, la corriente puede pasar a tu cuerpo.'),
                    ItemClasificar('🪁', 'Volar papalotes cerca de los cables de luz', 1, 'Si el hilo toca los cables puede conducir la corriente.'),
                    ItemClasificar('🧨', 'Abrir, morder o calentar una pila', 1, 'Tiene sustancias dañinas y puede explotar.'),
                  ],
                  mensajeFinal: '¡Sabes cuidarte! La corriente de las pilas es segura para aprender; la de los contactos de la casa, no.',
                )),
        PasoBio(
            'Pon a prueba lo que aprendiste',
            TipoPasoBio.reto,
            'e1_m2_mini',
            (a) => miniMision(
                  a,
                  color: _c2,
                  fases: [
                    faseEtiquetar(ilLedResistencia, const {'domo': 'Cápsula', 'anodo': 'Ánodo (+)', 'catodo': 'Cátodo (−)', 'bandas': 'Franjas'}, color: _c2),
                    faseEtiquetar(
                        ilEnergiaControl,
                        const {
                          'pila9v': 'Pila de 9 V',
                          'pila3v': 'Portapilas',
                          'interruptor': 'Interruptor',
                          'boton': 'Botón',
                          'potenciometro': 'Potenciómetro'
                        },
                        color: _c3),
                  ],
                  mensajeFinal: 'Sabes conectar un LED con su resistencia.',
                )),
      ],
    ),
    MisionBio(
      titulo: 'Integradora',
      subtitulo: 'La linterna de emergencia',
      emoji: '🏆',
      color: Color(0xFF6A1B9A),
      intro: '¡Último desafío! Se fue la luz en la escuela y hay que construir una linterna de emergencia.',
      mensajeFinal: '¡La escuela tiene luz gracias a tu linterna!',
      pasos: [
        PasoBio(
            'Video del tema',
            TipoPasoBio.video,
            'e1_m3_video',
            (a) => video(a,
                clave: 'componentes_3',
                titulo: 'Video: pilas e interruptores',
                tema: 'cómo funcionan las pilas, interruptores y botones',
                siguiente: '¡A cuidarte de la electricidad!')),
        PasoBio(
            'La linterna de emergencia',
            TipoPasoBio.reto,
            'e1_int_sit',
            (a) => situacion(
                  a,
                  titulo: 'La linterna de emergencia',
                  color: const Color(0xFF6A1B9A),
                  escenas: const [
                    EscenaBio(
                      titulo: '¡Se fue la luz!',
                      narracion: 'Durante una tormenta se va la luz en el salón. La maestra encuentra una caja con piezas electrónicas.',
                      emojis: '⛈️🧰',
                      pregunta: '¿Qué componente dará la energía a la linterna?',
                      opciones: ['El interruptor', 'La pila', 'La resistencia'],
                      correcta: 1,
                      explicacion: 'La pila es la fuente de energía.',
                    ),
                    EscenaBio(
                      titulo: 'La luz',
                      narracion: 'Quieren una luz que gaste poca energía para que la pila dure toda la noche.',
                      emojis: '💡🔋',
                      pregunta: '¿Qué componente conviene usar?',
                      opciones: ['Un LED', 'Un motor', 'Un zumbador'],
                      correcta: 0,
                      explicacion: 'El LED da luz y gasta muy poca energía.',
                    ),
                    EscenaBio(
                      titulo: 'El guardaespaldas',
                      narracion: 'Van a usar una pila de 9 V. Mateo quiere conectar el LED directo a la pila.',
                      emojis: '🧒💥',
                      pregunta: '¿Qué le falta al circuito?',
                      opciones: ['Una resistencia para que el LED no se queme', 'Otro LED', 'Nada'],
                      correcta: 0,
                      explicacion: 'La resistencia limita la corriente.',
                    ),
                    EscenaBio(
                      titulo: 'No enciende',
                      narracion: 'Armaron el circuito, pero el LED no prende y tampoco se quemó.',
                      emojis: '🤔💡',
                      pregunta: '¿Qué pudo pasar?',
                      opciones: ['El LED está al revés', 'La pila es demasiado nueva', 'El cable es verde'],
                      correcta: 0,
                      explicacion: 'El ánodo (pata larga) debe ir hacia el + de la pila.',
                    ),
                    EscenaBio(
                      titulo: 'Encender y apagar',
                      narracion: 'La linterna ya funciona, pero quieren apagarla para ahorrar pila.',
                      emojis: '🔦🎚️',
                      pregunta: '¿Qué componente agregan?',
                      opciones: ['Un interruptor', 'Un motor', 'Una segunda pila'],
                      correcta: 0,
                      explicacion: 'El interruptor abre el circuito para apagar.',
                    ),
                  ],
                  mensajeFinal: '¡La linterna de emergencia funciona!',
                )),
        PasoBio(
            'Supercerebro de componentes',
            TipoPasoBio.reto,
            'e1_int_quiz',
            (a) => miniMision(
                  a,
                  color: const Color(0xFF6A1B9A),
                  fases: [
                    fasePreguntas(const [
                      PreguntaQuiz(
                        pregunta: '¿Qué significa LED?',
                        opciones: ['Diodo emisor de luz', 'Lámpara eléctrica doble', 'Luz en descanso'],
                        correcta: 0,
                        explicacion: 'Light Emitting Diode: diodo emisor de luz.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué valor tiene una resistencia rojo-rojo-marrón?',
                        opciones: ['22 Ω', '220 Ω', '2 200 Ω'],
                        correcta: 1,
                        explicacion: '2, 2 y un cero: 220 Ω.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿En qué se mide la fuerza de una pila?',
                        opciones: ['En voltios (V)', 'En metros', 'En litros'],
                        correcta: 0,
                        explicacion: 'Una pila cuadrada da 9 V.',
                      ),
                      PreguntaQuiz(
                        pregunta: '¿Qué componente sirve para un timbre?',
                        opciones: ['Un botón y un zumbador', 'Un motor y un foco', 'Solo una resistencia'],
                        correcta: 0,
                        explicacion: 'El botón controla y el zumbador suena.',
                      ),
                    ], color: const Color(0xFF6A1B9A), instruccion: 'Demuestra todo lo que sabes de componentes.'),
                  ],
                  mensajeFinal: '¡Ganaste la insignia «Conocedor de Componentes»!',
                )),
      ],
    ),
  ],
);
