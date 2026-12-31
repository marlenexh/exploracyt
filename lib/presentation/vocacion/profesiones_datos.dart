import 'package:flutter/material.dart';

/// Profesiones (carreras) de ciencia y tecnología de “Explora profesiones”.
/// Cada una tiene una escena animada (ver escena_profesion.dart).
enum EscenaProfesion {
  naturaleza,
  adn,
  salud,
  laboratorio,
  comida,
  atomos,
  cerebro,
  computadora,
  taller,
  fabrica,
  construccion,
  espacio,
  energia,
  datos,
  ia,
  red
}

class ProfesionInfo {
  const ProfesionInfo({
    required this.nombre,
    required this.emoji,
    required this.area,
    required this.color,
    required this.escena,
    required this.descripcion,
    required this.queHace,
    required this.herramientas,
    required this.dondeTrabaja,
    required this.dia,
    required this.mundos,
    required this.reto,
    required this.dato,
  });
  final String nombre, emoji, area, descripcion, dato;
  final Color color;
  final EscenaProfesion escena;
  final List<String> queHace;

  /// (emoji, nombre)
  final List<(String, String)> herramientas;

  /// (emoji, lugar)
  final List<(String, String)> dondeTrabaja;

  /// (hora, emoji, actividad)
  final List<(String, String, String)> dia;

  /// Mundos del juego relacionados.
  final List<String> mundos;

  /// (pregunta, opciones, índice correcto, explicación)
  final (String, List<String>, int, String) reto;
}

/// Áreas del taller (una por mundo de la plataforma): (nombre, emoji, color).
const areasProfesiones = [
  ('Biología', '🌿', Color(0xFF43A047)),
  ('Química', '🧪', Color(0xFF8E24AA)),
  ('Física', '🚀', Color(0xFF1E88E5)),
  ('Electrónica', '⚡', Color(0xFFFFA000)),
  ('Inteligencia Artificial', '🧠', Color(0xFFEC407A)),
  ('Programación', '💻', Color(0xFF00897B)),
];

Color colorArea(String area) => areasProfesiones.firstWhere((a) => a.$1 == area, orElse: () => areasProfesiones.first).$3;
String emojiArea(String area) => areasProfesiones.firstWhere((a) => a.$1 == area, orElse: () => areasProfesiones.first).$2;

