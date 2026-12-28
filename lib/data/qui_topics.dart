import 'bio_topics.dart';

/// Temas de Química: identificadores de sus misiones para el resto de la app.
/// El contenido jugable vive en `lib/presentation/quimica/`.
const quiTopics = {
  1: TopicInfo(1, ['Materiales y su dureza', 'Flexibilidad y permeabilidad', 'Los materiales y el ambiente'],
      'Detective de Materiales',
      mundo: 'qui'),
  2: TopicInfo(2, ['El aire es un gas', 'Los gases tienen masa y se expanden', 'El globo de la feria'], 'Explorador de los Gases',
      mundo: 'qui'),
  3: TopicInfo(3, ['Cambios temporales y de estado', 'Cambios permanentes', 'La aldea de los materiales'], 'Maestro de las Transformaciones',
      mundo: 'qui'),
  4: TopicInfo(4, ['La cocción', 'Descomposición y conservación', 'La cocina comunitaria'], 'Chef Científico', mundo: 'qui'),
  5: TopicInfo(5, ['La combustión', 'La oxidación', 'Campamento seguro'], 'Guardián del Fuego', mundo: 'qui'),
};

/// Contenido de cada tema, como lo pide el programa.
const quiContenidos = {
  1: 'Propiedades de los materiales, como dureza, flexibilidad y permeabilidad.',
  2: 'Características y propiedades de los gases, como volumen, compresibilidad, fluidez, masa y expansión.',
  3: 'Cambios temporales y permanentes que pueden experimentar los materiales.',
  4: 'Efectos de la temperatura, tiempo y conservación de alimentos.',
  5: 'Transformaciones de materiales y sus implicaciones ambientales y cotidianas.',
};
