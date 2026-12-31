import 'package:flutter/material.dart';

/// Un momento de la vida de una persona al que se viaja con la máquina del tiempo.
class Viaje {
  const Viaje(this.lugar, this.anio, this.texto, this.icono, this.objeto, this.dato);

  /// Dónde y cuándo pasó.
  final String lugar, anio;

  /// Lo que cuenta la persona (2 o 3 frases, en primera persona).
  final String texto;

  /// El objeto que brilla en la escena y el dato que descubre al tocarlo.
  final IconData icono;
  final String objeto, dato;
}

/// Los 3 viajes de una persona, el reto para ganar su sello y la profesión que
/// se relaciona con lo que hizo.
class ViajesPersona {
  const ViajesPersona({required this.viajes, required this.pregunta, required this.opciones, required this.profesion});
  final List<Viaje> viajes;
  final String pregunta;

  /// La primera opción es la correcta; en pantalla se muestran revueltas.
  final List<String> opciones;

  /// Nombre de una profesión de profesiones_datos.dart.
  final String profesion;
}

/// Nombres de los 3 viajes, en orden.
const etapasViaje = ['Su niñez', 'Su descubrimiento', 'Su premio o legado'];

const viajesTiempo = <String, ViajesPersona>{
  // ---------------- Biología ----------------
  'Aristóteles': ViajesPersona(
    viajes: [
      Viaje(
          'Estagira, Grecia',
          '384 a. C.',
          'Mi papá era médico del rey de Macedonia. De niño lo acompañaba y miraba con mucha atención las plantas y los animales.',
          Icons.local_florist_rounded,
          'Hojas y flores',
          'Su papá se llamaba Nicómaco y fue médico del rey Amintas III.'),
      Viaje(
          'Isla de Lesbos',
          'c. 345 a. C.',
          'Estudié cientos de animales del mar y los agrupé según su forma y cómo viven. ¡Fui de los primeros en clasificar a los seres vivos!',
          Icons.set_meal_rounded,
          'Animal del mar',
          'Describió con mucho detalle al pulpo y a otros animales de una laguna de la isla.'),
      Viaje('Atenas', '335 a. C.', 'Fundé una escuela llamada el Liceo. Enseñaba caminando junto con mis estudiantes.', Icons.menu_book_rounded,
          'Rollos de sus libros', 'A sus alumnos les decían «peripatéticos», que significa «los que pasean».'),
    ],
    pregunta: '¿Qué hizo Aristóteles con los animales que estudió?',
    opciones: ['Los clasificó en grupos', 'Los llevó a la Luna', 'Los convirtió en robots'],
    profesion: 'Biología',
  ),
  'Charles Darwin': ViajesPersona(
    viajes: [
      Viaje('Shrewsbury, Inglaterra', '1817', 'De niño coleccionaba conchas, piedras, monedas y huevos de aves. Me encantaba salir al campo a buscar insectos.',
          Icons.bug_report_rounded, 'Escarabajo', 'Ya de joven, para no soltar un escarabajo raro, ¡se metió otro a la boca!'),
      Viaje('Islas Galápagos', '1835', 'Viajé en un barco llamado Beagle. En las islas Galápagos vi pinzones con picos distintos según lo que comían.',
          Icons.flutter_dash_rounded, 'Pinzón', 'El viaje del Beagle duró casi cinco años.'),
      Viaje('Londres', '1859', 'Publiqué mi libro «El origen de las especies». Expliqué cómo los seres vivos cambian poco a poco con el tiempo.',
          Icons.menu_book_rounded, 'Su libro', 'A esta idea se le llama evolución por selección natural.'),
    ],
    pregunta: '¿Qué observó Darwin en las islas Galápagos?',
    opciones: ['Pinzones con picos distintos', 'Dinosaurios vivos', 'Volcanes de chocolate'],
    profesion: 'Biología',
  ),
  'Gregor Mendel': ViajesPersona(
    viajes: [
      Viaje('Heinzendorf, Austria', '1830', 'Crecí en una granja. Ayudaba a mi papá a cuidar los árboles frutales y aprendí a injertarlos.', Icons.park_rounded,
          'Árbol frutal', 'Su familia era de campesinos y él aprendió jardinería desde niño.'),
      Viaje('Brno', '1856', 'En el jardín del monasterio sembré miles de plantas de chícharo. Conté cómo pasaban el color y la forma de padres a hijos.',
          Icons.spa_rounded, 'Vaina de chícharos', 'Cultivó cerca de 28 000 plantas de chícharo en unos ocho años.'),
      Viaje('Brno', '1865', 'Presenté mis leyes de la herencia. Casi nadie me entendió entonces, pero hoy me llaman el padre de la genética.',
          Icons.description_rounded, 'Sus notas', 'Su trabajo fue redescubierto en 1900, dieciséis años después de su muerte.'),
    ],
    pregunta: '¿Con qué plantas experimentó Mendel?',
    opciones: ['Chícharos', 'Cactus', 'Rosas'],
    profesion: 'Ciencias Genómicas',
  ),
  'Louis Pasteur': ViajesPersona(
    viajes: [
      Viaje('Arbois, Francia', '1835', 'Mi papá curtía pieles. A mí me encantaba dibujar y pintar retratos de mi familia y mis vecinos.', Icons.brush_rounded,
          'Pinceles', 'Algunos de los retratos que pintó de joven se guardan hoy en un museo.'),
      Viaje('París', '1862', 'Descubrí que unos microbios echan a perder la leche y el vino. Si se calientan, los microbios mueren: eso es la pasteurización.',
          Icons.science_rounded, 'Matraz de cuello de cisne', 'Usaba matraces con el cuello curvo, como de cisne, para que no entraran microbios del aire.'),
      Viaje('París', '1885', 'Probé mi vacuna contra la rabia con un niño llamado Joseph Meister, y se salvó.', Icons.vaccines_rounded, 'Vacuna',
          'Joseph Meister trabajó después como cuidador del Instituto Pasteur.'),
    ],
    pregunta: '¿Cómo se llama calentar la leche para eliminar los microbios?',
    opciones: ['Pasteurización', 'Congelación', 'Fotosíntesis'],
    profesion: 'Bioquímica Diagnóstica',
  ),
  'Alexander Fleming': ViajesPersona(
    viajes: [
      Viaje('Darvel, Escocia', '1888', 'Crecí en una granja en Escocia. Caminaba por el campo y aprendí a fijarme en los pequeños detalles de la naturaleza.',
          Icons.grass_rounded, 'Pasto del campo', 'Venía de una familia de granjeros con muchos hijos.'),
      Viaje(
          'Londres',
          '1928',
          'Al volver de vacaciones vi que había crecido moho en una placa, y alrededor ya no había bacterias. ¡Así descubrí la penicilina!',
          Icons.biotech_rounded,
          'Placa con moho',
          'El moho se llamaba Penicillium; por eso el medicamento se llama penicilina.'),
      Viaje('Estocolmo', '1945', 'Recibí el Premio Nobel de Medicina. La penicilina ha salvado millones de vidas.', Icons.emoji_events_rounded,
          'Medalla del Nobel', 'Compartió el premio con Howard Florey y Ernst Chain, que lograron producirla en grandes cantidades.'),
    ],
    pregunta: '¿Qué descubrió Fleming gracias a un moho?',
    opciones: ['La penicilina', 'La electricidad', 'El chocolate'],
    profesion: 'Química Farmacéutico Biológica',
  ),
  'Rosalind Franklin': ViajesPersona(
    viajes: [
      Viaje('Londres', '1935', 'En la escuela me encantaban la física y la química. A los 15 años ya sabía que quería ser científica.', Icons.school_rounded,
          'Su escuela', 'Fue a una de las pocas escuelas de su ciudad que enseñaban física y química a las niñas.'),
      Viaje('Londres', '1952', 'Con rayos X tomé la «Foto 51». Mostró que el ADN tiene forma de escalera en espiral.', Icons.photo_camera_rounded, 'Foto 51',
          'Su foto ayudó a James Watson y Francis Crick a describir la doble hélice del ADN.'),
      Viaje('Europa', '2019', 'También estudié los virus y el carbón. Hoy un robot que va a explorar Marte lleva mi nombre.', Icons.rocket_launch_rounded,
          'Robot explorador', 'La Agencia Espacial Europea llamó «Rosalind Franklin» a su vehículo para buscar vida en Marte.'),
    ],
    pregunta: '¿Qué mostró la Foto 51 de Rosalind Franklin?',
    opciones: ['La forma del ADN', 'Un planeta nuevo', 'Un dinosaurio'],
    profesion: 'Ciencias Genómicas',
  ),
  // ---------------- Química ----------------
  'Robert Boyle': ViajesPersona(
    viajes: [
      Viaje('Lismore, Irlanda', '1635', 'Nací en un castillo en Irlanda. De niño aprendí latín y francés, y me encantaba leer.', Icons.castle_rounded,
          'Castillo de Lismore', 'Fue el hijo número catorce de su familia.'),
      Viaje('Oxford', '1661', 'Escribí «El químico escéptico». Dije que las ideas se deben comprobar con experimentos.', Icons.menu_book_rounded, 'Su libro',
          'Por este libro muchos lo consideran uno de los fundadores de la química moderna.'),
      Viaje('Oxford', '1662', 'Con una bomba de aire descubrí que, si aprietas un gas, ocupa menos espacio. Hoy se llama ley de Boyle.', Icons.air_rounded,
          'Bomba de aire', 'Su ayudante Robert Hooke le ayudó a construir la bomba.'),
    ],
    pregunta: 'Según la ley de Boyle, ¿qué pasa si aprietas un gas?',
    opciones: ['Ocupa menos espacio', 'Se vuelve de colores', 'Desaparece'],
    profesion: 'Química',
  ),
  'Antoine Lavoisier': ViajesPersona(
    viajes: [
      Viaje('París', '1754', 'Estudié en el Colegio Mazarino. Me gustaban las matemáticas, la química y las plantas.', Icons.school_rounded, 'Su colegio',
          'Su mamá murió cuando él tenía cinco años y lo cuidó su tía.'),
      Viaje('París', '1777', 'Con Marie-Anne, mi esposa, pesamos todo antes y después de quemarlo. Así descubrimos el papel del oxígeno.',
          Icons.balance_rounded, 'Balanza', 'Marie-Anne Paulze dibujaba los aparatos del laboratorio y traducía libros de química.'),
      Viaje('París', '1789', 'Publiqué un libro con la lista de los elementos y la idea de que la materia no se crea ni se destruye: solo se transforma.',
          Icons.menu_book_rounded, 'Su libro', 'A esta idea se le llama ley de conservación de la masa.'),
    ],
    pregunta: '¿Qué dice la ley de Lavoisier?',
    opciones: ['La materia no se crea ni se destruye, se transforma', 'El agua sube sola', 'Las plantas comen piedras'],
    profesion: 'Química',
  ),
  'Dmitri Mendeléyev': ViajesPersona(
    viajes: [
      Viaje('Tobolsk, Siberia', '1840', 'Nací en Siberia. Era el menor de muchos hermanos y mi mamá dirigía una fábrica de vidrio.', Icons.wine_bar_rounded,
          'Botella de vidrio', 'Su mamá viajó con él miles de kilómetros para que pudiera estudiar.'),
      Viaje(
          'San Petersburgo',
          '1869',
          'Ordené los elementos químicos en una tabla según su peso y sus parecidos. ¡Dejé huecos para elementos que nadie conocía!',
          Icons.grid_on_rounded,
          'Tabla periódica',
          'Se cuenta que usaba tarjetas, como un juego de cartas, para acomodarlos.'),
      Viaje('París', '1875', 'Unos años después se descubrió el galio, uno de los elementos que yo había anunciado.', Icons.water_drop_rounded, 'Galio',
          'El galio se derrite en la mano, porque se funde a unos 30 grados.'),
    ],
    pregunta: '¿Qué ordenó Mendeléyev en una tabla?',
    opciones: ['Los elementos químicos', 'Los planetas', 'Las letras del abecedario'],
    profesion: 'Química',
  ),
  'Marie Curie': ViajesPersona(
    viajes: [
      Viaje('Varsovia, Polonia', '1877', 'De niña leía todos los libros de la casa. Mi papá era maestro de física y me enseñaba con sus aparatos.',
          Icons.menu_book_rounded, 'Libros de su casa', 'Era la menor de cinco hermanos y tenía muy buena memoria.'),
      Viaje('París', '1898', 'Con Pierre descubrí el polonio y el radio. ¡Las muestras brillaban en la oscuridad!', Icons.science_rounded, 'Muestra de radio',
          'Llamó polonio a un elemento en honor a Polonia, su país.'),
      Viaje('Estocolmo', '1911', 'Fui la primera mujer en ganar un Premio Nobel, ¡y gané dos!', Icons.emoji_events_rounded, 'Medalla del Nobel',
          'Ganó el de Física en 1903 y el de Química en 1911.'),
    ],
    pregunta: '¿Cuántos Premios Nobel ganó Marie Curie?',
    opciones: ['Dos', 'Ninguno', 'Diez'],
    profesion: 'Química',
  ),
  'Linus Pauling': ViajesPersona(
    viajes: [
      Viaje(
          'Portland, Estados Unidos',
          '1914',
          'A los 13 años armé mi propio laboratorio en casa. Un amigo me mostró experimentos y desde entonces quise ser químico.',
          Icons.science_rounded,
          'Su primer laboratorio',
          'Conseguía materiales en una fundición abandonada cerca de su casa.'),
      Viaje('Pasadena', '1931', 'Expliqué cómo se unen los átomos para formar moléculas: los enlaces químicos.', Icons.hub_rounded, 'Modelo de moléculas',
          'Su libro sobre el enlace químico se usó en universidades de todo el mundo.'),
      Viaje('Oslo', '1962', 'Recibí mi segundo Premio Nobel, el de la Paz, por luchar contra las pruebas de bombas nucleares.', Icons.emoji_events_rounded,
          'Medalla del Nobel', 'Es la única persona que ha ganado dos Premios Nobel sin compartirlos con nadie.'),
    ],
    pregunta: '¿Qué explicó Linus Pauling?',
    opciones: ['Cómo se unen los átomos', 'Cómo vuelan las aves', 'Cómo se hace el pan'],
    profesion: 'Ingeniería Química',
  ),
  'Mario Molina': ViajesPersona(
    viajes: [
      Viaje('Ciudad de México', '1954', 'De niño convertí un baño de mi casa en laboratorio. Con un microscopio de juguete veía seres diminutos.',
          Icons.biotech_rounded, 'Microscopio de juguete', 'Su tía Esther, que era química, le ayudaba con los experimentos.'),
      Viaje('Irvine, Estados Unidos', '1974', 'Con Sherwood Rowland descubrí que unos gases de los aerosoles dañan la capa de ozono, que nos protege del sol.',
          Icons.public_rounded, 'Capa de ozono', 'Gracias a su trabajo, casi todos los países firmaron en 1987 un acuerdo para dejar de usar esos gases.'),
      Viaje('Estocolmo', '1995', 'Recibí el Premio Nobel de Química. ¡Fui el primer mexicano en ganar un Nobel de ciencias!', Icons.emoji_events_rounded,
          'Medalla del Nobel', 'Compartió el premio con Sherwood Rowland y Paul Crutzen.'),
    ],
    pregunta: '¿Qué capa de la Tierra ayudó a proteger Mario Molina?',
    opciones: ['La capa de ozono', 'La capa de pastel', 'El núcleo de la Tierra'],
    profesion: 'Ingeniería Ambiental',
  ),
  // ---------------- Física ----------------
  'Galileo Galilei': ViajesPersona(
    viajes: [
      Viaje('Pisa, Italia', '1575', 'De niño me gustaba la música: mi papá era músico y me enseñó a tocar el laúd.', Icons.music_note_rounded, 'Laúd',
          'Su papá, Vincenzo Galilei, hacía experimentos con las cuerdas de los instrumentos.'),
      Viaje('Padua', '1610', 'Mejoré el telescopio y vi montañas en la Luna y cuatro lunas que giran alrededor de Júpiter.', Icons.brightness_3_rounded,
          'Telescopio', 'A esas cuatro lunas hoy se les llama lunas galileanas.'),
      Viaje('Arcetri, Florencia', '1638', 'Estudié cómo caen y se mueven los objetos. Mis experimentos son una base de la física.',
          Icons.sports_baseball_rounded, 'Esferas en una rampa', 'Usaba rampas y bolas para medir cómo aumenta la velocidad al caer.'),
    ],
    pregunta: '¿Qué vio Galileo con su telescopio?',
    opciones: ['Lunas alrededor de Júpiter', 'Un dragón', 'Una ciudad en el Sol'],
    profesion: 'Física',
  ),
  'Isaac Newton': ViajesPersona(
    viajes: [
      Viaje('Woolsthorpe, Inglaterra', '1655', 'De niño construía pequeños molinos de viento y relojes de sol.', Icons.wb_sunny_rounded, 'Reloj de sol',
          'Se cuenta que hizo un molino que movía un ratón corriendo en una rueda.'),
      Viaje('Woolsthorpe', '1666', 'Al ver caer una manzana pensé: ¿la misma fuerza que la jala a ella jala a la Luna? Así nació mi idea de la gravedad.',
          Icons.eco_rounded, 'Manzana', 'Ese mismo tiempo separó la luz blanca en los colores del arcoíris con un prisma.'),
      Viaje('Londres', '1687', 'Publiqué mi libro «Principia», con las leyes del movimiento y de la gravedad.', Icons.menu_book_rounded, 'Su libro',
          'Sus leyes todavía se usan para lanzar cohetes y satélites.'),
    ],
    pregunta: '¿Qué fuerza explicó Newton?',
    opciones: ['La gravedad', 'La magia', 'El viento'],
    profesion: 'Física',
  ),
  'Michael Faraday': ViajesPersona(
    viajes: [
      Viaje('Londres', '1805', 'Mi familia era pobre. A los 14 años trabajé encuadernando libros… ¡y aprovechaba para leerlos!', Icons.menu_book_rounded,
          'Libros por encuadernar', 'Leyó sobre la electricidad en una enciclopedia que le tocó encuadernar.'),
      Viaje('Londres', '1831', 'Descubrí que al mover un imán dentro de una bobina de cable se produce electricidad.', Icons.electric_bolt_rounded,
          'Imán y bobina', 'Así funcionan hoy los generadores de las centrales eléctricas.'),
      Viaje('Royal Institution, Londres', 'Hasta hoy', 'Inicié unas conferencias de Navidad para niñas y niños. ¡Se siguen dando cada año!',
          Icons.local_fire_department_rounded, 'Vela', 'Su conferencia más famosa se llama «La historia química de una vela».'),
    ],
    pregunta: '¿Qué produjo Faraday al mover un imán dentro de una bobina?',
    opciones: ['Electricidad', 'Agua', 'Música'],
    profesion: 'Física',
  ),
  'Nikola Tesla': ViajesPersona(
    viajes: [
      Viaje(
          'Smiljan, hoy Croacia',
          '1862',
          'Tenía un gato llamado Macak. Un día, al acariciarlo, saltaron chispas. ¡Así empezó mi curiosidad por la electricidad!',
          Icons.pets_rounded,
          'Su gato Macak',
          'Era electricidad estática, como cuando frotas un globo en el cabello.'),
      Viaje('Nueva York', '1888', 'Inventé un motor de corriente alterna. Con ella la electricidad puede viajar muy lejos por los cables.',
          Icons.electrical_services_rounded, 'Motor', 'Hoy casi toda la electricidad que llega a las casas es corriente alterna.'),
      Viaje('Cataratas del Niágara', '1896', 'Ayudé a construir una planta que usaba la fuerza del agua para dar luz a una ciudad.', Icons.water_rounded,
          'Turbina', 'La electricidad llegó hasta la ciudad de Buffalo, a unos 40 kilómetros.'),
    ],
    pregunta: '¿Qué tipo de corriente eléctrica impulsó Tesla?',
    opciones: ['Corriente alterna', 'Corriente de río', 'Corriente de aire'],
    profesion: 'Ingeniería en Electrónica',
  ),
  'Albert Einstein': ViajesPersona(
    viajes: [
      Viaje('Múnich, Alemania', '1884', 'Cuando tenía 5 años, mi papá me regaló una brújula. Me preguntaba qué fuerza invisible movía la aguja.',
          Icons.explore_rounded, 'Brújula', 'También tocaba el violín desde niño.'),
      Viaje('Berna, Suiza', '1905', 'Trabajaba en una oficina de patentes y en mis ratos libres escribí ideas que cambiaron la física, como E = mc².',
          Icons.functions_rounded, 'Pizarrón con E = mc²', 'A 1905 se le llama su «año milagroso», porque publicó cuatro trabajos muy importantes.'),
      Viaje('Suecia', '1921', 'Me dieron el Premio Nobel de Física por explicar cómo la luz puede mover electrones.', Icons.emoji_events_rounded,
          'Medalla del Nobel', 'Ese efecto de la luz es la base de los paneles solares.'),
    ],
    pregunta: '¿Qué regalo despertó la curiosidad de Einstein de niño?',
    opciones: ['Una brújula', 'Un balón', 'Un perro'],
    profesion: 'Física',
  ),
  'Niels Bohr': ViajesPersona(
    viajes: [
      Viaje('Copenhague, Dinamarca', '1895', 'Mi papá era profesor y en casa se platicaba de ciencia. Con mi hermano Harald jugaba fútbol.',
          Icons.sports_soccer_rounded, 'Balón', 'Su hermano Harald jugó fútbol con la selección de Dinamarca.'),
      Viaje('Mánchester, Inglaterra', '1913', 'Propuse un modelo del átomo: los electrones giran en órbitas alrededor del núcleo, como en escalones.',
          Icons.blur_circular_rounded, 'Modelo del átomo', 'Cuando un electrón salta de una órbita a otra, el átomo da o recibe luz.'),
      Viaje('Estocolmo', '1922', 'Recibí el Premio Nobel de Física y fundé un instituto donde científicos de todo el mundo trabajaban juntos.',
          Icons.emoji_events_rounded, 'Medalla del Nobel', 'Su hijo Aage Bohr también ganó el Premio Nobel de Física, en 1975.'),
    ],
    pregunta: '¿Qué estudió Niels Bohr?',
    opciones: ['El átomo', 'Los volcanes', 'Los peces'],
    profesion: 'Física',
  ),
  // ---------------- Electrónica ----------------
  'Daniel Gabriel Fahrenheit': ViajesPersona(
    viajes: [
      Viaje('Danzig, hoy Polonia', '1696', 'Nací en Danzig, una ciudad con puerto. Mi familia se dedicaba al comercio.', Icons.sailing_rounded,
          'Barco del puerto', 'Quedó huérfano a los 15 años y se fue a Ámsterdam a aprender comercio.'),
      Viaje('Ámsterdam', '1714', 'Hice termómetros de mercurio que siempre marcaban lo mismo.', Icons.thermostat_rounded, 'Termómetro de mercurio',
          'Antes de sus termómetros, cada uno marcaba una temperatura distinta.'),
      Viaje('Ámsterdam', '1724', 'Creé la escala de temperatura que lleva mi nombre. En ella el agua se congela a 32 grados.', Icons.ac_unit_rounded, 'Hielo',
          'Estados Unidos todavía usa los grados Fahrenheit.'),
    ],
    pregunta: '¿Qué instrumento mejoró Fahrenheit?',
    opciones: ['El termómetro', 'El teléfono', 'El reloj'],
    profesion: 'Ingeniería en Electrónica',
  ),
  'André-Marie Ampère': ViajesPersona(
    viajes: [
      Viaje('Cerca de Lyon, Francia', '1787', 'Nunca fui a la escuela: aprendí solo, leyendo los libros de la biblioteca de mi papá.', Icons.menu_book_rounded,
          'Enciclopedia', 'Se cuenta que de niño hacía cuentas con piedritas y migajas de pan.'),
      Viaje('París', '1820', 'Descubrí que dos cables con corriente se atraen o se separan, como si fueran imanes.', Icons.cable_rounded,
          'Cables con corriente', 'Lo descubrió pocos días después de ver un experimento de Hans Christian Ørsted.'),
      Viaje('Todo el mundo', '1881', 'Desde entonces, la unidad de la corriente eléctrica se llama amperio en mi honor.', Icons.speed_rounded,
          'Medidor de amperios', 'Por eso en los cargadores y las pilas ves la letra A.'),
    ],
    pregunta: '¿Qué mide el amperio?',
    opciones: ['La corriente eléctrica', 'El peso', 'La temperatura'],
    profesion: 'Ingeniería en Electrónica',
  ),
  'Georg Simon Ohm': ViajesPersona(
    viajes: [
      Viaje('Erlangen, Alemania', '1800', 'Mi papá era cerrajero. Aprendió matemáticas por su cuenta y me las enseñó en casa.', Icons.vpn_key_rounded,
          'Llave de cerrajero', 'Su hermano Martin también fue un gran matemático.'),
      Viaje('Colonia', '1827', 'Descubrí que la corriente depende del voltaje y de la resistencia del cable: es la ley de Ohm.', Icons.straighten_rounded,
          'Resistencia', 'Hizo sus experimentos con cables de diferentes largos y grosores.'),
      Viaje('Londres', '1841', 'Al principio no me creyeron, pero después recibí la Medalla Copley, un premio muy importante de la ciencia.',
          Icons.military_tech_rounded, 'Medalla Copley', 'Hoy la unidad de la resistencia eléctrica se llama ohmio en su honor.'),
    ],
    pregunta: '¿Qué relación explicó Ohm?',
    opciones: ['Corriente, voltaje y resistencia', 'Sol, Luna y estrellas', 'Agua, tierra y aire'],
    profesion: 'Ingeniería en Electrónica',
  ),
  'Thomas A. Edison': ViajesPersona(
    viajes: [
      Viaje('Port Huron, Estados Unidos', '1859', 'Vendía periódicos en el tren, y en un vagón tenía mi pequeño laboratorio.', Icons.train_rounded, 'Tren',
          'Fue muy poco tiempo a la escuela: su mamá le enseñaba en casa.'),
      Viaje('Menlo Park', '1879', 'Con mi equipo hice un foco que duraba muchas horas encendido.', Icons.lightbulb_rounded, 'Foco',
          'Probaron miles de materiales antes de encontrar el filamento adecuado.'),
      Viaje('Nueva York', '1882', 'Construí una central eléctrica para llevar luz a las casas de una ciudad.', Icons.power_rounded, 'Central eléctrica',
          'Registró más de mil inventos, como el fonógrafo, que grababa sonidos.'),
    ],
    pregunta: '¿Qué invento de Edison iluminó las casas?',
    opciones: ['El foco', 'La bicicleta', 'El cohete'],
    profesion: 'Ingeniería en Electrónica',
  ),
  'John Ambrose Fleming': ViajesPersona(
    viajes: [
      Viaje('Lancaster, Inglaterra', '1860', 'Desde niño me encantaban las matemáticas y construir aparatos con mis propias manos.', Icons.handyman_rounded,
          'Herramientas', 'De joven trabajó un tiempo antes de poder pagar sus estudios en la universidad.'),
      Viaje('Poldhu, Inglaterra', '1901', 'Diseñé el transmisor con el que Guillermo Marconi envió la primera señal de radio a través del océano Atlántico.',
          Icons.cell_tower_rounded, 'Antena', 'La señal fue la letra S en código Morse: tres puntos.'),
      Viaje('Londres', '1904', 'Inventé la válvula de vacío, el primer tubo electrónico. Servía para recibir señales de radio.',
          Icons.settings_input_antenna_rounded, 'Válvula de vacío', 'Las primeras computadoras usaban miles de válvulas parecidas.'),
    ],
    pregunta: '¿Qué inventó John Ambrose Fleming?',
    opciones: ['La válvula de vacío', 'El paraguas', 'El avión'],
    profesion: 'Ingeniería de telecomunicaciones',
  ),
  'Jack S. Kilby': ViajesPersona(
    viajes: [
      Viaje(
          'Great Bend, Estados Unidos',
          '1937',
          'En una tormenta de hielo, mi papá usó una radio de aficionado para comunicarse con la gente. Así me enamoré de la electrónica.',
          Icons.radio_rounded,
          'Radio de aficionado',
          'Su papá dirigía una compañía de luz y necesitaba hablar con sus clientes.'),
      Viaje('Dallas', '1958', 'En verano, cuando casi todos estaban de vacaciones, hice el primer circuito integrado: ¡el primer chip!', Icons.memory_rounded,
          'Chip', 'Ese primer chip medía apenas un centímetro de largo.'),
      Viaje('Estocolmo', '2000', 'Recibí el Premio Nobel de Física. Hoy hay chips en celulares, computadoras y juguetes.', Icons.emoji_events_rounded,
          'Medalla del Nobel', 'También ayudó a inventar la calculadora de bolsillo.'),
    ],
    pregunta: '¿Qué inventó Jack Kilby?',
    opciones: ['El chip o circuito integrado', 'La rueda', 'El telescopio'],
    profesion: 'Ingeniería en Electrónica',
  ),
  // ---------------- Computación e IA ----------------
  'Charles Babbage': ViajesPersona(
    viajes: [
      Viaje('Londres', '1800', 'De niño desarmaba mis juguetes para ver cómo funcionaban por dentro.', Icons.toys_rounded, 'Juguete',
          'Le fascinaban los autómatas, muñecos mecánicos que se movían solos.'),
      Viaje('Londres', '1822', 'Diseñé la máquina diferencial, una calculadora gigante hecha de engranes.', Icons.settings_rounded, 'Engranes',
          'En 1991 un museo construyó su máquina siguiendo sus planos, ¡y funcionó!'),
      Viaje('Londres', '1837', 'Imaginé la máquina analítica, que se podía programar con tarjetas perforadas. Era como una computadora.',
          Icons.credit_card_rounded, 'Tarjetas perforadas', 'Por eso lo llaman el padre de la computadora.'),
    ],
    pregunta: '¿Con qué funcionaban las máquinas de Babbage?',
    opciones: ['Con engranes', 'Con pilas de celular', 'Con viento'],
    profesion: 'Ingeniería en Computación',
  ),
  'Ada Lovelace': ViajesPersona(
    viajes: [
      Viaje('Londres', '1828', 'A los 12 años quise aprender a volar. Estudié a las aves y dibujé unas alas.', Icons.flight_rounded, 'Alas dibujadas',
          'Llamó a su proyecto «Volología».'),
      Viaje('Londres', '1833', 'Conocí a Charles Babbage y su máquina de engranes. ¡Quedé fascinada!', Icons.settings_rounded, 'Máquina de engranes',
          'Tenía 17 años cuando vio la máquina por primera vez.'),
      Viaje('Londres', '1843', 'Escribí el primer programa de computadora, para que la máquina calculara una serie de números.', Icons.code_rounded,
          'Sus notas', 'Un lenguaje de programación se llama Ada en su honor.'),
    ],
    pregunta: '¿Qué escribió Ada Lovelace?',
    opciones: ['El primer programa de computadora', 'Una canción de rock', 'Un mapa del tesoro'],
    profesion: 'Ciencias de la Computación',
  ),
  'Grace Hopper': ViajesPersona(
    viajes: [
      Viaje('Nueva York', '1913', 'A los 7 años desarmé siete relojes despertadores para saber cómo funcionaban.', Icons.alarm_rounded, 'Despertador',
          'Su mamá la dejó quedarse solo con uno para estudiarlo.'),
      Viaje('Harvard', '1947', 'Mi equipo encontró una polilla atorada en la computadora. ¡Fue el primer «bug» de verdad!', Icons.pest_control_rounded,
          'Polilla', 'Pegaron la polilla en la bitácora y hoy se guarda en un museo de Washington.'),
      Viaje('Filadelfia', '1952', 'Creé el primer compilador, un programa que traduce palabras al lenguaje de la computadora.', Icons.translate_rounded,
          'Compilador', 'Ayudó a crear el lenguaje COBOL, que todavía se usa en los bancos.'),
    ],
    pregunta: '¿Qué encontró el equipo de Grace Hopper dentro de la computadora?',
    opciones: ['Una polilla', 'Un ratón', 'Una tortuga'],
    profesion: 'Desarrollo de software',
  ),
  'Alan Turing': ViajesPersona(
    viajes: [
      Viaje('Sherborne, Inglaterra', '1926', 'Para llegar a mi primer día de escuela recorrí casi 100 kilómetros en bicicleta, porque no había trenes.',
          Icons.pedal_bike_rounded, 'Bicicleta', 'Ese viaje lo hizo con solo 13 años.'),
      Viaje('Bletchley Park', '1940', 'Diseñé una máquina que ayudó a descifrar mensajes secretos.', Icons.lock_open_rounded, 'Mensaje secreto',
          'Su trabajo ayudó a que la Segunda Guerra Mundial terminara antes.'),
      Viaje('Mánchester', '1950', 'Me pregunté: ¿pueden pensar las máquinas? Inventé una prueba para averiguarlo.', Icons.psychology_rounded, 'Cerebro',
          'A esa prueba se le llama prueba de Turing.'),
    ],
    pregunta: '¿Qué pregunta se hizo Alan Turing?',
    opciones: ['¿Pueden pensar las máquinas?', '¿Por qué el cielo es verde?', '¿Dónde viven los dragones?'],
    profesion: 'Inteligencia artificial',
  ),
  'John McCarthy': ViajesPersona(
    viajes: [
      Viaje('Los Ángeles, Estados Unidos', '1942', 'Aprendí matemáticas por mi cuenta, con libros de la universidad, y me adelantaron dos años en la escuela.',
          Icons.menu_book_rounded, 'Libros de cálculo', 'Todavía iba en la preparatoria cuando estudiaba esos libros.'),
      Viaje('Dartmouth', '1956', 'Organicé una reunión de científicos y le puse nombre a una nueva ciencia: la inteligencia artificial.',
          Icons.smart_toy_rounded, 'Robot', 'La reunión duró casi dos meses de verano.'),
      Viaje('MIT, Boston', '1958', 'Creé el lenguaje de programación LISP, que se usó mucho en la inteligencia artificial.', Icons.code_rounded, 'Código LISP',
          'LISP es uno de los lenguajes más antiguos que todavía se usan.'),
    ],
    pregunta: '¿A qué ciencia le puso nombre John McCarthy?',
    opciones: ['La inteligencia artificial', 'La astronomía', 'La geología'],
    profesion: 'Inteligencia artificial',
  ),
  'Tim Berners-Lee': ViajesPersona(
    viajes: [
      Viaje('Londres', '1965', 'Mis papás trabajaban con computadoras. De niño armaba trenes eléctricos y aparatos con piezas.', Icons.train_rounded,
          'Tren eléctrico', 'Sus papás ayudaron a programar una de las primeras computadoras que se vendieron.'),
      Viaje('CERN, Ginebra', '1989', 'Propuse una forma de unir documentos con enlaces: la World Wide Web.', Icons.language_rounded, 'Enlaces de la web',
          'La primera página web se publicó en 1991.'),
      Viaje('CERN, Ginebra', '1993', 'Decidimos que la web fuera gratuita para todo el mundo.', Icons.public_rounded, 'El mundo conectado',
          'Hoy existen más de mil millones de sitios web.'),
    ],
    pregunta: '¿Qué inventó Tim Berners-Lee?',
    opciones: ['La World Wide Web', 'El teléfono', 'La televisión'],
    profesion: 'Ingeniería en Sistemas Computacionales',
  ),
};
