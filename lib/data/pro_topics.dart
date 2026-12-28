import 'bio_topics.dart';

/// Temas de Programación: identificadores de sus misiones para el resto de la
/// app. El contenido jugable vive en `lib/presentation/programacion/`.
const proTopics = {
  1: TopicInfo(1, ['¿Qué es programar?', 'Hardware y software', 'Pensamiento computacional', 'Crea tu héroe'], 'Pensador Computacional', mundo: 'pro'),
  2: TopicInfo(2, ['Los códigos y los lenguajes', 'Las variables', 'Cambia los valores', 'La tienda del héroe'], 'Guardián de los Datos', mundo: 'pro'),
  3: TopicInfo(3, ['Si… entonces', 'Si… si no', 'Decisiones con variables', 'El héroe elige su camino'], 'Experto en Decisiones', mundo: 'pro'),
  4: TopicInfo(4, ['Repetir varias veces', 'Repetir hasta que', 'Repetir y decidir', 'El laberinto del héroe'], 'Maestro de los Bucles', mundo: 'pro'),
  5: TopicInfo(5, ['Los errores son pistas', 'Crea tu proyecto', 'Programa un robot', 'Feria de proyectos'], 'Creador de Proyectos', mundo: 'pro'),
};

/// Contenido de cada tema, como lo pide el programa.
const proContenidos = {
  1: 'Qué es programar, hardware y software, pensamiento computacional y algoritmos.',
  2: 'Códigos y lenguajes de programación, variables y datos que cambian.',
  3: 'Decisiones con condicionales: si… entonces y si… si no.',
  4: 'Repetir con bucles: repetir varias veces y repetir hasta que.',
  5: 'Errores como pistas, proyectos propios, robots y compartir lo aprendido.',
};

/// Laboratorio del programador (crear un videojuego), fuera de los 5 temas.
const proLabId = 'pro-lab';
const proLabBadgeId = 'pro-lab-badge';
const proLabBadge = 'Desarrollador de Videojuegos';