const profesiones = [
  // ---------------- Biología ----------------
  ProfesionInfo(
    nombre: 'Biología',
    emoji: '🔬',
    area: 'Biología',
    color: Color(0xFF2E9E5B),
    escena: EscenaProfesion.naturaleza,
    descripcion: 'Estudia a los seres vivos: plantas, animales, hongos y microorganismos, y cómo se relacionan con su ambiente.',
    queHace: [
      'Observa y describe especies en su hábitat.',
      'Investiga cómo viven, crecen y se reproducen los organismos.',
      'Ayuda a proteger especies en peligro.'
    ],
    herramientas: [('🔬', 'Microscopio'), ('🔭', 'Binoculares'), ('📓', 'Bitácora de campo'), ('📷', 'Cámara trampa')],
    dondeTrabaja: [('🌳', 'Bosques y selvas'), ('🧫', 'Laboratorios'), ('🏛️', 'Museos')],
    dia: [
      ('7:00', '🥾', 'Camina al bosque para revisar las cámaras trampa.'),
      ('10:00', '🦋', 'Cuenta mariposas y anota sus colores.'),
      ('14:00', '🔬', 'Observa hojas al microscopio.'),
      ('17:00', '📝', 'Escribe un informe para proteger la zona.')
    ],
    mundos: ['Biología'],
    reto: (
      'Encuentras una planta desconocida. ¿Qué haces primero?',
      ['Observarla y anotar cómo es', 'Arrancarla para llevártela', 'Ignorarla'],
      0,
      'La ciencia empieza observando con cuidado y sin dañar.'
    ),
    dato: 'Cada año se descubren miles de especies nuevas: ¡todavía hay muchísimas por conocer!',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Biomédica',
    emoji: '🦾',
    area: 'Biología',
    color: Color(0xFF43A047),
    escena: EscenaProfesion.salud,
    descripcion: 'Une la biología con la ingeniería para crear aparatos que cuidan la salud, como prótesis, monitores y máquinas de hospital.',
    queHace: [
      'Diseña prótesis para personas que perdieron una mano o una pierna.',
      'Crea y repara aparatos de hospital, como monitores del corazón.',
      'Prueba que los aparatos sean seguros para el cuerpo humano.'
    ],
    herramientas: [('🦾', 'Prótesis'), ('🩺', 'Estetoscopio'), ('💻', 'Programas de diseño'), ('🖨️', 'Impresora 3D')],
    dondeTrabaja: [('🏥', 'Hospitales'), ('🏭', 'Fábricas de equipo médico'), ('🧪', 'Laboratorios')],
    dia: [
      ('8:00', '🏥', 'Revisa que las máquinas del hospital funcionen bien.'),
      ('11:00', '🖨️', 'Imprime en 3D una pieza para una prótesis.'),
      ('14:00', '🦾', 'Ajusta la prótesis a la medida de un paciente.'),
      ('17:00', '📝', 'Anota cómo mejorar el diseño.')
    ],
    mundos: ['Biología', 'Electrónica'],
    reto: (
      'Una niña necesita una mano nueva para jugar. ¿Qué hace la ingeniería biomédica?',
      ['Diseña una prótesis a su medida', 'Le dice que no juegue', 'Le regala un juguete'],
      0,
      'Las prótesis se diseñan a la medida de cada persona.'
    ),
    dato: 'Hoy existen prótesis impresas en 3D que cuestan mucho menos y se pueden decorar con colores.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Forestal',
    emoji: '🌲',
    area: 'Biología',
    color: Color(0xFF2E7D32),
    escena: EscenaProfesion.naturaleza,
    descripcion: 'Cuida y aprovecha los bosques sin acabarlos: planea dónde plantar árboles, cómo cortarlos con cuidado y cómo protegerlos de incendios.',
    queHace: [
      'Mide cuántos árboles hay y qué tan sanos están.',
      'Organiza la reforestación con las comunidades.',
      'Ayuda a prevenir y controlar incendios forestales.'
    ],
    herramientas: [('📏', 'Cinta para medir troncos'), ('🧭', 'Brújula'), ('🛰️', 'Mapas de satélite'), ('🌱', 'Vivero de plantas')],
    dondeTrabaja: [('🌲', 'Bosques'), ('🌱', 'Viveros'), ('🏘️', 'Comunidades')],
    dia: [
      ('7:00', '🥾', 'Sube a la sierra a revisar el bosque.'),
      ('10:00', '📏', 'Mide el grosor de los troncos.'),
      ('13:00', '🌱', 'Planta árboles con la comunidad.'),
      ('16:00', '🛰️', 'Revisa en el mapa dónde hace falta reforestar.')
    ],
    mundos: ['Biología'],
    reto: (
      'Después de cortar árboles en un bosque, ¿qué es lo más importante?',
      ['Plantar árboles nuevos', 'Construir una carretera', 'Dejar la tierra sin nada'],
      0,
      'Reforestar ayuda a que el bosque se recupere y siga dando agua y aire limpio.'
    ),
    dato: 'Los bosques de la Sierra de Zongolica ayudan a que haya agua en los ríos y manantiales.',
  ),
  ProfesionInfo(
    nombre: 'Microbiología e Inmunología',
    emoji: '🦠',
    area: 'Biología',
    color: Color(0xFF66BB6A),
    escena: EscenaProfesion.laboratorio,
    descripcion: 'Estudia a los seres vivos tan pequeños que no se ven, como bacterias y virus, y cómo nuestro cuerpo se defiende de ellos.',
    queHace: [
      'Observa bacterias, hongos y virus en el laboratorio.',
      'Investiga cómo el cuerpo se defiende de las enfermedades.',
      'Ayuda a crear vacunas y medicinas.'
    ],
    herramientas: [('🔬', 'Microscopio'), ('🧫', 'Placa de Petri'), ('🧤', 'Guantes'), ('🧪', 'Tubos de ensayo')],
    dondeTrabaja: [('🧪', 'Laboratorios'), ('🏥', 'Hospitales'), ('🏭', 'Fábricas de vacunas')],
    dia: [
      ('8:00', '🧤', 'Se pone bata, guantes y lentes de seguridad.'),
      ('10:00', '🧫', 'Siembra bacterias en una placa de Petri.'),
      ('13:00', '🔬', 'Las observa al microscopio.'),
      ('16:00', '💉', 'Prueba una vacuna nueva en el laboratorio.')
    ],
    mundos: ['Biología', 'Química'],
    reto: (
      '¿Para qué sirve una vacuna?',
      ['Para que el cuerpo aprenda a defenderse', 'Para tener más fuerza', 'Para crecer más rápido'],
      0,
      'La vacuna le enseña al cuerpo a reconocer al microbio antes de enfermarse.'
    ),
    dato: 'En tu cuerpo viven más bacterias que células propias, ¡y muchas te ayudan a digerir la comida!',
  ),
  ProfesionInfo(
    nombre: 'Ciencias Ambientales',
    emoji: '🌎',
    area: 'Biología',
    color: Color(0xFF558B2F),
    escena: EscenaProfesion.naturaleza,
    descripcion: 'Busca soluciones a los problemas del ambiente: contaminación, basura, agua y cambio climático.',
    queHace: ['Mide la calidad del aire, del agua y del suelo.', 'Diseña planes para reducir la basura.', 'Ayuda a comunidades a cuidar sus recursos.'],
    herramientas: [('🧪', 'Kits de análisis de agua'), ('🌡️', 'Sensores de temperatura'), ('📊', 'Gráficas'), ('🗺️', 'Mapas')],
    dondeTrabaja: [('🏞️', 'Ríos y lagos'), ('🏛️', 'Gobierno'), ('🏭', 'Empresas')],
    dia: [
      ('8:00', '🚰', 'Toma muestras de agua de un río.'),
      ('11:00', '🧪', 'Analiza si el agua está limpia.'),
      ('15:00', '♻️', 'Visita una escuela para enseñar a separar basura.'),
      ('17:00', '📊', 'Prepara una gráfica con sus resultados.')
    ],
    mundos: ['Química', 'Biología'],
    reto: (
      '¿Qué ayuda más a reducir la basura?',
      ['Reusar y reciclar', 'Quemar la basura', 'Tirarla en el río'],
      0,
      'Reusar y reciclar evita que la basura llegue a ríos y mares.'
    ),
    dato: 'Una botella de plástico puede tardar cientos de años en desaparecer.',
  ),
  // ---------------- Química ----------------
  ProfesionInfo(
    nombre: 'Química',
    emoji: '⚗️',
    area: 'Química',
    color: Color(0xFF8E24AA),
    escena: EscenaProfesion.laboratorio,
    descripcion: 'Estudia de qué están hechas las cosas y cómo se transforman al mezclarse, calentarse o reaccionar.',
    queHace: ['Mezcla sustancias para crear materiales nuevos.', 'Analiza de qué está hecho un material.', 'Busca formas más limpias de fabricar productos.'],
    herramientas: [('⚗️', 'Matraces'), ('🧪', 'Tubos de ensayo'), ('⚖️', 'Balanza'), ('🥽', 'Lentes de seguridad')],
    dondeTrabaja: [('🧫', 'Laboratorios'), ('🏭', 'Industrias'), ('🏫', 'Universidades')],
    dia: [
      ('8:00', '🥽', 'Se pone bata y lentes de seguridad.'),
      ('10:00', '⚗️', 'Mezcla dos sustancias y observa el cambio de color.'),
      ('13:00', '⚖️', 'Pesa con cuidado el nuevo material.'),
      ('16:00', '📓', 'Anota todo en su bitácora.')
    ],
    mundos: ['Química'],
    reto: (
      'Antes de un experimento, ¿qué es lo más importante?',
      ['Ponerse el equipo de seguridad', 'Probar las sustancias', 'Correr'],
      0,
      'La seguridad va primero: bata, lentes y guantes.'
    ),
    dato: 'Todo lo que existe está hecho de poco más de 100 tipos de átomos.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Química',
    emoji: '🧴',
    area: 'Química',
    color: Color(0xFF8E24AA),
    escena: EscenaProfesion.fabrica,
    descripcion: 'Lleva los experimentos del laboratorio a la fábrica para producir materiales, combustibles, medicinas y alimentos.',
    queHace: ['Diseña plantas para producir sustancias.', 'Cuida que los procesos sean seguros y limpios.', 'Busca reducir la contaminación.'],
    herramientas: [('⚗️', 'Reactores'), ('🌡️', 'Sensores'), ('🧪', 'Laboratorio'), ('📊', 'Gráficas')],
    dondeTrabaja: [('🏭', 'Industria química'), ('⚡', 'Plantas de energía'), ('🍫', 'Fábricas de alimentos')],
    dia: [
      ('8:00', '🏭', 'Revisa los tanques de la planta.'),
      ('10:00', '🌡️', 'Ajusta la temperatura de un reactor.'),
      ('13:00', '🧪', 'Analiza la calidad del producto.'),
      ('16:00', '♻️', 'Diseña cómo reutilizar el agua.')
    ],
    mundos: ['Química'],
    reto: (
      '¿Qué hace una planta química?',
      ['Produce sustancias en gran cantidad', 'Cultiva flores', 'Vende ropa'],
      0,
      'Lo que en el laboratorio se hace en un tubo, en la planta se hace en tanques enormes.'
    ),
    dato: 'El jabón que usas se fabrica con procesos de ingeniería química.',
  ),
  ProfesionInfo(
    nombre: 'Química de alimentos',
    emoji: '🍞',
    area: 'Química',
    color: Color(0xFF8E24AA),
    escena: EscenaProfesion.comida,
    descripcion: 'Estudia de qué están hechos los alimentos y cómo hacer que sean más nutritivos, seguros y sabrosos.',
    queHace: ['Analiza los nutrientes de los alimentos.', 'Busca cómo conservarlos más tiempo sin que se echen a perder.', 'Revisa que la comida sea segura.'],
    herramientas: [('🧪', 'Tubos de ensayo'), ('🌡️', 'Termómetro'), ('⚖️', 'Balanza'), ('🔬', 'Microscopio')],
    dondeTrabaja: [('🏭', 'Fábricas de alimentos'), ('🧫', 'Laboratorios de calidad'), ('🍽️', 'Restaurantes')],
    dia: [
      ('8:00', '🍓', 'Revisa una nueva mermelada.'),
      ('10:00', '🌡️', 'Mide a qué temperatura se conserva mejor.'),
      ('13:00', '🔬', 'Busca microbios en una muestra.'),
      ('16:00', '📋', 'Escribe la etiqueta de nutrientes.')
    ],
    mundos: ['Química', 'Biología'],
    reto: (
      '¿Por qué refrigeramos la leche?',
      ['Para que los microbios crezcan más lento', 'Para que cambie de color', 'Para que pese menos'],
      0,
      'El frío frena a los microbios que echan a perder la comida.'
    ),
    dato: 'La miel bien guardada casi nunca se echa a perder: ¡se ha encontrado miel de miles de años!',
  ),
  ProfesionInfo(
    nombre: 'Química farmacéutica',
    emoji: '💊',
    area: 'Química',
    color: Color(0xFF8E24AA),
    escena: EscenaProfesion.laboratorio,
    descripcion: 'Crea y prueba medicinas para que sean seguras y ayuden a curar enfermedades.',
    queHace: ['Diseña y prepara medicamentos.', 'Prueba que las medicinas funcionen y sean seguras.', 'Orienta a las personas sobre cómo tomarlas.'],
    herramientas: [('💊', 'Medicinas'), ('🧪', 'Tubos de ensayo'), ('⚖️', 'Balanza de precisión'), ('🧤', 'Guantes')],
    dondeTrabaja: [('🏭', 'Laboratorios farmacéuticos'), ('🏥', 'Hospitales'), ('💊', 'Farmacias')],
    dia: [
      ('8:00', '🧤', 'Prepara su área de trabajo limpia.'),
      ('10:00', '⚗️', 'Mezcla los ingredientes de un jarabe.'),
      ('13:00', '🔬', 'Revisa que no tenga microbios.'),
      ('16:00', '💬', 'Explica a una persona cómo tomar su medicina.')
    ],
    mundos: ['Química', 'Biología'],
    reto: (
      '¿Por qué no debemos tomar medicinas sin receta?',
      ['Porque pueden hacer daño si no son las adecuadas', 'Porque saben feo', 'Porque son caras'],
      0,
      'Cada medicina sirve para algo específico y en cierta cantidad.'
    ),
    dato: 'La penicilina, una de las primeras medicinas contra bacterias, se descubrió por un moho.',
  ),
  ProfesionInfo(
    nombre: 'Química Industrial',
    emoji: '🏭',
    area: 'Química',
    color: Color(0xFF8E24AA),
    escena: EscenaProfesion.fabrica,
    descripcion:
        'Usa la química en las fábricas para producir cosas que usamos todos los días, como jabón, pintura, plásticos o papel, con calidad y sin contaminar.',
    queHace: [
      'Revisa que los productos de la fábrica salgan con buena calidad.',
      'Mejora las mezclas para gastar menos energía y agua.',
      'Cuida que los desechos no contaminen.'
    ],
    herramientas: [('⚗️', 'Reactor'), ('🌡️', 'Termómetro'), ('🧪', 'Muestras'), ('🦺', 'Equipo de seguridad')],
    dondeTrabaja: [('🏭', 'Fábricas'), ('🧪', 'Laboratorios de calidad'), ('♻️', 'Plantas de reciclaje')],
    dia: [
      ('7:00', '🦺', 'Se pone casco, lentes y guantes.'),
      ('9:00', '🧪', 'Toma muestras del jabón que se fabrica.'),
      ('12:00', '🌡️', 'Revisa la temperatura de las máquinas.'),
      ('15:00', '♻️', 'Busca cómo reciclar el agua de la fábrica.')
    ],
    mundos: ['Química'],
    reto: (
      'En una fábrica de jabón sobra agua sucia. ¿Qué haría la química industrial?',
      ['Limpiarla para reutilizarla', 'Tirarla al río', 'Esconderla'],
      0,
      'Cuidar el agua es parte del trabajo en una fábrica responsable.'
    ),
    dato: 'Casi todo lo que hay en tu casa pasó por una fábrica donde trabajó alguien de química.',
  ),
  // ---------------- Física ----------------
  ProfesionInfo(
    nombre: 'Física',
    emoji: '⚛️',
    area: 'Física',
    color: Color(0xFF1E88E5),
    escena: EscenaProfesion.atomos,
    descripcion: 'Estudia cómo funciona el universo: la luz, el movimiento, la energía, la electricidad y los átomos.',
    queHace: ['Hace experimentos con luz, imanes y movimiento.', 'Usa las matemáticas para explicar la naturaleza.', 'Ayuda a crear nuevas tecnologías.'],
    herramientas: [('🔭', 'Telescopio'), ('🧲', 'Imanes'), ('💡', 'Láser'), ('🧮', 'Matemáticas')],
    dondeTrabaja: [('🏫', 'Universidades'), ('🔭', 'Observatorios'), ('🧫', 'Laboratorios')],
    dia: [
      ('9:00', '🧲', 'Prepara un experimento con imanes.'),
      ('11:00', '💡', 'Mide la velocidad de la luz en un láser.'),
      ('15:00', '🧮', 'Resuelve ecuaciones en el pizarrón.'),
      ('20:00', '🔭', 'Observa estrellas en el observatorio.')
    ],
    mundos: ['Física'],
    reto: ('¿Por qué las cosas caen al suelo?', ['Por la gravedad', 'Por el viento', 'Por magia'], 0, 'La gravedad jala todo hacia el centro de la Tierra.'),
    dato: 'La luz del Sol tarda unos 8 minutos en llegar a la Tierra.',
  ),
  ProfesionInfo(
    nombre: 'Astrofísica',
    emoji: '🔭',
    area: 'Física',
    color: Color(0xFF3949AB),
    escena: EscenaProfesion.espacio,
    descripcion: 'Estudia las estrellas, los planetas y las galaxias usando la física, para entender cómo nació y cómo funciona el universo.',
    queHace: [
      'Observa el cielo con telescopios grandes.',
      'Calcula qué tan lejos y qué tan grandes son las estrellas.',
      'Busca planetas que giran alrededor de otras estrellas.'
    ],
    herramientas: [('🔭', 'Telescopio'), ('🛰️', 'Satélites'), ('💻', 'Computadora'), ('📷', 'Cámara especial')],
    dondeTrabaja: [('🔭', 'Observatorios'), ('🏫', 'Universidades'), ('🛰️', 'Agencias espaciales')],
    dia: [
      ('16:00', '💻', 'Revisa las imágenes del telescopio de la noche anterior.'),
      ('19:00', '🌅', 'Prepara el telescopio al atardecer.'),
      ('22:00', '🔭', 'Observa una galaxia lejana.'),
      ('3:00', '📝', 'Anota lo que descubrió antes de que salga el Sol.')
    ],
    mundos: ['Física'],
    reto: (
      '¿Por qué los observatorios se construyen en montañas altas?',
      ['Porque hay menos nubes y menos luz de las ciudades', 'Porque hace calor', 'Porque hay más pájaros'],
      0,
      'Arriba el aire es más limpio y el cielo se ve más oscuro.'
    ),
    dato: 'En la Sierra Negra, cerca de Puebla y Veracruz, está uno de los telescopios más grandes de México.',
  ),
  ProfesionInfo(
    nombre: 'Física Cuántica',
    emoji: '⚛️',
    area: 'Física',
    color: Color(0xFF5E35B1),
    escena: EscenaProfesion.atomos,
    descripcion: 'Estudia cómo se comportan las partículas más pequeñas que existen, como los electrones y la luz, que siguen reglas muy sorprendentes.',
    queHace: [
      'Investiga cómo se mueven los electrones y las partículas de luz.',
      'Ayuda a crear computadoras cuánticas, muy rápidas.',
      'Hace experimentos con láseres y frío extremo.'
    ],
    herramientas: [('🔦', 'Láser'), ('❄️', 'Refrigerador ultrafrío'), ('💻', 'Computadora'), ('📐', 'Matemáticas')],
    dondeTrabaja: [('🏫', 'Universidades'), ('🧪', 'Laboratorios de investigación'), ('💻', 'Empresas de tecnología')],
    dia: [
      ('9:00', '📐', 'Resuelve ecuaciones en el pizarrón.'),
      ('11:00', '🔦', 'Prepara un experimento con láser.'),
      ('14:00', '❄️', 'Enfría átomos casi hasta el frío más grande posible.'),
      ('17:00', '👥', 'Comparte resultados con su equipo de todo el mundo.')
    ],
    mundos: ['Física', 'Programación'],
    reto: (
      '¿Qué estudia la física cuántica?',
      ['Las partículas más pequeñas', 'Los árboles del bosque', 'Las recetas de cocina'],
      0,
      'Estudia átomos, electrones y la luz, que siguen reglas muy curiosas.'
    ),
    dato: 'Gracias a la física cuántica existen los láseres, los celulares y los paneles solares.',
  ),
  ProfesionInfo(
    nombre: 'Nanotecnología',
    emoji: '🔹',
    area: 'Física',
    color: Color(0xFF1E88E5),
    escena: EscenaProfesion.atomos,
    descripcion: 'Trabaja con cosas diminutas, del tamaño de los átomos, para crear materiales y aparatos nuevos.',
    queHace: ['Crea materiales súper resistentes y ligeros.', 'Diseña medicinas que llegan justo a donde se necesitan.', 'Mejora pantallas y baterías.'],
    herramientas: [('🔬', 'Microscopio electrónico'), ('⚛️', 'Modelos de átomos'), ('🧪', 'Laboratorio limpio'), ('💻', 'Simulaciones')],
    dondeTrabaja: [('🧫', 'Laboratorios'), ('🏫', 'Universidades'), ('🏭', 'Industria electrónica')],
    dia: [
      ('9:00', '🥼', 'Entra al cuarto limpio con traje especial.'),
      ('11:00', '🔬', 'Observa átomos con el microscopio electrónico.'),
      ('14:00', '⚛️', 'Arma un material nuevo capa por capa.'),
      ('17:00', '💻', 'Simula cómo se comporta.')
    ],
    mundos: ['Física', 'Química'],
    reto: (
      '¿Qué tan pequeño es un nanómetro?',
      ['Muchísimo más delgado que un cabello', 'Como una hormiga', 'Como un lápiz'],
      0,
      'Un cabello mide unos 80 mil nanómetros de grosor.'
    ),
    dato: 'Las alas de algunas mariposas brillan por estructuras de tamaño nano.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Aeroespacial',
    emoji: '🚀',
    area: 'Física',
    color: Color(0xFF1E88E5),
    escena: EscenaProfesion.espacio,
    descripcion: 'Diseña aviones, satélites, cohetes y naves espaciales.',
    queHace: ['Diseña la forma de aviones y cohetes.', 'Calcula cómo vuelan y cómo llegan al espacio.', 'Construye y prueba satélites.'],
    herramientas: [('🚀', 'Cohetes'), ('🛰️', 'Satélites'), ('🌬️', 'Túnel de viento'), ('💻', 'Simulaciones')],
    dondeTrabaja: [('✈️', 'Industria aeronáutica'), ('🛰️', 'Agencias espaciales'), ('🏫', 'Universidades')],
    dia: [
      ('8:00', '🌬️', 'Prueba un ala en el túnel de viento.'),
      ('11:00', '💻', 'Simula el despegue de un cohete.'),
      ('14:00', '🛰️', 'Revisa las piezas de un satélite.'),
      ('17:00', '📡', 'Recibe datos de un satélite en órbita.')
    ],
    mundos: ['Física'],
    reto: (
      '¿Qué necesita un cohete para salir de la Tierra?',
      ['Mucha fuerza para vencer la gravedad', 'Alas grandes', 'Ruedas'],
      0,
      'El cohete empuja gases hacia abajo con mucha fuerza para subir.'
    ),
    dato: 'Hay satélites mexicanos en órbita que ayudan en las comunicaciones.',
  ),
  // ---------------- Electrónica ----------------
  ProfesionInfo(
    nombre: 'Ingeniería Electrónica',
    emoji: '💡',
    area: 'Electrónica',
    color: Color(0xFFEF6C00),
    escena: EscenaProfesion.taller,
    descripcion: 'Diseña circuitos y aparatos electrónicos: celulares, sensores, luces y sistemas de control.',
    queHace: ['Diseña circuitos electrónicos.', 'Prueba y repara aparatos.', 'Crea sensores para casas y ciudades inteligentes.'],
    herramientas: [('🔌', 'Protoboard'), ('📟', 'Multímetro'), ('🔥', 'Cautín'), ('💻', 'Simulador de circuitos')],
    dondeTrabaja: [('🏭', 'Fábricas de electrónicos'), ('🏢', 'Empresas de tecnología'), ('⚡', 'Compañías de energía')],
    dia: [
      ('9:00', '💻', 'Simula un circuito en la computadora.'),
      ('11:00', '🔌', 'Lo arma en una protoboard.'),
      ('14:00', '📟', 'Mide el voltaje con el multímetro.'),
      ('17:00', '💡', 'Celebra que el LED encendió.')
    ],
    mundos: ['Electrónica'],
    reto: (
      '¿Qué protege a un LED de quemarse?',
      ['Una resistencia', 'Más pilas', 'Un cable más largo'],
      0,
      'La resistencia frena la corriente para proteger al LED.'
    ),
    dato: 'Un celular tiene miles de millones de transistores diminutos.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Eléctrica',
    emoji: '🔌',
    area: 'Electrónica',
    color: Color(0xFFF9A825),
    escena: EscenaProfesion.energia,
    descripcion: 'Diseña cómo se produce y cómo llega la electricidad a las casas, escuelas y fábricas, de forma segura.',
    queHace: [
      'Planea las redes de cables que llevan la luz a las comunidades.',
      'Instala paneles solares y generadores.',
      'Revisa que las instalaciones sean seguras.'
    ],
    herramientas: [('🔌', 'Multímetro'), ('🪛', 'Desarmador aislado'), ('☀️', 'Paneles solares'), ('⛑️', 'Casco')],
    dondeTrabaja: [('⚡', 'Centrales eléctricas'), ('🏘️', 'Comunidades'), ('🏭', 'Fábricas')],
    dia: [
      ('8:00', '⛑️', 'Se pone casco y guantes aislantes.'),
      ('10:00', '🔌', 'Mide el voltaje de una instalación.'),
      ('13:00', '☀️', 'Instala paneles solares en una escuela.'),
      ('16:00', '📋', 'Dibuja el plano eléctrico de una casa.')
    ],
    mundos: ['Electrónica', 'Física'],
    reto: (
      '¿Qué usa la ingeniería eléctrica para trabajar con cables sin peligro?',
      ['Guantes y herramientas aisladas', 'Las manos mojadas', 'Herramientas de metal sin protección'],
      0,
      'Los materiales aislantes no dejan pasar la electricidad.'
    ),
    dato: 'La electricidad viaja por los cables casi a la velocidad de la luz.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería Mecatrónica',
    emoji: '🤖',
    area: 'Electrónica',
    color: Color(0xFFEF6C00),
    escena: EscenaProfesion.taller,
    descripcion: 'Une la mecánica, la electrónica y la programación para crear robots y máquinas inteligentes.',
    queHace: ['Diseña y programa robots.', 'Automatiza máquinas en fábricas.', 'Crea prototipos con sensores y motores.'],
    herramientas: [('🤖', 'Robots'), ('🔌', 'Sensores'), ('⚙️', 'Motores'), ('💻', 'Programación')],
    dondeTrabaja: [('🏭', 'Fábricas automatizadas'), ('🚗', 'Industria automotriz'), ('🏥', 'Robótica médica')],
    dia: [
      ('8:00', '🔧', 'Arma el brazo de un robot.'),
      ('10:00', '🔌', 'Conecta los sensores.'),
      ('13:00', '💻', 'Programa sus movimientos.'),
      ('16:00', '🤖', 'Prueba que el robot tome objetos.')
    ],
    mundos: ['Electrónica', 'Programación'],
    reto: (
      '¿Qué necesita un robot para saber que hay un obstáculo?',
      ['Un sensor', 'Una pintura', 'Un adorno'],
      0,
      'Los sensores son los “sentidos” del robot.'
    ),
    dato: 'Algunos robots ayudan a hacer cirugías con mucha precisión.',
  ),
  ProfesionInfo(
    nombre: 'Robótica',
    emoji: '🤖',
    area: 'Electrónica',
    color: Color(0xFFFFB300),
    escena: EscenaProfesion.taller,
    descripcion: 'Diseña, construye y programa robots que ayudan a las personas: en fábricas, en hospitales, en el campo o explorando otros planetas.',
    queHace: ['Arma robots con motores, sensores y circuitos.', 'Los programa para que sigan instrucciones.', 'Prueba que se muevan de forma segura.'],
    herramientas: [('🔧', 'Llaves y desarmadores'), ('⚙️', 'Motores'), ('📡', 'Sensores'), ('💻', 'Computadora')],
    dondeTrabaja: [('🏭', 'Fábricas'), ('🧪', 'Laboratorios'), ('🛰️', 'Agencias espaciales')],
    dia: [
      ('9:00', '🔧', 'Arma el brazo de un robot.'),
      ('11:00', '📡', 'Le pone un sensor para que vea obstáculos.'),
      ('14:00', '💻', 'Programa sus movimientos.'),
      ('16:00', '🏁', 'Lo pone a prueba en una pista.')
    ],
    mundos: ['Electrónica', 'Programación'],
    reto: (
      '¿Qué necesita un robot para no chocar con una pared?',
      ['Un sensor que detecte obstáculos', 'Un sombrero', 'Más pintura'],
      0,
      'Los sensores son como los sentidos del robot.'
    ),
    dato: 'Hay robots que exploran Marte y otros que ayudan a los médicos en las cirugías.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería en Telecomunicaciones',
    emoji: '📡',
    area: 'Electrónica',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.red,
    descripcion: 'Diseña las redes que nos comunican: internet, telefonía, radio, televisión y satélites.',
    queHace: ['Instala antenas y fibra óptica.', 'Diseña redes de internet.', 'Mejora la señal de celulares y radios.'],
    herramientas: [('📡', 'Antenas'), ('🛰️', 'Satélites'), ('🔦', 'Fibra óptica'), ('📟', 'Analizador de señales')],
    dondeTrabaja: [('📶', 'Compañías de telefonía'), ('📺', 'Radio y televisión'), ('🛰️', 'Centros satelitales')],
    dia: [
      ('8:00', '📡', 'Sube a revisar una antena.'),
      ('10:00', '📟', 'Mide la fuerza de la señal.'),
      ('13:00', '🔦', 'Conecta fibra óptica.'),
      ('16:00', '🌐', 'Lleva internet a una comunidad.')
    ],
    mundos: ['Electrónica', 'Programación'],
    reto: (
      '¿Cómo viaja internet por la fibra óptica?',
      ['Como pulsos de luz', 'Como agua', 'Como sonido'],
      0,
      'La fibra óptica lleva la información en forma de luz.'
    ),
    dato: 'Por cables bajo el mar viaja casi todo el internet entre continentes.',
  ),
  // ---------------- Inteligencia Artificial ----------------
  ProfesionInfo(
    nombre: 'Inteligencia artificial',
    emoji: '🧠',
    area: 'Inteligencia Artificial',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.ia,
    descripcion: 'Crea programas que aprenden de datos para reconocer imágenes, entender la voz o ayudar a decidir.',
    queHace: ['Entrena modelos con muchos datos.', 'Revisa que la IA no tenga sesgos.', 'Crea asistentes y herramientas útiles.'],
    herramientas: [('💻', 'Computadora'), ('📊', 'Datos'), ('🧠', 'Redes neuronales'), ('☁️', 'La nube')],
    dondeTrabaja: [('🏢', 'Empresas de tecnología'), ('🏥', 'Hospitales'), ('🏫', 'Universidades')],
    dia: [
      ('9:00', '📊', 'Reúne y limpia datos.'),
      ('11:00', '🏷️', 'Revisa que los datos estén bien etiquetados.'),
      ('14:00', '🧠', 'Entrena una red neuronal.'),
      ('17:00', '🧪', 'Prueba la IA con datos nuevos.')
    ],
    mundos: ['Inteligencia Artificial', 'Programación'],
    reto: (
      '¿De qué aprende una IA?',
      ['De muchos ejemplos (datos)', 'De la nada', 'De la suerte'],
      0,
      'Una IA es tan buena como los datos con los que aprende.'
    ),
    dato: 'Algunas IA ayudan a encontrar enfermedades en imágenes médicas.',
  ),
  ProfesionInfo(
    nombre: 'Ciencia de datos',
    emoji: '📊',
    area: 'Inteligencia Artificial',
    color: Color(0xFFEC407A),
    escena: EscenaProfesion.datos,
    descripcion:
        'Junta y analiza muchísima información para descubrir patrones y ayudar a tomar buenas decisiones, por ejemplo, cuándo va a llover o qué medicina funciona mejor.',
    queHace: ['Reúne datos de encuestas, sensores o internet.', 'Hace gráficas para encontrar patrones.', 'Entrena modelos que predicen lo que puede pasar.'],
    herramientas: [('💻', 'Computadora'), ('📊', 'Gráficas'), ('🗄️', 'Bases de datos'), ('🧮', 'Estadística')],
    dondeTrabaja: [('🏢', 'Empresas'), ('🏥', 'Hospitales'), ('🏛️', 'Gobierno')],
    dia: [
      ('9:00', '🗄️', 'Junta los datos del clima de la semana.'),
      ('11:00', '🧹', 'Limpia los datos que tienen errores.'),
      ('14:00', '📊', 'Hace gráficas para ver los patrones.'),
      ('16:00', '🗣️', 'Explica a su equipo lo que descubrió.')
    ],
    mundos: ['Inteligencia Artificial', 'Programación'],
    reto: (
      'Con los datos de lluvia de muchos años, ¿qué se puede hacer?',
      ['Predecir cuándo conviene sembrar', 'Hacer que llueva', 'Borrar las nubes'],
      0,
      'Los datos ayudan a encontrar patrones y tomar mejores decisiones.'
    ),
    dato: 'Cada día el mundo produce tantos datos que llenarían millones de computadoras.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería en Sistemas Inteligentes',
    emoji: '🧠',
    area: 'Inteligencia Artificial',
    color: Color(0xFFD81B60),
    escena: EscenaProfesion.ia,
    descripcion: 'Crea máquinas y programas que pueden tomar decisiones por sí mismos, como un invernadero que riega solo o un auto que se estaciona solo.',
    queHace: [
      'Combina sensores, circuitos y programas que aprenden.',
      'Diseña sistemas que deciden qué hacer según lo que detectan.',
      'Prueba que esas decisiones sean seguras.'
    ],
    herramientas: [('📡', 'Sensores'), ('🔌', 'Tarjetas electrónicas'), ('💻', 'Computadora'), ('🧠', 'Modelos de IA')],
    dondeTrabaja: [('🏭', 'Fábricas'), ('🌾', 'Campo'), ('🏢', 'Empresas de tecnología')],
    dia: [
      ('9:00', '📡', 'Coloca sensores de humedad en un invernadero.'),
      ('11:00', '💻', 'Programa cuándo se debe regar.'),
      ('14:00', '🧠', 'Entrena al sistema con datos de varios días.'),
      ('16:00', '✅', 'Revisa que las plantas reciban agua a tiempo.')
    ],
    mundos: ['Inteligencia Artificial', 'Electrónica'],
    reto: (
      'Un invernadero inteligente nota que la tierra está seca. ¿Qué hace?',
      ['Riega las plantas', 'Apaga la luz', 'Toca música'],
      0,
      'El sistema usa lo que detecta para decidir qué hacer.'
    ),
    dato: 'Las lavadoras y los refrigeradores modernos ya usan pequeños sistemas inteligentes.',
  ),
  ProfesionInfo(
    nombre: 'Computación Biomédica',
    emoji: '🧬',
    area: 'Inteligencia Artificial',
    color: Color(0xFFAD1457),
    escena: EscenaProfesion.adn,
    descripcion: 'Usa computadoras e inteligencia artificial para estudiar el cuerpo humano, el ADN y las enfermedades, y ayudar a encontrar curas.',
    queHace: [
      'Analiza el ADN con programas de computadora.',
      'Entrena a la IA para reconocer enfermedades en radiografías.',
      'Simula cómo funcionaría una medicina nueva.'
    ],
    herramientas: [('💻', 'Computadora'), ('🧬', 'Datos de ADN'), ('🩻', 'Radiografías'), ('🧠', 'Modelos de IA')],
    dondeTrabaja: [('🏥', 'Hospitales'), ('🏫', 'Universidades'), ('🧪', 'Laboratorios')],
    dia: [
      ('9:00', '🧬', 'Recibe los datos de ADN de un estudio.'),
      ('11:00', '💻', 'Escribe un programa para compararlos.'),
      ('14:00', '🩻', 'Revisa con la IA radiografías de pulmones.'),
      ('16:00', '👩‍⚕️', 'Comparte los resultados con el equipo médico.')
    ],
    mundos: ['Inteligencia Artificial', 'Biología'],
    reto: (
      '¿Cómo ayuda la IA a los médicos?',
      ['Encuentra señales de enfermedad en imágenes', 'Opera sola sin médicos', 'Receta dulces'],
      0,
      'La IA ayuda, pero las decisiones las toma el equipo médico.'
    ),
    dato: 'El ADN de una sola célula, estirado, ¡mediría casi 2 metros!',
  ),
  ProfesionInfo(
    nombre: 'Ciencias de la Computación',
    emoji: '🧮',
    area: 'Inteligencia Artificial',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.computadora,
    descripcion: 'Estudia cómo resolver problemas con algoritmos y cómo funcionan los programas por dentro.',
    queHace: ['Inventa algoritmos rápidos.', 'Estudia qué problemas pueden resolver las computadoras.', 'Crea nuevos lenguajes y herramientas.'],
    herramientas: [('🧮', 'Matemáticas'), ('💻', 'Computadora'), ('📝', 'Pizarrón'), ('🧩', 'Algoritmos')],
    dondeTrabaja: [('🏫', 'Universidades'), ('🏢', 'Empresas de tecnología'), ('🧫', 'Centros de investigación')],
    dia: [
      ('9:00', '📝', 'Dibuja un algoritmo en el pizarrón.'),
      ('11:00', '💻', 'Lo programa y lo prueba.'),
      ('14:00', '⏱️', 'Mide qué tan rápido funciona.'),
      ('17:00', '👩‍🏫', 'Enseña una clase de programación.')
    ],
    mundos: ['Programación', 'Inteligencia Artificial'],
    reto: (
      '¿Qué es un algoritmo?',
      ['Una lista de pasos para resolver algo', 'Un tipo de computadora', 'Un videojuego'],
      0,
      'Las recetas de cocina también son algoritmos.'
    ),
    dato: 'El primer algoritmo para una máquina lo escribió Ada Lovelace hace casi 200 años.',
  ),
  // ---------------- Programación ----------------
  ProfesionInfo(
    nombre: 'Ingeniería de software',
    emoji: '📱',
    area: 'Programación',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.computadora,
    descripcion: 'Crea aplicaciones, páginas web y videojuegos que usamos todos los días.',
    queHace: ['Programa apps y páginas web.', 'Busca y corrige errores (bugs).', 'Trabaja en equipo para crear videojuegos.'],
    herramientas: [('💻', 'Computadora'), ('📱', 'Celular de pruebas'), ('🐞', 'Depurador'), ('🎨', 'Diseño')],
    dondeTrabaja: [('🏢', 'Empresas de software'), ('🏡', 'Desde casa'), ('🎮', 'Estudios de videojuegos')],
    dia: [
      ('9:00', '☕', 'Se reúne con su equipo para planear el día.'),
      ('10:00', '💻', 'Programa una nueva pantalla de la app.'),
      ('14:00', '🐞', 'Encuentra y corrige un bug.'),
      ('17:00', '📱', 'Prueba la app en un celular.')
    ],
    mundos: ['Programación'],
    reto: (
      'Tu app tiene un error. ¿Qué haces?',
      ['Revisar el código paso a paso', 'Tirar la computadora', 'Ignorarlo'],
      0,
      'Depurar es revisar con calma hasta encontrar el error.'
    ),
    dato: 'Algunos videojuegos tienen millones de líneas de código.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería en Sistemas Computacionales',
    emoji: '🗄️',
    area: 'Programación',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.computadora,
    descripcion: 'Organiza y conecta los sistemas informáticos de escuelas, hospitales y empresas para que funcionen bien y seguros.',
    queHace: ['Diseña sistemas para guardar y ordenar información.', 'Conecta computadoras en redes.', 'Protege los datos de ataques.'],
    herramientas: [('💻', 'Computadora'), ('🗄️', 'Servidores'), ('🔒', 'Seguridad'), ('🌐', 'Redes')],
    dondeTrabaja: [('🏢', 'Empresas'), ('🏥', 'Hospitales'), ('🏦', 'Bancos')],
    dia: [
      ('8:00', '🗄️', 'Revisa que los servidores funcionen.'),
      ('10:00', '🔒', 'Actualiza la seguridad del sistema.'),
      ('13:00', '💻', 'Diseña la base de datos de una escuela.'),
      ('16:00', '🤝', 'Explica el sistema a quienes lo usarán.')
    ],
    mundos: ['Programación'],
    reto: (
      '¿Qué es una contraseña segura?',
      ['Una larga, con letras, números y símbolos', 'Tu nombre', '1234'],
      0,
      'Las contraseñas largas y variadas son más difíciles de adivinar.'
    ),
    dato: 'Cada día se envían miles de millones de correos electrónicos en el mundo.',
  ),
  ProfesionInfo(
    nombre: 'Informática',
    emoji: '🖥️',
    area: 'Programación',
    color: Color(0xFF00897B),
    escena: EscenaProfesion.computadora,
    descripcion: 'Organiza y cuida la información y las computadoras de escuelas, hospitales y empresas, y crea programas que facilitan el trabajo.',
    queHace: [
      'Instala y arregla computadoras y redes.',
      'Crea sistemas para guardar información, como calificaciones.',
      'Enseña a las personas a usar la tecnología.'
    ],
    herramientas: [('🖥️', 'Computadora'), ('🌐', 'Red de internet'), ('🗄️', 'Base de datos'), ('🪛', 'Herramientas')],
    dondeTrabaja: [('🏫', 'Escuelas'), ('🏥', 'Hospitales'), ('🏢', 'Oficinas')],
    dia: [
      ('8:00', '🪛', 'Arregla una computadora de la escuela.'),
      ('10:00', '🌐', 'Revisa que funcione el internet.'),
      ('13:00', '🗄️', 'Crea un sistema para guardar las calificaciones.'),
      ('16:00', '👩‍🏫', 'Enseña a los maestros a usarlo.')
    ],
    mundos: ['Programación'],
    reto: (
      'Una escuela pierde sus archivos porque se descompuso la computadora. ¿Qué se pudo hacer?',
      ['Guardar una copia de seguridad', 'Apagar la luz', 'Comprar más sillas'],
      0,
      'Las copias de seguridad protegen la información.'
    ),
    dato: 'La palabra «informática» viene de juntar «información» y «automática».',
  ),
  ProfesionInfo(
    nombre: 'Ciberseguridad',
    emoji: '🔐',
    area: 'Programación',
    color: Color(0xFF00695C),
    escena: EscenaProfesion.red,
    descripcion: 'Protege las computadoras, los celulares y la información de las personas contra ataques, robos y engaños en internet.',
    queHace: ['Busca huecos de seguridad en los programas.', 'Crea contraseñas y candados digitales.', 'Enseña a las personas a cuidarse en internet.'],
    herramientas: [('🔐', 'Cifrado'), ('🛡️', 'Antivirus'), ('💻', 'Computadora'), ('🔍', 'Monitoreo')],
    dondeTrabaja: [('🏦', 'Bancos'), ('🏢', 'Empresas'), ('🏛️', 'Gobierno')],
    dia: [
      ('9:00', '🔍', 'Revisa si alguien intentó entrar sin permiso.'),
      ('11:00', '🔐', 'Cambia los candados digitales de un sistema.'),
      ('14:00', '🛡️', 'Actualiza el antivirus.'),
      ('16:00', '👧', 'Da una plática sobre contraseñas seguras.')
    ],
    mundos: ['Programación'],
    reto: (
      '¿Cuál es la contraseña más segura?',
      ['Una frase larga con números y símbolos', '1234', 'Tu nombre'],
      0,
      'Las contraseñas largas y variadas son más difíciles de adivinar.'
    ),
    dato: 'Nunca compartas tus contraseñas, ni siquiera con tus amigos.',
  ),
  ProfesionInfo(
    nombre: 'Ingeniería en Desarrollo de Videojuegos',
    emoji: '🎮',
    area: 'Programación',
    color: Color(0xFF26A69A),
    escena: EscenaProfesion.computadora,
    descripcion: 'Crea videojuegos: inventa la historia, diseña los personajes y niveles, y los programa para que se puedan jugar.',
    queHace: ['Programa cómo se mueven y saltan los personajes.', 'Diseña niveles con retos divertidos.', 'Prueba el juego y corrige errores.'],
    herramientas: [('💻', 'Computadora'), ('🎮', 'Control'), ('🎨', 'Tableta de dibujo'), ('🎧', 'Audífonos')],
    dondeTrabaja: [('🎮', 'Estudios de videojuegos'), ('🏠', 'Desde casa'), ('🏫', 'Escuelas de juegos educativos')],
    dia: [
      ('10:00', '🎨', 'Dibuja al personaje principal.'),
      ('12:00', '💻', 'Programa que el personaje pueda saltar.'),
      ('15:00', '🎮', 'Juega el nivel para encontrar errores.'),
      ('17:00', '🎧', 'Agrega la música y los sonidos.')
    ],
    mundos: ['Programación', 'Inteligencia Artificial'],
    reto: (
      'En tu juego el personaje atraviesa las paredes. ¿Qué es eso?',
      ['Un error o bug que hay que corregir', 'Una nueva regla', 'Magia'],
      0,
      'Probar el juego ayuda a encontrar y corregir errores.'
    ),
    dato: 'Hay videojuegos que se usan para enseñar ciencia y matemáticas, ¡como esta plataforma!',
  ),
];
