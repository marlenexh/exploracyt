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
