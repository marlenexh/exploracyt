/// Libros de donde se tomó la información de cada tema (formato APA).
library;

const libroQuinto = 'Secretaría de Educación Pública. (2026). Nuestros saberes: Libro para alumnos, maestros y familia. Quinto grado '
    '(Ed. revisada). SEP.';
const libroSexto = 'Secretaría de Educación Pública. (2026). Nuestros saberes: Libro para alumnos, maestros y familia. Sexto grado '
    '(Ed. revisada). SEP.';

/// La fuente de un tema: la cita corta del pie y las referencias completas
/// con las páginas consultadas.
class FuenteTema {
  const FuenteTema(this.corta, this.referencias);
  final String corta;
  final List<(String referencia, String paginas)> referencias;
}

/// Biología: libros de 5.º y 6.º de la SEP, por tema.
const fuentesBio = <int, FuenteTema>{
  1: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 68–71'), (libroSexto, 'pp. 64–69')]),
  2: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'p. 91'), (libroSexto, 'pp. 65 y 68')]),
  3: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 79–80'), (libroSexto, 'p. 80')]),
  4: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'p. 85'), (libroSexto, 'pp. 85–86')]),
  5: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 90–101 y 104'), (libroSexto, 'pp. 87, 98–100 y 104–105')]),
};

/// Química: libros de 5.º y 6.º de la SEP, por tema.
const fuentesQui = <int, FuenteTema>{
  1: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 109 y 111'), (libroSexto, 'p. 108')]),
  2: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 109–112'), (libroSexto, 'pp. 108–111')]),
  3: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 111–114'), (libroSexto, 'pp. 112 y 115')]),
  4: FuenteTema('SEP (2026), Nuestros saberes 5.º', [(libroQuinto, 'pp. 114–115')]),
  5: FuenteTema('SEP (2026), Nuestros saberes 6.º', [(libroSexto, 'pp. 112–115')]),
};

/// Física: libros de 5.º y 6.º de la SEP, por tema.
const fuentesFis = <int, FuenteTema>{
  1: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 118–120'), (libroSexto, 'p. 122')]),
  2: FuenteTema('SEP (2026), Nuestros saberes 6.º', [(libroSexto, 'pp. 116–119')]),
  3: FuenteTema('SEP (2026), Nuestros saberes 5.º', [(libroQuinto, 'pp. 115 y 122–123')]),
  4: FuenteTema('SEP (2026), Nuestros saberes 6.º', [(libroSexto, 'pp. 120–123')]),
  5: FuenteTema('SEP (2026), Nuestros saberes 5.º y 6.º', [(libroQuinto, 'pp. 127–128'), (libroSexto, 'pp. 124–126')]),
};

const manualElectronica = 'Instituto Técnico Superior de Electricidad. (2023). Electrónica básica [Manual].';
const libroRobotica = 'Institución Educativa José Antonio Galán. (s. f.). Aprendiendo con la robótica, la electrónica y la creatividad: '
    'Guías de robótica, electrónica y creatividad escolar para primaria. Manzanares, Caldas, Colombia.';

/// Electrónica: manual de electrónica básica y guías de robótica para primaria.
const fuentesEle = <int, FuenteTema>{
  1: FuenteTema('ITC (2023) e I. E. José Antonio Galán (s. f.)', [(manualElectronica, 'pp. 1–4'), (libroRobotica, 'guía 1')]),
  2: FuenteTema('I. E. José Antonio Galán (s. f.) e ITC (2023)', [(libroRobotica, 'guías 1, 2 y 5'), (manualElectronica, 'pp. 1–4')]),
  3: FuenteTema('I. E. José Antonio Galán (s. f.) e ITC (2023)', [(libroRobotica, 'guías 7 y 9'), (manualElectronica, 'p. 3')]),
  4: FuenteTema('I. E. José Antonio Galán (s. f.)', [(libroRobotica, 'guías 3 y 4')]),
  5: FuenteTema('I. E. José Antonio Galán (s. f.)', [(libroRobotica, 'guías 8, 10 y 11')]),
};

const libroIaGarcia = 'García Serrano, A. (2016). Inteligencia artificial: Fundamentos, práctica y aplicaciones (2.ª ed. revisada). RC Libros.';
const guiaIaIste = 'Sociedad Internacional de Tecnología para la Educación [ISTE]. (s. f.). Proyectos prácticos de IA para el aula: '
    'Una guía para maestros de primaria. ISTE.';

/// Inteligencia artificial: libro de García Serrano y guía de proyectos de la ISTE.
const fuentesIa = <int, FuenteTema>{
  1: FuenteTema('García Serrano (2016) e ISTE (s. f.)', [(libroIaGarcia, 'cap. 1'), (guiaIaIste, 'pp. 5–7 y 46–47')]),
  2: FuenteTema('ISTE (s. f.) y García Serrano (2016)', [(guiaIaIste, 'pp. 12–18'), (libroIaGarcia, 'cap. 7')]),
  3: FuenteTema('García Serrano (2016) e ISTE (s. f.)', [(libroIaGarcia, 'cap. 7'), (guiaIaIste, 'pp. 20–28')]),
  4: FuenteTema('ISTE (s. f.)', [(guiaIaIste, 'pp. 29–44')]),
  5: FuenteTema('ISTE (s. f.)', [(guiaIaIste, 'pp. 5–7 y 12–18')]),
};

const libroJoyanes = 'Joyanes Aguilar, L. (2008). Fundamentos de programación: Algoritmos, estructura de datos y objetos (4.ª ed.). McGraw-Hill.';
const guiaMintic = 'Ministerio de Tecnologías de la Información y las Comunicaciones [MinTIC] y British Council. (2019). '
    'Guía para la enseñanza y el aprendizaje del pensamiento computacional (Coding for Kids, v. 2.3).';
const libroUnplugged = 'Bell, T., Witten, I. H. y Fellows, M. (2015). Computer Science Unplugged: An enrichment and extension programme '
    'for primary-aged students (S. Jarman, rev.). csunplugged.org.';

/// Programación: Joyanes, la guía del MinTIC y CS Unplugged.
const fuentesPro = <int, FuenteTema>{
  1: FuenteTema(
      'MinTIC (2019), Joyanes (2008) y Bell et al. (2015)', [(guiaMintic, 'fichas 0 y 1'), (libroJoyanes, 'cap. 1'), (libroUnplugged, '«Marching Orders»')]),
  2: FuenteTema('Joyanes (2008) y MinTIC (2019)', [(libroJoyanes, 'caps. 1 y 3'), (guiaMintic, 'fichas 3 y 4')]),
  3: FuenteTema('MinTIC (2019) y Joyanes (2008)', [(guiaMintic, 'fichas 3 y 4'), (libroJoyanes, 'cap. 4')]),
  4: FuenteTema('MinTIC (2019) y Joyanes (2008)', [(guiaMintic, 'ficha 2'), (libroJoyanes, 'cap. 5')]),
  5: FuenteTema('MinTIC (2019)', [(guiaMintic, 'fichas 2, 3 y 5')]),
};
