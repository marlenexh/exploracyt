import 'package:flutter/material.dart';

/// Personas del museo “Personas que transforman el mundo”.
class PersonajeInfo {
  const PersonajeInfo({
    required this.nombre,
    required this.avatar,
    required this.pais,
    required this.anios,
    required this.sala,
    required this.aporte,
    required this.historia,
    required this.objeto,
    required this.dato,
    required this.ensenanza,
    required this.pista,
  });
  final String nombre, avatar, pais, anios, sala, aporte, dato, ensenanza, pista;

  /// Retrato en assets/images/museo/ (si no existe se muestra [avatar]).
  String get imagen => 'assets/images/museo/${archivoRetrato(nombre)}.webp';

  /// (año, lo que pasó)
  final List<(String, String)> historia;

  /// (emoji, nombre) del objeto de la vitrina.
  final (String, String) objeto;
}

/// Nombre de archivo del retrato: minúsculas, sin acentos y con guiones bajos.
String archivoRetrato(String nombre) {
  const acentos = {'á': 'a', 'é': 'e', 'è': 'e', 'í': 'i', 'ó': 'o', 'ú': 'u', 'ü': 'u', 'ñ': 'n'};
  final b = StringBuffer();
  for (final ch in nombre.toLowerCase().split('')) {
    b.write(acentos[ch] ?? (RegExp(r'[a-z0-9]').hasMatch(ch) ? ch : '_'));
  }
  return b.toString().replaceAll(RegExp('_+'), '_');
}

/// Salas del museo: (nombre, emoji, color).
const salasMuseo = [
  ('Biología', '🧬', Color(0xFF43A047)),
  ('Química', '🧪', Color(0xFFFB8C00)),
  ('Física', '⚛️', Color(0xFF1E88E5)),
  ('Electrónica', '⚡', Color(0xFFF9A825)),
  ('Computación e IA', '💻', Color(0xFF8E24AA)),
];

Color colorSala(String sala) => salasMuseo.firstWhere((s) => s.$1 == sala).$3;
String emojiSala(String sala) => salasMuseo.firstWhere((s) => s.$1 == sala).$2;

