import 'bio_topics.dart';

/// Temas de Electrónica: identificadores de sus misiones para el resto de la
/// app. El contenido jugable vive en `lib/presentation/electronica/`.
const eleTopics = {
  1: TopicInfo(1, ['La caja de componentes', 'El LED, las pilas y la seguridad', 'La linterna de emergencia'], 'Conocedor de Componentes', mundo: 'ele'),
  2: TopicInfo(2, ['¿Qué es un circuito?', 'Serie, paralelo y conductores', 'La ciudad a oscuras'], 'Maestro de los Circuitos', mundo: 'ele'),
  3: TopicInfo(3, ['¿Qué es un sensor?', '¿Cómo funcionan?', 'El misterio del museo'], 'Detective Electrónico', mundo: 'ele'),
  4: TopicInfo(4, ['El motor y los mecanismos', 'Máquinas, juguetes y robots', 'El carrito de la feria'], 'Ingeniero en Movimiento', mundo: 'ele'),
  5: TopicInfo(5, ['Sistemas automáticos', 'Programa tu invento', 'El invernadero automático'], 'Inventor Electrónico', mundo: 'ele'),
};

/// Contenido de cada tema, como lo pide el programa.
const eleContenidos = {
  1: 'Identificación de LED, resistencias, pilas, interruptores y otros componentes básicos.',
  2: 'Funcionamiento de circuitos eléctricos, conexiones y flujo de corriente.',
  3: 'Qué son los sensores, cómo funcionan y dónde se utilizan.',
  4: 'Motores, mecanismos y aplicaciones en dispositivos cotidianos.',
  5: 'Integración de componentes para comprender sistemas automatizados sencillos.',
};
