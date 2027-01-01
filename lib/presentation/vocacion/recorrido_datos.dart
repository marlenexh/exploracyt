import 'profesiones_datos.dart';

/// Para qué sirve cada herramienta del taller (en palabras para niñas y niños).
const usoHerramienta = <String, String>{
  'Algoritmos': 'Son los pasos ordenados que sigue una computadora para resolver algo.',
  'Analizador de señales': 'Muestra cómo viajan las señales de radio y de teléfono.',
  'Antenas': 'Envían y reciben señales por el aire.',
  'Antivirus': 'Busca programas dañinos y los detiene.',
  'Audífonos': 'Sirven para escuchar y hablar con el equipo sin molestar.',
  'Balanza': 'Mide cuánto pesa cada cosa.',
  'Balanza de precisión': 'Pesa cantidades muy pequeñas, ¡hasta un granito!',
  'Base de datos': 'Guarda mucha información ordenada para encontrarla rápido.',
  'Bases de datos': 'Guardan mucha información ordenada para encontrarla rápido.',
  'Binoculares': 'Ayudan a ver animales y árboles que están lejos.',
  'Bitácora de campo': 'Es un cuaderno para anotar todo lo que se observa.',
  'Brújula': 'Indica el norte para no perderse en el bosque.',
  'Casco': 'Protege la cabeza mientras se trabaja.',
  'Cautín': 'Se calienta para unir piezas electrónicas con soldadura.',
  'Celular de pruebas': 'Sirve para probar que las aplicaciones funcionen bien.',
  'Cifrado': 'Convierte los mensajes en código secreto para protegerlos.',
  'Cinta para medir troncos': 'Mide qué tan grueso es un árbol para saber cuánto creció.',
  'Cohetes': 'Llevan naves y satélites al espacio.',
  'Computadora': 'Sirve para hacer cálculos, programas y guardar información.',
  'Control': 'Sirve para probar y jugar los videojuegos.',
  'Cámara especial': 'Toma fotos de cosas que el ojo no alcanza a ver.',
  'Cámara trampa': 'Toma fotos sola cuando pasa un animal.',
  'Datos': 'Es la información que se estudia para descubrir cosas nuevas.',
  'Datos de ADN': 'Guardan las instrucciones de cómo es cada ser vivo.',
  'Depurador': 'Ayuda a encontrar y arreglar errores en los programas.',
  'Desarmador aislado': 'Tiene mango de plástico para trabajar sin que pase la electricidad.',
  'Diseño': 'Sirve para dibujar cómo se verá un proyecto antes de hacerlo.',
  'Equipo de seguridad': 'Protege el cuerpo mientras se trabaja.',
  'Estadística': 'Ayuda a entender muchos números con promedios y gráficas.',
  'Estetoscopio': 'Sirve para escuchar el corazón y los pulmones.',
  'Fibra óptica': 'Son hilos muy delgados por donde viaja internet con luz.',
  'Gráficas': 'Muestran los datos con barras y líneas para entenderlos fácil.',
  'Guantes': 'Protegen las manos de los químicos y los microbios.',
  'Herramientas': 'Sirven para armar y reparar piezas.',
  'Imanes': 'Atraen metales y ayudan a estudiar las fuerzas.',
  'Impresora 3D': 'Fabrica objetos capa por capa a partir de un diseño.',
  'Kits de análisis de agua': 'Revisan si el agua está limpia o contaminada.',
  'La nube': 'Guarda archivos en computadoras lejanas por internet.',
  'Laboratorio': 'Es el lugar donde se hacen experimentos con cuidado.',
  'Laboratorio limpio': 'Es un cuarto sin polvo para fabricar piezas diminutas.',
  'Lentes de seguridad': 'Protegen los ojos de salpicaduras.',
  'Llaves y desarmadores': 'Sirven para apretar y aflojar tornillos.',
  'Láser': 'Es una luz muy fuerte y precisa para medir y cortar.',
  'Mapas': 'Muestran dónde están los lugares, los ríos y los bosques.',
  'Mapas de satélite': 'Son fotos de la Tierra tomadas desde el espacio.',
  'Matemáticas': 'Ayudan a calcular, medir y resolver problemas.',
  'Matraces': 'Son frascos para mezclar y calentar sustancias.',
  'Medicinas': 'Ayudan a curar o prevenir enfermedades.',
  'Microscopio': 'Hace ver enormes las cosas muy pequeñas, como las bacterias.',
  'Microscopio electrónico': 'Ve cosas todavía más pequeñas, ¡hasta casi los átomos!',
  'Modelos de IA': 'Son programas que aprenden con ejemplos.',
  'Modelos de átomos': 'Sirven para ver cómo están hechas las cosas por dentro.',
  'Monitoreo': 'Vigila que todo funcione bien todo el tiempo.',
  'Motores': 'Hacen que las máquinas y los robots se muevan.',
  'Muestras': 'Son pedacitos que se toman para estudiarlos en el laboratorio.',
  'Multímetro': 'Mide la electricidad que pasa por un circuito.',
  'Paneles solares': 'Convierten la luz del Sol en electricidad.',
  'Pizarrón': 'Sirve para escribir ideas y resolver problemas en equipo.',
  'Placa de Petri': 'Sirve para que crezcan los microbios y poder estudiarlos.',
  'Programación': 'Son las instrucciones que le dicen a la computadora qué hacer.',
  'Programas de diseño': 'Sirven para dibujar piezas y planos en la computadora.',
  'Protoboard': 'Es una tablita para armar circuitos sin soldar.',
  'Prótesis': 'Son partes artificiales que ayudan a las personas a moverse.',
  'Radiografías': 'Son fotos de los huesos por dentro del cuerpo.',
  'Reactor': 'Es un recipiente grande donde se hacen reacciones químicas.',
  'Reactores': 'Son recipientes grandes donde se hacen reacciones químicas.',
  'Red de internet': 'Conecta las computadoras para compartir información.',
  'Redes': 'Conectan computadoras y teléfonos entre sí.',
  'Redes neuronales': 'Son programas que aprenden imitando al cerebro.',
  'Refrigerador ultrafrío': 'Guarda muestras y vacunas muy, muy frías.',
  'Robots': 'Son máquinas que hacen tareas con instrucciones.',
  'Satélites': 'Dan vueltas a la Tierra y envían señales y fotos.',
  'Seguridad': 'Son las reglas y equipos que protegen a las personas y la información.',
  'Sensores': 'Detectan luz, calor o movimiento y avisan a la máquina.',
  'Sensores de temperatura': 'Miden qué tan caliente o frío está algo.',
  'Servidores': 'Son computadoras potentes que guardan páginas y aplicaciones.',
  'Simulaciones': 'Prueban en la computadora cómo funcionaría algo de verdad.',
  'Simulador de circuitos': 'Permite probar un circuito en la computadora antes de armarlo.',
  'Tableta de dibujo': 'Sirve para dibujar personajes y escenarios en la computadora.',
  'Tarjetas electrónicas': 'Son el «cerebro» pequeño de muchos aparatos.',
  'Telescopio': 'Hace ver cerca las estrellas y los planetas.',
  'Termómetro': 'Mide la temperatura.',
  'Tubos de ensayo': 'Son tubitos para guardar y mezclar muestras pequeñas.',
  'Túnel de viento': 'Prueba cómo pasa el aire alrededor de un avión.',
  'Vivero de plantas': 'Es donde crecen las plantitas antes de sembrarlas.',
};