const personajes = [
  // Biología (por fecha de nacimiento)
  PersonajeInfo(
    nombre: 'Aristóteles',
    avatar: '👨‍🏫',
    pais: '🇬🇷 Grecia',
    anios: '384 a. C. – 322 a. C.',
    sala: 'Biología',
    aporte: 'Observó y clasificó cientos de animales y plantas. Se le considera el padre de la biología.',
    historia: [
      ('367 a. C.', 'Llega a Atenas y estudia en la Academia de Platón.'),
      ('343 a. C.', 'Es maestro del joven Alejandro Magno.'),
      ('335 a. C.', 'Funda su propia escuela, el Liceo, en Atenas.')
    ],
    objeto: ('📜', 'Pergamino con sus libros'),
    dato: 'Describió más de 500 tipos de animales y notó que el delfín respira aire, como los mamíferos.',
    ensenanza: 'Mirar con atención la naturaleza es el primer paso para entenderla.',
    pista: 'Viví en la antigua Grecia y fui maestro de Alejandro Magno.',
  ),
  PersonajeInfo(
    nombre: 'Charles Darwin',
    avatar: '👨‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1809 – 1882',
    sala: 'Biología',
    aporte: 'Explicó cómo las especies cambian con el tiempo: la evolución por selección natural.',
    historia: [
      ('1831', 'Sube al barco Beagle para un viaje de casi 5 años alrededor del mundo.'),
      ('1835', 'Estudia tortugas y aves en las islas Galápagos.'),
      ('1859', 'Publica “El origen de las especies”.')
    ],
    objeto: ('🐢', 'Tortuga de Galápagos'),
    dato: 'Notó que los pinzones de cada isla de Galápagos tenían picos distintos según lo que comían.',
    ensenanza: 'Observar con paciencia y anotar todo puede cambiar lo que sabemos del mundo.',
    pista: 'Viajé en el barco Beagle y estudié las tortugas de las islas Galápagos.',
  ),
  PersonajeInfo(
    nombre: 'Gregor Mendel',
    avatar: '👨‍🌾',
    pais: '🇨🇿 Silesia (hoy República Checa)',
    anios: '1822 – 1884',
    sala: 'Biología',
    aporte: 'Descubrió las reglas de la herencia cultivando plantas de chícharo.',
    historia: [
      ('1856', 'Empieza a cultivar miles de plantas de chícharo en su monasterio.'),
      ('1865', 'Presenta sus leyes de la herencia.'),
      ('1900', 'Otros científicos redescubren su trabajo: nace la genética.')
    ],
    objeto: ('🌱', 'Planta de chícharo'),
    dato: 'Cultivó y anotó las características de casi 30 000 plantas.',
    ensenanza: 'Los grandes descubrimientos requieren paciencia y muchos datos.',
    pista: 'Cultivé chícharos para descubrir cómo se heredan las características.',
  ),
  PersonajeInfo(
    nombre: 'Louis Pasteur',
    avatar: '👨‍🔬',
    pais: '🇫🇷 Francia',
    anios: '1822 – 1895',
    sala: 'Biología',
    aporte: 'Demostró que los microbios causan enfermedades e inventó la pasteurización.',
    historia: [
      ('1862', 'Prueba que los microbios no aparecen de la nada.'),
      ('1864', 'Calienta el vino y la leche para eliminar microbios: la pasteurización.'),
      ('1885', 'Aplica con éxito la vacuna contra la rabia a un niño.')
    ],
    objeto: ('🥛', 'Leche pasteurizada'),
    dato: 'Por él la leche que tomas dice “pasteurizada”.',
    ensenanza: 'La ciencia nos ayuda a prevenir enfermedades.',
    pista: 'Si tu leche dice “pasteurizada”, es gracias a mí.',
  ),
  PersonajeInfo(
    nombre: 'Alexander Fleming',
    avatar: '👨‍⚕️',
    pais: '🇬🇧 Escocia',
    anios: '1881 – 1955',
    sala: 'Biología',
    aporte: 'Descubrió la penicilina, el primer antibiótico, gracias a un moho.',
    historia: [
      ('1928', 'Regresa de vacaciones y ve que un moho había eliminado las bacterias de su cultivo.'),
      ('1929', 'Publica su descubrimiento de la penicilina.'),
      ('1945', 'Recibe el Premio Nobel de Medicina.')
    ],
    objeto: ('🍄', 'Moho Penicillium'),
    dato: 'Su descubrimiento empezó por un cultivo olvidado: ¡a veces el desorden ayuda!',
    ensenanza: 'Hay que estar atentos a lo inesperado: ahí pueden esconderse grandes descubrimientos.',
    pista: 'Un moho en mi laboratorio me llevó a descubrir el primer antibiótico.',
  ),
  PersonajeInfo(
    nombre: 'Rosalind Franklin',
    avatar: '👩‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1920 – 1958',
    sala: 'Biología',
    aporte: 'Tomó la famosa “Fotografía 51”, que ayudó a descubrir la forma de doble hélice del ADN.',
    historia: [
      ('1951', 'Usa rayos X para estudiar el ADN.'),
      ('1952', 'Obtiene la Fotografía 51.'),
      ('1953', 'Su imagen ayuda a describir la doble hélice del ADN.')
    ],
    objeto: ('🧬', 'Doble hélice de ADN'),
    dato: 'También estudió los virus y la estructura del carbón.',
    ensenanza: 'Un experimento cuidadoso puede ser la pieza clave de un gran descubrimiento.',
    pista: 'Mi Fotografía 51 mostró la forma del ADN.',
  ),
  // Química (por fecha de nacimiento)
  PersonajeInfo(
    nombre: 'Robert Boyle',
    avatar: '👨‍🔬',
    pais: '🇮🇪 Irlanda',
    anios: '1627 – 1691',
    sala: 'Química',
    aporte: 'Demostró que, si aprietas un gas, ocupa menos espacio: la ley de Boyle.',
    historia: [
      ('1659', 'Construye con Robert Hooke una bomba de aire para hacer experimentos.'),
      ('1661', 'Publica “El químico escéptico”, que impulsa una química basada en experimentos.'),
      ('1662', 'Explica la ley de los gases que hoy lleva su nombre.')
    ],
    objeto: ('🫧', 'Bomba de aire'),
    dato: 'Se le considera uno de los padres de la química moderna.',
    ensenanza: 'Las ideas se comprueban con experimentos, no solo con palabras.',
    pista: 'Descubrí que si aprietas un gas, ocupa menos espacio.',
  ),
  PersonajeInfo(
    nombre: 'Antoine Lavoisier',
    avatar: '👨‍🔬',
    pais: '🇫🇷 Francia',
    anios: '1743 – 1794',
    sala: 'Química',
    aporte: 'Demostró que en una reacción química la masa no se pierde: solo se transforma.',
    historia: [
      ('1774', 'Hace experimentos pesando con mucha precisión antes y después de cada reacción.'),
      ('1778', 'Explica el papel del oxígeno en la combustión.'),
      ('1789', 'Publica un libro que ayuda a crear la química moderna.')
    ],
    objeto: ('⚖️', 'Balanza de precisión'),
    dato: 'Se le recuerda por la idea “nada se pierde, todo se transforma”.',
    ensenanza: 'Medir con cuidado es la base de la ciencia.',
    pista: 'Con mi balanza demostré que en las reacciones nada se pierde, todo se transforma.',
  ),
  PersonajeInfo(
    nombre: 'Dmitri Mendeléyev',
    avatar: '👨‍🏫',
    pais: '🇷🇺 Rusia',
    anios: '1834 – 1907',
    sala: 'Química',
    aporte: 'Ordenó los elementos químicos en la tabla periódica.',
    historia: [
      ('1869', 'Presenta su tabla periódica de los elementos.'),
      ('1871', 'Predice elementos que todavía nadie había descubierto.'),
      ('1875', 'Se descubre el galio, uno de los elementos que predijo.')
    ],
    objeto: ('🧪', 'Tabla periódica'),
    dato: 'Dejó huecos en su tabla para elementos que aún no se conocían… ¡y acertó!',
    ensenanza: 'Encontrar patrones permite predecir lo que todavía no conocemos.',
    pista: 'Ordené los elementos químicos en una tabla y dejé huecos para los que faltaban.',
  ),
  PersonajeInfo(
    nombre: 'Marie Curie',
    avatar: '👩‍🔬',
    pais: '🇵🇱 Polonia y 🇫🇷 Francia',
    anios: '1867 – 1934',
    sala: 'Química',
    aporte: 'Investigó la radiactividad y descubrió los elementos polonio y radio.',
    historia: [
      ('1898', 'Descubre el polonio y el radio junto con Pierre Curie.'),
      ('1903', 'Gana el Premio Nobel de Física.'),
      ('1911', 'Gana el Premio Nobel de Química.')
    ],
    objeto: ('☢️', 'Muestra de radio'),
    dato: 'Fue la primera persona en ganar dos Premios Nobel en ciencias distintas.',
    ensenanza: 'La curiosidad y el esfuerzo abren puertas que parecían cerradas.',
    pista: 'Gané dos Premios Nobel y descubrí el polonio y el radio.',
  ),
  PersonajeInfo(
    nombre: 'Linus Pauling',
    avatar: '👨‍🔬',
    pais: '🇺🇸 Estados Unidos',
    anios: '1901 – 1994',
    sala: 'Química',
    aporte: 'Explicó cómo se unen los átomos para formar moléculas: el enlace químico.',
    historia: [
      ('1939', 'Publica el libro “La naturaleza del enlace químico”.'),
      ('1954', 'Recibe el Premio Nobel de Química.'),
      ('1963', 'Recibe el Premio Nobel de la Paz por luchar contra las pruebas de armas nucleares.')
    ],
    objeto: ('⚛️', 'Modelo de molécula'),
    dato: 'Es la única persona que ha ganado dos Premios Nobel sin compartirlos con nadie.',
    ensenanza: 'La ciencia también sirve para cuidar la paz.',
    pista: 'Gané dos Premios Nobel yo solo: uno de Química y otro de la Paz.',
  ),
  PersonajeInfo(
    nombre: 'Mario Molina',
    avatar: '👨‍🔬',
    pais: '🇲🇽 México',
    anios: '1943 – 2020',
    sala: 'Química',
    aporte: 'Descubrió que algunos gases de aerosoles y refrigeradores dañaban la capa de ozono.',
    historia: [
      ('1974', 'Publica su investigación sobre los gases CFC y la capa de ozono.'),
      ('1987', 'Muchos países firman el Protocolo de Montreal para proteger el ozono.'),
      ('1995', 'Gana el Premio Nobel de Química.')
    ],
    objeto: ('🌍', 'La capa de ozono'),
    dato: 'Es el primer mexicano en ganar un Premio Nobel en ciencias.',
    ensenanza: 'La ciencia puede ayudar a todos los países a cuidar el planeta juntos.',
    pista: 'Soy mexicano y ayudé a proteger la capa de ozono.',
  ),
  // Física (por fecha de nacimiento)
  PersonajeInfo(
    nombre: 'Galileo Galilei',
    avatar: '🧔',
    pais: '🇮🇹 Italia',
    anios: '1564 – 1642',
    sala: 'Física',
    aporte: 'Usó el telescopio para estudiar el cielo y descubrió cuatro lunas de Júpiter.',
    historia: [
      ('1609', 'Mejora un telescopio y lo apunta al cielo.'),
      ('1610', 'Descubre cuatro lunas que giran alrededor de Júpiter.'),
      ('1638', 'Publica sus estudios sobre el movimiento y la caída de los objetos.')
    ],
    objeto: ('🔭', 'Telescopio'),
    dato: 'Las cuatro lunas grandes de Júpiter se llaman “lunas galileanas” en su honor.',
    ensenanza: 'Hay que comprobar las ideas con experimentos y observaciones.',
    pista: 'Con mi telescopio descubrí lunas alrededor de Júpiter.',
  ),
  PersonajeInfo(
    nombre: 'Isaac Newton',
    avatar: '👨‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1643 – 1727',
    sala: 'Física',
    aporte: 'Explicó las leyes del movimiento y la gravitación universal.',
    historia: [
      ('1666', 'Estudia la luz con prismas y ve que la luz blanca tiene todos los colores.'),
      ('1668', 'Construye un telescopio con espejos.'),
      ('1687', 'Publica sus leyes del movimiento y de la gravedad.')
    ],
    objeto: ('🍎', 'La manzana'),
    dato: 'Se cuenta que pensó en la gravedad al ver caer una manzana.',
    ensenanza: 'Preguntarse por cosas cotidianas puede llevar a grandes ideas.',
    pista: 'Una manzana que cae me hizo pensar en la gravedad.',
  ),
  PersonajeInfo(
    nombre: 'Michael Faraday',
    avatar: '👨‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1791 – 1867',
    sala: 'Física',
    aporte: 'Descubrió que un imán en movimiento puede producir electricidad: la inducción electromagnética.',
    historia: [
      ('1813', 'Empieza como ayudante en el laboratorio de Humphry Davy.'),
      ('1821', 'Construye el primer motor eléctrico sencillo.'),
      ('1831', 'Descubre la inducción electromagnética.')
    ],
    objeto: ('🧲', 'Imán y bobina'),
    dato: 'De joven trabajaba encuadernando libros y aprendió ciencia leyéndolos.',
    ensenanza: 'Nunca es tarde para aprender, aunque no hayas podido seguir en la escuela.',
    pista: 'Con un imán y un alambre enrollado logré producir electricidad.',
  ),
  PersonajeInfo(
    nombre: 'Nikola Tesla',
    avatar: '👨‍🔧',
    pais: '🇭🇷 Nació en la actual Croacia',
    anios: '1856 – 1943',
    sala: 'Física',
    aporte: 'Desarrolló la corriente alterna, la forma en que llega la electricidad a las casas.',
    historia: [
      ('1884', 'Llega a Estados Unidos con grandes ideas.'),
      ('1888', 'Patenta su motor de corriente alterna.'),
      ('1893', 'La corriente alterna ilumina una gran feria en Chicago.')
    ],
    objeto: ('⚡', 'Bobina de Tesla'),
    dato: 'La unidad del campo magnético, el “tesla”, lleva su nombre.',
    ensenanza: 'Una buena idea necesita perseverancia para hacerse realidad.',
    pista: 'Gracias a mi corriente alterna llega la electricidad a tu casa.',
  ),
  PersonajeInfo(
    nombre: 'Albert Einstein',
    avatar: '👨‍🦳',
    pais: '🇩🇪 Alemania',
    anios: '1879 – 1955',
    sala: 'Física',
    aporte: 'Creó la teoría de la relatividad, que explica el espacio, el tiempo y la gravedad.',
    historia: [
      ('1905', 'Publica cuatro artículos que cambian la física, incluido E = mc².'),
      ('1915', 'Presenta la teoría de la relatividad general.'),
      ('1921', 'Gana el Premio Nobel de Física.')
    ],
    objeto: ('🕰️', 'El tiempo relativo'),
    dato: 'Su ecuación E = mc² es una de las más famosas del mundo.',
    ensenanza: 'La imaginación es una herramienta poderosa para la ciencia.',
    pista: 'Mi ecuación más famosa es E = mc².',
  ),
  PersonajeInfo(
    nombre: 'Niels Bohr',
    avatar: '👨‍🔬',
    pais: '🇩🇰 Dinamarca',
    anios: '1885 – 1962',
    sala: 'Física',
    aporte: 'Propuso un modelo del átomo en el que los electrones giran en órbitas alrededor del núcleo.',
    historia: [
      ('1913', 'Presenta su modelo del átomo.'),
      ('1921', 'Funda en Copenhague un instituto de física.'),
      ('1922', 'Recibe el Premio Nobel de Física.')
    ],
    objeto: ('⚛️', 'Modelo del átomo'),
    dato: 'Su hijo Aage Bohr también ganó el Premio Nobel de Física, en 1975.',
    ensenanza: 'Hacer preguntas difíciles nos lleva a descubrir cosas nuevas.',
    pista: 'Imaginé el átomo como un pequeño sistema solar, con electrones en órbitas.',
  ),
  // Electrónica (por fecha de nacimiento)
  PersonajeInfo(
    nombre: 'Daniel Gabriel Fahrenheit',
    avatar: '👨‍🔬',
    pais: '🇵🇱 Danzig (hoy Polonia) y 🇳🇱 Países Bajos',
    anios: '1686 – 1736',
    sala: 'Electrónica',
    aporte: 'Inventó el termómetro de mercurio y la escala de temperatura Fahrenheit.',
    historia: [
      ('1709', 'Fabrica un termómetro de alcohol.'),
      ('1714', 'Construye el primer termómetro de mercurio.'),
      ('1724', 'Presenta su escala de temperatura.')
    ],
    objeto: ('🌡️', 'Termómetro de mercurio'),
    dato: 'Su escala se sigue usando en Estados Unidos: allí el agua hierve a 212 grados Fahrenheit.',
    ensenanza: 'Medir con precisión ayuda a entender el mundo.',
    pista: 'Inventé el termómetro de mercurio y una escala de temperatura lleva mi nombre.',
  ),
  PersonajeInfo(
    nombre: 'André-Marie Ampère',
    avatar: '👨‍🔬',
    pais: '🇫🇷 Francia',
    anios: '1775 – 1836',
    sala: 'Electrónica',
    aporte: 'Descubrió que la corriente que corre por los cables produce magnetismo: el electromagnetismo.',
    historia: [
      ('1814', 'Entra a la Academia de Ciencias de Francia.'),
      ('1820', 'Descubre que dos cables con corriente se atraen o se repelen.'),
      ('1826', 'Publica su teoría del electromagnetismo.')
    ],
    objeto: ('🔌', 'Cables con corriente'),
    dato: 'La unidad de la corriente eléctrica, el ampere, lleva su nombre.',
    ensenanza: 'La curiosidad puede unir dos ideas que parecían distintas.',
    pista: 'La unidad de la corriente eléctrica lleva mi nombre.',
  ),
  PersonajeInfo(
    nombre: 'Georg Simon Ohm',
    avatar: '👨‍🏫',
    pais: '🇩🇪 Alemania',
    anios: '1789 – 1854',
    sala: 'Electrónica',
    aporte: 'Descubrió la relación entre el voltaje, la corriente y la resistencia: la ley de Ohm.',
    historia: [
      ('1817', 'Es maestro de matemáticas y física en Colonia.'),
      ('1827', 'Publica la ley de Ohm.'),
      ('1841', 'Recibe la Medalla Copley de la Royal Society de Londres.')
    ],
    objeto: ('🟫', 'Resistencia eléctrica'),
    dato: 'La unidad de la resistencia eléctrica, el ohm, se escribe con la letra griega Ω.',
    ensenanza: 'Aunque al principio no te crean, sigue comprobando tus ideas.',
    pista: 'Mi ley une el voltaje, la corriente y la resistencia.',
  ),
  PersonajeInfo(
    nombre: 'Thomas A. Edison',
    avatar: '👨‍🔬',
    pais: '🇺🇸 Estados Unidos',
    anios: '1847 – 1931',
    sala: 'Electrónica',
    aporte: 'Mejoró el foco eléctrico para que durara muchas horas y creó un laboratorio dedicado a inventar.',
    historia: [
      ('1876', 'Abre su laboratorio de inventos en Menlo Park.'),
      ('1877', 'Inventa el fonógrafo, que graba y reproduce sonidos.'),
      ('1879', 'Presenta un foco que dura muchas horas encendido.')
    ],
    objeto: ('💡', 'Foco eléctrico'),
    dato: 'Registró más de 1000 patentes de inventos.',
    ensenanza: 'Equivocarse muchas veces también es parte de inventar.',
    pista: 'Mejoré el foco eléctrico e inventé el fonógrafo.',
  ),
  PersonajeInfo(
    nombre: 'John Ambrose Fleming',
    avatar: '👨‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1849 – 1945',
    sala: 'Electrónica',
    aporte: 'Inventó la válvula de vacío o diodo, el primer componente de la electrónica.',
    historia: [
      ('1882', 'Es asesor de la compañía eléctrica de Edison en Londres.'),
      ('1901', 'Diseña el transmisor de la primera señal de radio que cruzó el océano Atlántico.'),
      ('1904', 'Inventa la válvula de vacío, también llamada diodo.')
    ],
    objeto: ('🔆', 'Válvula de vacío'),
    dato: 'Su diodo dejaba pasar la corriente en un solo sentido, como una puerta que solo se abre hacia un lado.',
    ensenanza: 'Un pequeño invento puede ser el inicio de toda una ciencia.',
    pista: 'Inventé la válvula de vacío, el primer componente de la electrónica.',
  ),
  PersonajeInfo(
    nombre: 'Jack S. Kilby',
    avatar: '👨‍🔬',
    pais: '🇺🇸 Estados Unidos',
    anios: '1923 – 2005',
    sala: 'Electrónica',
    aporte: 'Inventó el circuito integrado o chip, que hoy está dentro de celulares y computadoras.',
    historia: [
      ('1958', 'En la empresa Texas Instruments construye el primer circuito integrado.'),
      ('1967', 'Ayuda a crear la primera calculadora de bolsillo.'),
      ('2000', 'Recibe el Premio Nobel de Física.')
    ],
    objeto: ('🔲', 'Chip'),
    dato: 'Su primer chip medía poco más de un centímetro y tenía solo unas cuantas piezas.',
    ensenanza: 'Hacer las cosas más pequeñas puede hacer que lleguen a todo el mundo.',
    pista: 'Inventé el chip que hoy está dentro de los celulares.',
  ),
  // Computación e IA (por fecha de nacimiento)
  PersonajeInfo(
    nombre: 'Charles Babbage',
    avatar: '👨‍🔬',
    pais: '🇬🇧 Inglaterra',
    anios: '1791 – 1871',
    sala: 'Computación e IA',
    aporte: 'Diseñó la máquina analítica, la primera idea de una computadora que se podía programar.',
    historia: [
      ('1822', 'Presenta su máquina diferencial para hacer cálculos.'),
      ('1837', 'Diseña la máquina analítica.'),
      ('1843', 'Ada Lovelace escribe un programa para su máquina.')
    ],
    objeto: ('⚙️', 'Engranes de su máquina'),
    dato: 'Nunca terminó sus máquinas, pero en 1991 un museo de Londres construyó una con sus planos y funcionó.',
    ensenanza: 'Las grandes ideas pueden adelantarse a su tiempo.',
    pista: 'Diseñé la máquina analítica, la abuela de las computadoras.',
  ),
  PersonajeInfo(
    nombre: 'Ada Lovelace',
    avatar: '👩‍💻',
    pais: '🇬🇧 Inglaterra',
    anios: '1815 – 1852',
    sala: 'Computación e IA',
    aporte: 'Escribió el primer algoritmo pensado para una máquina: es considerada la primera programadora.',
    historia: [
      ('1833', 'Conoce a Charles Babbage y su máquina para calcular.'),
      ('1843', 'Publica sus notas con un algoritmo para la máquina analítica.'),
      ('1980', 'Un lenguaje de programación recibe su nombre: Ada.')
    ],
    objeto: ('⚙️', 'Máquina analítica'),
    dato: 'Imaginó que las máquinas podrían algún día componer música.',
    ensenanza: 'Imaginar lo que todavía no existe es el primer paso para crearlo.',
    pista: 'Escribí el primer algoritmo para una máquina, hace casi 200 años.',
  ),
  PersonajeInfo(
    nombre: 'Grace Hopper',
    avatar: '👩‍✈️',
    pais: '🇺🇸 Estados Unidos',
    anios: '1906 – 1992',
    sala: 'Computación e IA',
    aporte: 'Creó uno de los primeros compiladores, que traduce instrucciones a lenguaje de máquina.',
    historia: [
      ('1944', 'Programa una de las primeras computadoras, la Mark I.'),
      ('1947', 'Su equipo encuentra una polilla atorada en una computadora: ¡un “bug”!'),
      ('1952', 'Crea uno de los primeros compiladores.')
    ],
    objeto: ('🐞', 'El primer “bug”'),
    dato: 'Fue almirante de la Marina de Estados Unidos.',
    ensenanza: 'Hacer la tecnología más fácil de usar ayuda a que más personas programen.',
    pista: 'Mi equipo encontró una polilla dentro de una computadora: ¡el famoso bug!',
  ),
  PersonajeInfo(
    nombre: 'Alan Turing',
    avatar: '👨‍💻',
    pais: '🇬🇧 Inglaterra',
    anios: '1912 – 1954',
    sala: 'Computación e IA',
    aporte: 'Creó las bases de la computación y se preguntó si las máquinas pueden pensar.',
    historia: [
      ('1936', 'Describe la “máquina de Turing”, la idea de la computadora moderna.'),
      ('1940', 'Ayuda a descifrar mensajes secretos de la máquina Enigma.'),
      ('1950', 'Propone la prueba de Turing.')
    ],
    objeto: ('🤖', 'La prueba de Turing'),
    dato: 'Es considerado el padre de la computación y de la inteligencia artificial.',
    ensenanza: 'Las preguntas grandes, como “¿pueden pensar las máquinas?”, impulsan la ciencia.',
    pista: 'Propuse una prueba para saber si una máquina es inteligente.',
  ),
  PersonajeInfo(
    nombre: 'John McCarthy',
    avatar: '👨‍💻',
    pais: '🇺🇸 Estados Unidos',
    anios: '1927 – 2011',
    sala: 'Computación e IA',
    aporte: 'Le dio nombre a la inteligencia artificial y creó el lenguaje de programación Lisp.',
    historia: [
      ('1955', 'Propone el nombre “inteligencia artificial”.'),
      ('1956', 'Organiza la reunión de Dartmouth, donde nace la IA como campo de estudio.'),
      ('1958', 'Crea el lenguaje de programación Lisp.')
    ],
    objeto: ('🧠', 'Cerebro de circuitos'),
    dato: 'En 1971 recibió el Premio Turing, al que llaman el “Nobel” de la computación.',
    ensenanza: 'Ponerle nombre a una gran idea ayuda a que muchas personas trabajen en ella.',
    pista: 'Yo le puse nombre a la inteligencia artificial.',
  ),
  PersonajeInfo(
    nombre: 'Tim Berners-Lee',
    avatar: '👨‍💻',
    pais: '🇬🇧 Inglaterra',
    anios: '1955 –',
    sala: 'Computación e IA',
    aporte: 'Inventó la World Wide Web: las páginas web que visitamos en internet.',
    historia: [
      ('1989', 'Propone la World Wide Web mientras trabaja en el CERN, en Suiza.'),
      ('1990', 'Crea la primera página web y el primer navegador.'),
      ('1994', 'Funda una organización para cuidar los estándares de la web.')
    ],
    objeto: ('🌐', 'La primera página web'),
    dato: 'Decidió que la web fuera gratuita para que todos pudieran usarla.',
    ensenanza: 'Compartir el conocimiento puede ayudar a millones de personas.',
    pista: 'Inventé las páginas web e hice que fueran gratuitas para todos.',
  ),
];