String usoDe(String herramienta) => usoHerramienta[herramienta] ?? 'La uso en mi trabajo todos los días.';

/// Herramientas que usan casi todas las profesiones: no sirven como «equivocadas».
const _generales = {
  'Computadora',
  'Datos',
  'Gráficas',
  'Matemáticas',
  'Seguridad',
  'Equipo de seguridad',
  'Guantes',
  'Lentes de seguridad',
  'Casco',
  'Laboratorio',
  'Muestras',
  'Sensores',
  'Programación',
  'Diseño',
  'Herramientas',
  'Simulaciones',
  'Estadística',
  'Pizarrón',
  'Mapas',
  'Bases de datos',
  'Base de datos',
  'Audífonos',
  'Termómetro',
  'Balanza',
  'Balanza de precisión',
  'Programas de diseño',
  'Redes',
  'Red de internet',
  'La nube',
  'Servidores',
  'Monitoreo',
  'Algoritmos',
  'Sensores de temperatura',
  'Mapas de satélite',
};

int _semilla(String s) => s.codeUnits.fold(7, (a, c) => (a * 31 + c) & 0x7fffffff);

/// Herramientas que no son de la profesión, para que la niña o el niño elija bien.
List<(String, String, String)> distractoresHerramienta(ProfesionInfo p, {int n = 2}) {
  final propias = {for (final h in p.herramientas) h.$2, ..._generales};
  final candidatos = <(String, String, String)>[];
  for (final o in profesiones) {
    if (o.area == p.area) continue;
    for (final h in o.herramientas) {
      if (!propias.contains(h.$2) && !candidatos.any((c) => c.$2 == h.$2)) candidatos.add((h.$1, h.$2, o.nombre));
    }
  }
  final r = _semilla(p.nombre);
  return [for (var i = 0; i < n; i++) candidatos[(r + i * 37) % candidatos.length]];
}

/// Lugares donde la profesión no trabaja, para completar 6 lugares.
List<(String, String)> distractoresLugar(ProfesionInfo p) {
  final propios = {for (final l in p.dondeTrabaja) l.$2};
  const otros = [
    ('🏫', 'Escuelas'),
    ('🚀', 'Agencias espaciales'),
    ('🌽', 'Campo'),
    ('🏥', 'Hospitales'),
    ('🏭', 'Fábricas'),
    ('💻', 'Empresas de software'),
    ('🌳', 'Bosques'),
    ('🔭', 'Observatorios'),
    ('🍳', 'Restaurantes'),
    ('⚡', 'Centrales eléctricas'),
  ];
  final libres = [
    for (final o in otros)
      if (!propios.contains(o.$2) && !(o.$2 == 'Escuelas' && p.area == 'Programación')) o
  ];
  final r = _semilla(p.nombre);
  final faltan = 6 - p.dondeTrabaja.length;
  return [for (var i = 0; i < faltan; i++) libres[(r + i * 3) % libres.length]];
}

/// Tipo de minijuego de «Prueba el trabajo».
enum TipoJuego { tocar, unir, ordenar }

class JuegoProfesion {
  const JuegoProfesion({
    required this.tipo,
    required this.instruccion,
    required this.explicacion,
    this.bueno = '',
    this.malo = '',
    this.nombreBueno = '',
    this.nombreMalo = '',
    this.marco = 'micro',
    this.pasos = const [],
    this.puntos = const [],
  });
  final TipoJuego tipo;
  final String instruccion, explicacion;

  /// Para «tocar»: lo que hay que tocar y lo que hay que evitar.
  final String bueno, malo, nombreBueno, nombreMalo, marco;

  /// Para «ordenar»: los pasos en el orden correcto.
  final List<(String, String)> pasos;

  /// Para «unir»: los puntos (x, y entre 0 y 1, etiqueta) en orden.
  final List<(double, double, String)> puntos;
}

JuegoProfesion juegoDe(ProfesionInfo p) => switch (p.escena) {
      EscenaProfesion.laboratorio || EscenaProfesion.salud || EscenaProfesion.adn => const JuegoProfesion(
          tipo: TipoJuego.tocar,
          instruccion: 'Mira por el microscopio y toca solo las bacterias. ¡Los glóbulos rojos son del cuerpo, déjalos!',
          explicacion: 'Así se sabe qué microbio enferma a una persona y cómo curarla.',
          bueno: '🦠',
          malo: '🔴',
          nombreBueno: 'bacterias',
          nombreMalo: 'glóbulos rojos',
        ),
      EscenaProfesion.comida => const JuegoProfesion(
          tipo: TipoJuego.tocar,
          instruccion: 'Revisa la calidad: toca las manzanas que tienen gusano y deja las frescas.',
          explicacion: 'Revisar la comida evita que llegue a las tiendas algo que enferme a las personas.',
          bueno: '🐛',
          malo: '🍎',
          nombreBueno: 'gusanos',
          nombreMalo: 'manzanas frescas',
          marco: 'banda',
        ),
      EscenaProfesion.naturaleza => const JuegoProfesion(
          tipo: TipoJuego.tocar,
          instruccion: 'Limpia el río: toca la basura y no toques a los peces.',
          explicacion: 'Cuidar los ríos y los bosques protege a los animales y el agua que tomamos.',
          bueno: '🥤',
          malo: '🐟',
          nombreBueno: 'basura',
          nombreMalo: 'peces',
          marco: 'rio',
        ),
      EscenaProfesion.red => const JuegoProfesion(
          tipo: TipoJuego.tocar,
          instruccion: 'Protege la red: toca los virus y deja pasar los mensajes.',
          explicacion: 'Así se cuida que la información llegue completa y segura.',
          bueno: '👾',
          malo: '✉️',
          nombreBueno: 'virus',
          nombreMalo: 'mensajes',
          marco: 'pantalla',
        ),
      EscenaProfesion.espacio => const JuegoProfesion(
          tipo: TipoJuego.unir,
          instruccion: 'Une las estrellas en orden, del 1 al 7, para formar la constelación.',
          explicacion: 'Las constelaciones ayudan a ubicar estrellas y planetas en el cielo.',
          puntos: [(.12, .30, '1'), (.30, .22, '2'), (.46, .34, '3'), (.60, .28, '4'), (.66, .58, '5'), (.86, .64, '6'), (.82, .84, '7')],
        ),
      EscenaProfesion.atomos => const JuegoProfesion(
          tipo: TipoJuego.unir,
          instruccion: 'Sigue al electrón: toca los puntos en orden, del 1 al 6, alrededor del núcleo.',
          explicacion: 'Los electrones se mueven alrededor del núcleo del átomo.',
          puntos: [(.50, .12, '1'), (.84, .32, '2'), (.84, .70, '3'), (.50, .88, '4'), (.16, .70, '5'), (.16, .32, '6')],
        ),
      EscenaProfesion.energia || EscenaProfesion.taller || EscenaProfesion.construccion => const JuegoProfesion(
          tipo: TipoJuego.unir,
          instruccion: 'Conecta el circuito en orden: pila, cable, interruptor y foco.',
          explicacion: 'Con el circuito cerrado, la electricidad llega al foco y se enciende.',
          puntos: [(.14, .70, '🔋'), (.30, .28, '〰️'), (.62, .24, '🔘'), (.86, .62, '💡')],
        ),
      EscenaProfesion.fabrica => const JuegoProfesion(
          tipo: TipoJuego.ordenar,
          instruccion: 'Ordena los pasos para fabricar jabón en la planta.',
          explicacion: 'En las fábricas cada paso va en orden para que el producto salga bien.',
          pasos: [('⚖️', 'Pesar los ingredientes'), ('🥣', 'Mezclar'), ('🔥', 'Calentar'), ('🔍', 'Revisar la calidad'), ('📦', 'Empacar')],
        ),
      EscenaProfesion.ia || EscenaProfesion.cerebro => const JuegoProfesion(
          tipo: TipoJuego.ordenar,
          instruccion: 'Ordena los pasos para enseñarle a una IA a reconocer gatos.',
          explicacion: 'La IA aprende con muchos ejemplos y después se prueba para ver si acierta.',
          pasos: [('📷', 'Juntar fotos de gatos'), ('🏷️', 'Ponerles nombre'), ('🧠', 'Entrenar a la IA'), ('✅', 'Probar si acierta')],
        ),
      EscenaProfesion.datos => const JuegoProfesion(
          tipo: TipoJuego.ordenar,
          instruccion: 'Ordena los pasos para estudiar los datos del clima.',
          explicacion: 'Con los datos ordenados y graficados se pueden tomar buenas decisiones.',
          pasos: [('🌡️', 'Medir la temperatura'), ('🧹', 'Limpiar los datos'), ('📊', 'Hacer una gráfica'), ('💡', 'Decidir')],
        ),
      EscenaProfesion.computadora => const JuegoProfesion(
          tipo: TipoJuego.ordenar,
          instruccion: 'Ordena el programa para que el personaje llegue a la meta.',
          explicacion: 'Un programa es una lista de instrucciones en el orden correcto.',
          pasos: [('▶️', 'Iniciar'), ('➡️', 'Avanzar'), ('⤴️', 'Saltar'), ('➡️', 'Avanzar'), ('🏁', 'Llegar a la meta')],
        ),
    };
