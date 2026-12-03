import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';

/// Química · Tema 4 · Integradora: la cocina comunitaria. Simulación,
/// estrategia y gestión de recursos: preparar la comida de la comunidad,
/// cocinar bien, guardar cada ingrediente donde se conserva y tomar
/// decisiones ante los acontecimientos para que nada se desperdicie.

Paint _p(Color c) => Paint()..color = c;

class TipoIngrediente {
  const TipoIngrediente(this.id, this.nombre, this.emoji, this.rapidez,
      {this.seco = false, this.lavar = false, this.deshidratable = false, this.perecedero = false});
  final String id, nombre, emoji;

  /// Cuánta frescura pierde por segundo a temperatura ambiente.
  final double rapidez;

  /// Granos secos: se guardan en la alacena.
  final bool seco;

  /// Verduras que se lavan y desinfectan antes de usarlas.
  final bool lavar;
  final bool deshidratable;

  /// Se echa a perder rápido fuera del frío.
  final bool perecedero;
}

const tiposIngrediente = {
  'pollo': TipoIngrediente('pollo', 'Pollo', '🍗', 0.010, perecedero: true),
  'pescado': TipoIngrediente('pescado', 'Pescado', '🐟', 0.011, perecedero: true),
  'leche': TipoIngrediente('leche', 'Leche', '🥛', 0.009, perecedero: true),
  'huevo': TipoIngrediente('huevo', 'Huevo', '🥚', 0.003, perecedero: true),
  'jitomate': TipoIngrediente('jitomate', 'Jitomate', '🍅', 0.004, lavar: true, deshidratable: true),
  'lechuga': TipoIngrediente('lechuga', 'Lechuga', '🥬', 0.006, lavar: true, perecedero: true),
  'zanahoria': TipoIngrediente('zanahoria', 'Zanahoria', '🥕', 0.002, lavar: true),
  'platano': TipoIngrediente('platano', 'Plátano', '🍌', 0.006, deshidratable: true),
  'manzana': TipoIngrediente('manzana', 'Manzana', '🍎', 0.004, lavar: true, deshidratable: true),
  'carne': TipoIngrediente('carne', 'Carne', '🥩', 0.010, perecedero: true),
  'queso': TipoIngrediente('queso', 'Queso', '🧀', 0.005, perecedero: true),
  'calabaza': TipoIngrediente('calabaza', 'Calabacita', '🥒', 0.004, lavar: true),
  'pan': TipoIngrediente('pan', 'Pan', '🍞', 0.0035),
  'arroz': TipoIngrediente('arroz', 'Arroz', '🍚', 0.0002, seco: true),
  'frijol': TipoIngrediente('frijol', 'Frijol', '🫘', 0.0002, seco: true),
};

class Ingrediente {
  Ingrediente(this.tipo, this.n, {this.lugar = 'mesa'});
  final TipoIngrediente tipo;
  final int n;
  String lugar;
  double frescura = 1, secando = 0;
  bool lavado = false, deshidratado = false, echado = false;
}

class RecetaCocina {
  const RecetaCocina(this.nombre, this.emoji, this.ingredientes, this.metodo);
  final String nombre, emoji, metodo;
  final List<String> ingredientes;
}

const metodosCocina = ['Hervir', 'Freír', 'Hornear', 'Lavar y desinfectar'];

class TurnoCocina {
  const TurnoCocina(this.nombre, this.emoji, this.recetas, this.entrega, {this.dia = 1});
  final String nombre, emoji;
  final int dia;
  final List<RecetaCocina> recetas;

  /// Ingredientes que llegan al empezar el turno.
  final List<String> entrega;
}

const turnosCocina = [
  TurnoCocina('Desayuno', '🌅', [
    RecetaCocina('Huevos a la mexicana', '🍳', ['huevo', 'huevo', 'jitomate'], 'Freír'),
    RecetaCocina('Leche caliente', '☕', ['leche'], 'Hervir'),
  ], [
    'huevo',
    'huevo',
    'jitomate',
    'jitomate',
    'leche',
    'pollo',
    'zanahoria',
    'arroz',
    'pescado',
    'pan',
    'pan',
    'frijol'
  ]),
  TurnoCocina('Comida', '☀️', [
    RecetaCocina('Caldo de pollo', '🍲', ['pollo', 'zanahoria', 'arroz'], 'Hervir'),
    RecetaCocina('Ensalada', '🥗', ['lechuga', 'jitomate'], 'Lavar y desinfectar'),
  ], [
    'lechuga',
    'platano',
    'platano',
    'platano'
  ]),
  TurnoCocina('Cena', '🌙', [
    RecetaCocina('Pescado al horno', '🐟', ['pescado'], 'Hornear'),
    RecetaCocina('Frijoles de la olla', '🫘', ['frijol'], 'Hervir'),
  ], []),
  TurnoCocina(
      'Desayuno',
      '🌅',
      [
        RecetaCocina('Pan francés', '🍞', ['pan', 'huevo', 'leche'], 'Freír'),
        RecetaCocina('Atole de arroz', '🥣', ['arroz', 'leche'], 'Hervir'),
      ],
      ['pan', 'huevo', 'huevo', 'leche', 'leche', 'arroz', 'carne', 'calabaza', 'queso'],
      dia: 2),
  TurnoCocina(
      'Comida',
      '☀️',
      [
        RecetaCocina('Carne asada', '🥩', ['carne'], 'Freír'),
        RecetaCocina('Calabacitas con queso', '🥒', ['calabaza', 'queso'], 'Hornear'),
      ],
      ['platano', 'platano', 'manzana', 'manzana'],
      dia: 2),
  TurnoCocina(
      'Cena',
      '🌙',
      [
        RecetaCocina('Pastel de plátano', '🎂', ['platano', 'huevo'], 'Hornear'),
        RecetaCocina('Ensalada de fruta', '🍓', ['manzana', 'platano'], 'Lavar y desinfectar'),
      ],
      [],
      dia: 2),
];

class EventoCocina {
  const EventoCocina(this.id, this.turno, this.segundo, this.emoji, this.texto, this.opciones, this.bien, this.mal);
  final String id, emoji, texto, bien, mal;
  final int turno;
  final double segundo;

  /// La primera es la correcta.
  final List<String> opciones;
}

const eventosCocina = [
  EventoCocina(
      'luz',
      0,
      25,
      '💡',
      '¡Se fue la luz! El refrigerador dejó de enfriar. ¿Qué haces?',
      ['Pasar lo perecedero a una hielera con hielo', 'Abrir el refri a cada rato para revisar', 'Dejar todo igual'],
      '¡Bien pensado! En la hielera los alimentos siguen fríos y los microorganismos crecen despacio.',
      'Sin frío, la carne, el pescado y la leche se echarán a perder más rápido. ¡Vigílalos!'),
  EventoCocina(
      'leche_vecina',
      0,
      55,
      '🐄',
      'Una vecina regala leche recién ordeñada (sin pasteurizar). ¿Qué haces con ella?',
      ['Hervirla y luego refrigerarla', 'Guardarla en la alacena', 'Servirla así, cruda'],
      'Al hervirla se eliminan los microorganismos, y el frío la conserva. ¡La guardaste en el refri!',
      'La leche cruda puede tener bacterias: hay que hervirla y luego refrigerarla.'),
  EventoCocina(
      'manzanas',
      1,
      15,
      '🎁',
      'Llegó una caja de manzanas de regalo, pero hoy no se usarán. ¿Qué haces?',
      ['Deshidratarlas en rebanadas', 'Dejarlas en la mesa hasta que se ocupen', 'Lavarlas y dejarlas mojadas'],
      'Sin agua, los microorganismos no crecen: ¡las manzanas secas durarán meses!',
      'Las manzanas quedaron en la mesa y se irán echando a perder. ¡Llévalas al deshidratador!'),
  EventoCocina(
      'pan_moho',
      1,
      45,
      '🍞',
      'Encontraste una pieza de pan con manchas verdes. ¿Qué haces?',
      ['Tirarla y revisar el resto del pan', 'Quitarle la mancha y servirla', 'Tostarla para que se quite'],
      'Correcto: el moho tiene hilitos que no se ven y se extienden dentro del pan.',
      'El moho tiene hilitos invisibles dentro del pan: comerlo puede enfermar a alguien.'),
  EventoCocina(
      'calor',
      1,
      75,
      '🌡️',
      '¡Ola de calor! La cocina está a 35 °C. ¿Qué haces?',
      ['Guardar rápido lo perecedero y tapar los alimentos', 'Dejar todo sobre la mesa', 'Poner los alimentos junto a la estufa'],
      'El calor acelera la descomposición: guardar lo perecedero en frío lo protege.',
      'Con calor los microorganismos crecen muy rápido: ¡los alimentos de la mesa se echan a perder antes!'),
  EventoCocina(
      'arroz',
      2,
      15,
      '🍚',
      'Sobró arroz cocido del caldo. ¿Qué haces con él?',
      ['Enfriarlo pronto y refrigerarlo', 'Dejarlo en la olla toda la noche', 'Guardarlo en la alacena'],
      'Así las bacterias no se multiplican y mañana se puede recalentar.',
      'El arroz cocido a temperatura ambiente se echa a perder en pocas horas.'),
  EventoCocina(
      'moscas',
      2,
      40,
      '🪰',
      'Entraron moscas a la cocina. ¿Qué haces?',
      ['Tapar los alimentos y limpiar las mesas', 'Ignorarlas', 'Echar insecticida sobre la comida'],
      'Las moscas llevan microorganismos: tapar y limpiar protege la comida.',
      'Las moscas llevan microorganismos a los alimentos, y el insecticida sobre la comida es peligroso.'),
  EventoCocina(
      'nino',
      2,
      65,
      '🧒',
      'Un niño pregunta: «¿Por qué el pescado no se sirve crudo?»',
      ['Puede tener microorganismos que el calor elimina', 'Porque se ve feo', 'Por ninguna razón'],
      '¡Exacto! Cocinar bien elimina los microorganismos dañinos.',
      'La cocción elimina microorganismos dañinos: por eso se cocina bien.'),
  EventoCocina(
      'lata',
      3,
      20,
      '🥫',
      'Una lata de chiles está abombada (inflada). ¿Qué haces?',
      ['Tirarla sin abrirla', 'Abrirla y probar un poquito', 'Usarla si huele bien'],
      'Una lata abombada puede tener bacterias peligrosas que producen gas: no se abre ni se prueba.',
      'Una lata abombada puede tener bacterias muy peligrosas. ¡Nunca se prueba!'),
  EventoCocina(
      'fifo',
      3,
      50,
      '📦',
      'Llegó comida nueva y hay alimentos viejos en el refrigerador. ¿Cuáles usas primero?',
      ['Los más viejos: lo primero que entra es lo primero que sale', 'Los nuevos, porque se ven mejor', 'Da igual'],
      'Así nada se queda olvidado hasta echarse a perder.',
      'Si usas primero lo nuevo, lo viejo se olvida y se desperdicia.'),
  EventoCocina(
      'huevo_agua',
      4,
      20,
      '🥚',
      'Encontraste un huevo y no sabes si está fresco. ¿Qué prueba haces?',
      ['Ponerlo en un vaso con agua: si flota, ya no está fresco', 'Agitarlo muy fuerte', 'Dejarlo al sol'],
      'Con el tiempo entra aire al huevo: por eso el huevo viejo flota.',
      'La prueba del agua funciona: el huevo viejo tiene más aire y flota.'),
  EventoCocina(
      'descongelar',
      4,
      45,
      '❄️',
      'Mañana se usará carne congelada. ¿Cómo la descongelas?',
      ['En el refrigerador, desde la noche anterior', 'Sobre la mesa todo el día', 'Al sol en el patio'],
      'Así se descongela sin salir del frío y los microorganismos no crecen.',
      'Fuera del refrigerador la parte de afuera se calienta y los microorganismos crecen.'),
  EventoCocina(
      'sobras',
      5,
      30,
      '🍲',
      'Sobró comida de la cena. ¿Qué haces?',
      ['Guardarla tapada en el refrigerador o compartirla', 'Tirarla a la basura', 'Dejarla en la estufa toda la noche'],
      '¡Cero desperdicio! Mañana se puede recalentar o compartir con quien lo necesite.',
      'La comida que sobra se puede refrigerar o compartir: tirarla o dejarla fuera es desperdicio.'),
];

class OllaCocina {
  RecetaCocina? receta;
  final dentro = <Ingrediente>[];
  String? metodo;
  double coccion = 0;
  bool cocinando = false, servida = false;

  bool get completa => receta != null && dentro.length == receta!.ingredientes.length;
  List<String> get faltan {
    final r = [...?receta?.ingredientes];
    for (final i in dentro) {
      r.remove(i.tipo.id);
    }
    return r;
  }
}

class ModeloCocinaComunitaria extends ModeloJuego {
  static const lugares = {
    'mesa': Rect.fromLTWH(8, 34, 252, 118),
    'refri': Rect.fromLTWH(268, 34, 112, 148),
    'congelador': Rect.fromLTWH(388, 34, 100, 100),
    'alacena': Rect.fromLTWH(496, 34, 106, 148),
    'deshidratador': Rect.fromLTWH(388, 140, 100, 66),
    'tabla': Rect.fromLTWH(8, 162, 118, 86),
    'olla0': Rect.fromLTWH(134, 190, 122, 100),
    'olla1': Rect.fromLTWH(264, 190, 122, 100),
    'basura': Rect.fromLTWH(394, 214, 84, 76),
  };
  static const columnas = {'mesa': 6, 'refri': 3, 'congelador': 2, 'alacena': 2, 'deshidratador': 3};
  static const capacidad = {'mesa': 18, 'refri': 9, 'congelador': 4, 'alacena': 6, 'deshidratador': 3};
  static const nombresLugar = {
    'mesa': 'la mesa',
    'refri': 'el refrigerador',
    'congelador': 'el congelador',
    'alacena': 'la alacena',
    'deshidratador': 'el deshidratador',
  };

  ModeloCocinaComunitaria() {
    reiniciar();
  }

  int turno = 0, _n = 0;
  final items = <Ingrediente>[];
  final ollas = [OllaCocina(), OllaCocina()];
  final eventosHechos = <String>{};
  EventoCocina? evento;
  Ingrediente? seleccion, arrastrando;
  Offset? puntero;
  String? aviso;
  double tiempo = 0, tiempoTurno = 0, pausaTurno = 0, refriFalla = 0, calor = 0, factorCalor = 1;
  int desperdicio = 0, salud = 10, buenas = 0, servidos = 0, gastos = 0, aprovechados = 0;
  final _reemplazos = <(String, double)>[];

  TurnoCocina get turnoActual => turnosCocina[turno];

  @override
  void reiniciar() {
    turno = 0;
    _n = 0;
    items.clear();
    eventosHechos.clear();
    evento = seleccion = arrastrando = null;
    puntero = null;
    aviso = null;
    tiempo = tiempoTurno = pausaTurno = refriFalla = calor = 0;
    factorCalor = 1;
    desperdicio = buenas = servidos = gastos = aprovechados = 0;
    salud = 10;
    _reemplazos.clear();
    _empezarTurno();
  }

  void _empezarTurno() {
    tiempoTurno = 0;
    for (var k = 0; k < 2; k++) {
      final o = ollas[k];
      o.receta = turnoActual.recetas[k];
      o.dentro.clear();
      o
        ..metodo = null
        ..coccion = 0
        ..cocinando = false
        ..servida = false;
    }
    for (final id in turnoActual.entrega) {
      _agregar(id);
    }
  }

  Ingrediente _agregar(String id, {String lugar = 'mesa'}) {
    var l = lugar;
    if (_cuantos(l) >= (capacidad[l] ?? 99)) l = 'mesa';
    final i = Ingrediente(tiposIngrediente[id]!, _n++, lugar: l);
    items.add(i);
    return i;
  }

  int _cuantos(String lugar) => items.where((i) => i.lugar == lugar).length;

  /// Cuántas unidades de ese ingrediente faltan para las recetas que quedan.
  int _necesarios(String id) {
    var n = 0;
    for (var t = turno; t < turnosCocina.length; t++) {
      for (var k = 0; k < 2; k++) {
        if (t == turno) {
          if (!ollas[k].servida) n += ollas[k].faltan.where((x) => x == id).length;
        } else {
          n += turnosCocina[t].recetas[k].ingredientes.where((x) => x == id).length;
        }
      }
    }
    return n;
  }

  int _disponibles(String id) => items.where((i) => i.tipo.id == id && !i.echado && !i.deshidratado).length + _reemplazos.where((r) => r.$1 == id).length;

  void _reponerSiFalta(String id) {
    if (_necesarios(id) > _disponibles(id)) {
      _reemplazos.add((id, 6));
      gastos++;
    }
  }

  double _multiplicador(Ingrediente i) => switch (i.lugar) {
        'refri' => refriFalla > 0 ? factorCalor : 0.12,
        'congelador' => 0.02,
        'alacena' => i.tipo.seco ? 1 : factorCalor * 0.9,
        'deshidratador' => 0.2,
        _ => factorCalor,
      };

  String _ultimo = '';

  /// Flame avanza el juego en cada cuadro: solo se avisa a la pantalla cuando cambia algo visible en los controles o en Zati.
  void _avisar() {
    final clave = '$mensaje|$marcador|${pausaTurno.ceil()}|${ollas.map((o) => '${o.cocinando}${o.coccion >= 0.8}${o.servida}').join()}|$terminado';
    if (clave == _ultimo) return;
    _ultimo = clave;
    notifyListeners();
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (evento != null) return;
    if (pausaTurno > 0) {
      final pendiente = eventosCocina.where((e) => e.turno == turno && !eventosHechos.contains(e.id)).firstOrNull;
      if (pendiente != null) {
        evento = pendiente;
        seleccion = arrastrando = null;
        _avisar();
        return;
      }
      pausaTurno -= dt;
      if (pausaTurno <= 0) {
        if (turno == turnosCocina.length - 1) return _final();
        turno++;
        if (turnoActual.dia != turnosCocina[turno - 1].dia) {
          aviso = '🌙 Pasó la noche. ${_noche()}';
        } else {
          aviso = '${turnoActual.emoji} ¡Empieza el turno de ${turnoActual.nombre.toLowerCase()}!';
        }
        _empezarTurno();
      }
      _avisar();
      return;
    }
    tiempoTurno += dt;
    for (final e in eventosCocina) {
      if (e.turno == turno && e.segundo <= tiempoTurno && !eventosHechos.contains(e.id)) {
        evento = e;
        seleccion = arrastrando = null;
        _avisar();
        return;
      }
    }
    if (refriFalla > 0) refriFalla -= dt;
    if (calor > 0) {
      calor -= dt;
      if (calor <= 0) factorCalor = 1;
    }
    for (final i in [...items]) {
      if (i.echado || i.deshidratado) continue;
      if (i.lugar == 'deshidratador') {
        i.secando += dt;
        if (i.secando >= 4) {
          i.deshidratado = true;
          aprovechados++;
          _reponerSiFalta(i.tipo.id);
          efecto(_posicion(i), const Color(0xFFFFA000), '¡Seco!');
        }
      }
      i.frescura -= i.tipo.rapidez * _multiplicador(i) * dt;
      if (i.frescura <= 0) {
        i
          ..frescura = 0
          ..echado = true;
        desperdicio++;
        aviso =
            '🤢 ${i.tipo.emoji} ${i.tipo.nombre} se echó a perder en ${nombresLugar[i.lugar] ?? 'la cocina'}. Tíralo a la basura y piensa dónde se conserva mejor.';
        efecto(_posicion(i), const Color(0xFF6D4C41), '🤢');
        _reponerSiFalta(i.tipo.id);
      }
    }
    for (var k = 0; k < _reemplazos.length; k++) {
      final (id, t) = _reemplazos[k];
      if (t - dt <= 0) {
        _reemplazos.removeAt(k--);
        _agregar(id);
        aviso = '🛒 Tuvimos que comprar otro ingrediente: ${tiposIngrediente[id]!.emoji} ${tiposIngrediente[id]!.nombre}. ¡Cuesta dinero extra!';
      } else {
        _reemplazos[k] = (id, t - dt);
      }
    }
    for (var k = 0; k < 2; k++) {
      final o = ollas[k];
      if (!o.cocinando) continue;
      o.coccion += dt / (o.metodo == 'Hornear' ? 14 : 11);
      if (o.coccion >= 1.45) {
        desperdicio += o.dentro.length;
        aviso = '🔥 ¡Se quemó ${o.receta!.nombre.toLowerCase()}! Se desperdiciaron los ingredientes. Habrá que prepararlo otra vez.';
        efecto(lugares['olla$k']!.center, const Color(0xFF424242), '¡Se quemó!');
        errores++;
        final ids = o.dentro.map((i) => i.tipo.id).toList();
        o.dentro.clear();
        o
          ..metodo = null
          ..coccion = 0
          ..cocinando = false;
        for (final id in ids) {
          _reponerSiFalta(id);
        }
      }
    }
    _avisar();
  }

  /// Durante la noche, lo que quedó fuera de su lugar se deteriora.
  String _noche() {
    var malos = 0;
    for (final i in items) {
      if (i.echado || i.deshidratado) continue;
      final perdida = switch (i.lugar) {
        'mesa' => i.tipo.seco ? 0.0 : (i.tipo.perecedero ? 1.0 : 0.45),
        'alacena' when i.tipo.perecedero => 1.0,
        'refri' => i.tipo.perecedero ? 0.1 : 0.05,
        _ => 0.0,
      };
      i.frescura -= perdida;
      if (i.frescura <= 0) {
        i
          ..frescura = 0
          ..echado = true;
        desperdicio++;
        malos++;
      }
    }
    for (final i in items.where((i) => i.echado).toList()) {
      _reponerSiFalta(i.tipo.id);
    }
    return malos == 0
        ? '¡Todo estaba bien guardado y amaneció en buen estado! Empieza el día 2.'
        : '🤢 $malos ingrediente${malos == 1 ? '' : 's'} se echó a perder por quedarse fuera de su lugar. Tíralos y empieza el día 2.';
  }

  bool get finDeDia => turno == turnosCocina.length - 1 || turnoActual.dia != turnosCocina[turno + 1].dia;

  /// El jugador decide cuándo seguir: al final del día tiene tiempo para guardar todo.
  void siguienteTurno() {
    if (pausaTurno > 0 && evento == null) pausaTurno = 0.001;
  }

  void _terminarTurno() {
    pausaTurno = finDeDia ? 40 : 10;
    aviso = turno == turnosCocina.length - 1
        ? '🎉 ¡Se sirvió la última cena! Revisemos cómo quedó la cocina…'
        : (turnoActual.dia != turnosCocina[turno + 1].dia
            ? '✅ ¡Cena servida! Antes de dormir, guarda cada ingrediente donde se conserve.'
            : '✅ ¡${turnoActual.nombre} servido! Prepárate para el siguiente turno y guarda lo que sobra.');
  }

  void _final() {
    for (final i in items) {
      if (!i.echado && !i.deshidratado && (i.lugar == 'mesa' || (i.tipo.perecedero && i.lugar == 'alacena'))) {
        // Lo que quedó fuera de su lugar se echará a perder.
        desperdicio++;
      } else if (!i.echado && !i.deshidratado) {
        aprovechados++;
      }
    }
    terminar(true);
  }

  // ---------------------------------------------------------------- acciones

  Offset _posicion(Ingrediente i) {
    final r = lugares[i.lugar] ?? lugares['mesa']!;
    final mismos = items.where((x) => x.lugar == i.lugar).toList();
    final k = mismos.indexOf(i);
    final cols = columnas[i.lugar] ?? 2;
    final dx = (r.width - 16) / cols, dy = i.lugar == 'mesa' ? 36.0 : 40.0;
    return Offset(r.left + 8 + dx * (k % cols + 0.5), r.top + 32 + (k ~/ cols) * dy);
  }

  Offset posicion(Ingrediente i) => _posicion(i);

  Ingrediente? _itemEn(Offset p) {
    for (final i in items.reversed) {
      if ((p - _posicion(i)).distance < 22) return i;
    }
    return null;
  }

  String? lugarEn(Offset p) {
    for (final e in lugares.entries) {
      if (e.value.contains(p)) return e.key;
    }
    return null;
  }

  void mover(Ingrediente i, String destino) {
    if (!jugando || evento != null) return;
    seleccion = null;
    aviso = null;
    if (destino == i.lugar) return notifyListeners();
    if (destino == 'basura') {
      items.remove(i);
      if (!i.echado && !i.deshidratado) {
        desperdicio++;
        aviso = '😮 ¡Tiraste ${i.tipo.nombre.toLowerCase()} en buen estado! Eso es desperdicio.';
        _reponerSiFalta(i.tipo.id);
      } else {
        aviso = i.echado ? '🗑️ Bien: lo que está echado a perder no se debe comer.' : '🗑️ Tiraste fruta seca que estaba bien conservada.';
        if (i.deshidratado) desperdicio++;
      }
      return notifyListeners();
    }
    if (i.echado) {
      aviso = '🤢 ${i.tipo.nombre} está echado a perder: no se puede usar ni guardar. Tíralo a la basura.';
      return notifyListeners();
    }
    if (destino == 'tabla') {
      if (!i.tipo.lavar) {
        aviso = '${i.tipo.emoji} ${i.tipo.nombre} no necesita lavarse en la tabla.';
      } else if (i.lavado) {
        aviso = '${i.tipo.emoji} Ya está lavado y desinfectado.';
      } else {
        i.lavado = true;
        aviso = '🧼 Lavaste y desinfectaste ${i.tipo.nombre.toLowerCase()}: así se quitan tierra y microorganismos.';
        efecto(lugares['tabla']!.center, const Color(0xFF29B6F6), '🫧');
      }
      return notifyListeners();
    }
    if (destino.startsWith('olla')) {
      final o = ollas[int.parse(destino.substring(4))];
      if (o.servida || o.cocinando) {
        aviso = 'Esa olla ya está ocupada.';
      } else if (i.deshidratado) {
        aviso = 'La fruta seca es para guardarla, no para estas recetas.';
      } else if (!o.faltan.contains(i.tipo.id)) {
        aviso = '🤔 ${o.receta!.nombre} no lleva ${i.tipo.nombre.toLowerCase()}. Revisa la receta.';
      } else if (i.tipo.lavar && !i.lavado) {
        aviso = '🧼 Primero lava y desinfecta ${i.tipo.nombre.toLowerCase()} en la tabla.';
      } else {
        items.remove(i);
        i.lugar = destino;
        o.dentro.add(i);
        efecto(lugares[destino]!.center, const Color(0xFFFFCA28));
        if (o.completa) aviso = '${o.receta!.emoji} ¡Ingredientes listos para ${o.receta!.nombre.toLowerCase()}! Elige cómo se prepara.';
      }
      return notifyListeners();
    }
    if (destino == 'deshidratador' && !i.tipo.deshidratable) {
      aviso = '🤔 ${i.tipo.nombre} no se conserva deshidratándolo aquí. Busca otro lugar.';
      return notifyListeners();
    }
    if (_cuantos(destino) >= (capacidad[destino] ?? 0)) {
      aviso = '📦 ¡${nombresLugar[destino]} está lleno${destino == 'alacena' || destino == 'mesa' ? 'a' : ''}! Usa otro lugar o cocina algo.';
      return notifyListeners();
    }
    i.lugar = destino;
    if (destino != 'deshidratador') i.secando = 0;
    aviso = switch (destino) {
      'refri' when i.tipo.seco => '🤔 Los granos secos se guardan en la alacena: en el refri ocupan espacio y toman humedad.',
      'refri' => '🧊 ${i.tipo.nombre} en el refrigerador: el frío frena a los microorganismos.',
      'congelador' => '❄️ ${i.tipo.nombre} congelado: durará muchísimo.',
      'alacena' when i.tipo.perecedero => '⚠️ ${i.tipo.nombre} se echa a perder rápido fuera del frío.',
      'alacena' => '🥫 ${i.tipo.nombre} en la alacena: un lugar fresco y seco.',
      'deshidratador' => '🌞 Deshidratando ${i.tipo.nombre.toLowerCase()}: sin agua, los microorganismos no crecen.',
      _ => null,
    };
    notifyListeners();
  }

  void tocar(Offset p) {
    if (!jugando || evento != null) return;
    final s = seleccion;
    final l = lugarEn(p);
    if (s != null && l != null && l != s.lugar) return mover(s, l);
    final i = _itemEn(p);
    seleccion = i == null || i == s ? null : i;
    if (i != null && i != s) {
      aviso = '${i.tipo.emoji} ${i.tipo.nombre}${i.echado ? ' (echado a perder)' : ''}: frescura ${(i.frescura * 100).round()}%. Toca a dónde llevarlo.';
    }
    notifyListeners();
  }

  void arrastrar(Offset p) {
    if (!jugando || evento != null) return;
    if (puntero == null) arrastrando = _itemEn(p);
    puntero = p;
    notifyListeners();
  }

  void soltar() {
    final i = arrastrando, p = puntero;
    arrastrando = null;
    puntero = null;
    if (i != null && p != null) {
      final l = lugarEn(p);
      if (l != null && l != i.lugar) return mover(i, l);
      seleccion = i;
    }
    notifyListeners();
  }

  void elegirMetodo(int k, String metodo) {
    final o = ollas[k];
    if (!jugando || evento != null || !o.completa || o.metodo != null) return;
    final r = o.receta!;
    if (metodo != r.metodo) {
      errores++;
      aviso = switch (metodo) {
        'Lavar y desinfectar' => '🤔 ${r.nombre} lleva ingredientes que se deben cocinar para ser seguros.',
        _ when r.metodo == 'Lavar y desinfectar' => '🤔 ${r.nombre} se come fresca: solo se lava y desinfecta, no se cocina.',
        _ => '🤔 ${r.nombre} no se prepara así. Piensa en el método de cocción correcto.',
      };
      return notifyListeners();
    }
    HapticFeedback.mediumImpact();
    o.metodo = metodo;
    if (metodo == 'Lavar y desinfectar') {
      _servir(k, '🥗 ¡${r.nombre} servida! Lavar y desinfectar las verduras crudas elimina microorganismos.');
    } else {
      o.cocinando = true;
      aviso = '🔥 Cocinando ${r.nombre.toLowerCase()}… sírvelo cuando la barra esté en verde.';
    }
    notifyListeners();
  }

  void servir(int k) {
    final o = ollas[k];
    if (!jugando || evento != null || !o.cocinando) return;
    if (o.coccion < 0.8) {
      errores++;
      aviso = '🛑 ¡Aún está crudo! Servirlo así podría enfermar a alguien. Espera a que la barra llegue al verde.';
      return notifyListeners();
    }
    _servir(k, '${o.receta!.emoji} ¡${o.receta!.nombre} en su punto! El calor eliminó a los microorganismos.');
  }

  void _servir(int k, String texto) {
    final o = ollas[k];
    o
      ..cocinando = false
      ..servida = true;
    servidos++;
    aviso = texto;
    efecto(lugares['olla$k']!.center, const Color(0xFF66BB6A), '¡Servido!');
    if (ollas.every((x) => x.servida)) _terminarTurno();
    notifyListeners();
  }

  void responder(String r) {
    final e = evento;
    if (e == null) return;
    final bien = r == e.opciones.first;
    eventosHechos.add(e.id);
    evento = null;
    if (bien) {
      buenas++;
    } else {
      errores++;
    }
    switch (e.id) {
      case 'luz':
        if (!bien) refriFalla = 45;
      case 'leche_vecina':
        if (bien) {
          _agregar('leche', lugar: 'refri');
        } else if (r == e.opciones[1]) {
          _agregar('leche', lugar: 'alacena');
        } else {
          salud -= 2;
        }
      case 'manzanas':
        for (var k = 0; k < 3; k++) {
          final m = _agregar('manzana', lugar: bien ? 'deshidratador' : 'mesa');
          if (bien && m.lugar == 'deshidratador') {
            m.deshidratado = true;
            aprovechados++;
          }
        }
      case 'pan_moho':
        final pan = items.where((i) => i.tipo.id == 'pan' && !i.echado).firstOrNull;
        if (pan != null) items.remove(pan);
        if (!bien) salud -= 2;
      case 'calor':
        calor = 40;
        factorCalor = bien ? 1.3 : 2.2;
      case 'arroz':
      case 'moscas':
        if (!bien) salud -= r == e.opciones[2] && e.id == 'moscas' ? 2 : 1;
      case 'lata':
        if (!bien) salud -= 3;
      case 'descongelar':
        if (!bien) salud -= 1;
      case 'sobras':
        if (r == e.opciones[1]) {
          desperdicio += 2;
        } else if (!bien) {
          salud -= 1;
        } else {
          aprovechados += 2;
        }
      case 'nino':
      case 'fifo':
      case 'huevo_agua':
        break;
    }
    salud = salud.clamp(0, 10);
    aviso = '${bien ? '✅' : '⚠️'} ${bien ? e.bien : e.mal}';
    efecto(const Offset(304, 120), bien ? const Color(0xFF66BB6A) : const Color(0xFFE53935), bien ? '¡Buena decisión!' : '¡Cuidado!');
    notifyListeners();
  }

  @override
  int get estrellas {
    final puntaje = desperdicio + errores + (10 - salud);
    return puntaje <= 4 ? 3 : (puntaje <= 9 ? 2 : 1);
  }

  @override
  String get marcador =>
      '🍽️ Platillos: $servidos/${turnosCocina.length * 2}\n🗑️ Desperdicio: $desperdicio\n💪 Salud: $salud/10\n✅ Decisiones: $buenas/${eventosCocina.length}${gastos > 0 ? '\n🛒 Compras extra: $gastos' : ''}';

  @override
  String get mensaje {
    if (terminado) {
      return '¡La comunidad comió delicioso! Se sirvieron $servidos platillos, se aprovecharon $aprovechados ingredientes y se desperdiciaron $desperdicio. ${desperdicio <= 2 ? '¡Casi nada se desperdició!' : 'La próxima vez guarda antes lo perecedero.'}';
    }
    if (!jugando) {
      return '¡Explorador! Hoy prepararemos una deliciosa comida para nuestra comunidad. Tenemos muchos ingredientes, pero debemos descubrir cuáles podemos utilizar, cómo cocinarlos y cómo conservar los que nos sobren. ¡Utiliza tus conocimientos de química para que ningún alimento se desperdicie!';
    }
    final e = evento;
    if (e != null) return '${e.emoji} ${e.texto}';
    if (aviso != null) return aviso!;
    final t = turnoActual;
    return '${t.emoji} ${t.nombre}: prepara ${t.recetas.map((r) => r.nombre.toLowerCase()).join(' y ')}. Lleva los ingredientes a las ollas y guarda los demás donde se conserven.';
  }
}

void _frescura(Canvas c, Offset p, double f, bool echado, double r) {
  c.drawCircle(p, r, _p(echado ? const Color(0xFFBCAAA4) : Colors.white));
  if (!echado) {
    final color = f > 0.6 ? const Color(0xFF66BB6A) : (f > 0.3 ? const Color(0xFFFFCA28) : const Color(0xFFE53935));
    c.drawArc(
        Rect.fromCircle(center: p, radius: r),
        -math.pi / 2,
        math.pi * 2 * f,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
  }
}

void _estacion(Canvas c, Rect r, Color fondo, Color borde, String titulo) {
  c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(12)), _p(fondo));
  c.drawRRect(
      RRect.fromRectAndRadius(r, const Radius.circular(12)),
      Paint()
        ..color = borde
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3);
  textoJuego(c, titulo, Offset(r.center.dx, r.top + 10), tam: 9.5, fondo: borde);
}

List<Component> capasCocina(ModeloCocinaComunitaria m) => [
      CapaJuego((c) {
        const l = ModeloCocinaComunitaria.lugares;
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFFFF3E0)));
        c.drawRect(const Rect.fromLTWH(0, 296, anchoJuego, 54), _p(const Color(0xFFBCAAA4)));
        final t = m.turnoActual;
        textoJuego(c, 'Día ${t.dia} · ${t.emoji} ${t.nombre}', const Offset(130, 14), tam: 12, fondo: const Color(0xFFE65100));
        if (m.calor > 0) textoJuego(c, '🌡️ ¡Ola de calor!', const Offset(300, 14), tam: 11, fondo: const Color(0xFFE53935));
        if (m.refriFalla > 0) textoJuego(c, '💡 Sin luz', const Offset(420, 14), tam: 11, fondo: const Color(0xFF37474F));
        _estacion(c, l['mesa']!, const Color(0xFFD7CCC8), const Color(0xFF8D6E63), 'Mesa de llegada');
        _estacion(c, l['refri']!, m.refriFalla > 0 ? const Color(0xFFECEFF1) : const Color(0xFFB3E5FC), const Color(0xFF0288D1), '🧊 Refrigerador 4 °C');
        _estacion(c, l['congelador']!, const Color(0xFFC5CAE9), const Color(0xFF3949AB), '❄️ Congelador');
        _estacion(c, l['alacena']!, const Color(0xFFFFE0B2), const Color(0xFF6D4C41), '🥫 Alacena');
        _estacion(c, l['deshidratador']!, const Color(0xFFFFECB3), const Color(0xFFFFA000), '🌞 Deshidratador');
        _estacion(c, l['tabla']!, const Color(0xFFE1F5FE), const Color(0xFF00838F), '🧼 Lavar');
        dibujarEmoji(c, '🚰', l['tabla']!.center.translate(0, 10), 34);
        _estacion(c, l['basura']!, const Color(0xFFCFD8DC), const Color(0xFF546E7A), '🗑️ Basura');
        dibujarEmoji(c, '🗑️', l['basura']!.center.translate(0, 8), 34);
        // Ollas sobre la estufa
        for (var k = 0; k < 2; k++) {
          final r = l['olla$k']!;
          final o = m.ollas[k];
          _estacion(c, r, const Color(0xFF90A4AE), const Color(0xFF37474F), '${o.receta?.emoji ?? ''} ${o.receta?.nombre ?? ''}');
          if (o.cocinando) {
            for (var j = 0; j < 4; j++) {
              final h = 6 + 4 * math.sin(m.tiempo * 12 + j);
              c.drawPath(
                  Path()
                    ..moveTo(r.left + 20 + j * 26 - 5, r.bottom - 4)
                    ..quadraticBezierTo(r.left + 20 + j * 26, r.bottom - 4 - h * 2, r.left + 20 + j * 26 + 5, r.bottom - 4)
                    ..close(),
                  _p(j.isEven ? const Color(0xFF42A5F5) : const Color(0xFFFF7043)));
            }
          }
          if (o.servida) {
            textoJuego(c, '✅ ¡Servido!', r.center, tam: 13, fondo: const Color(0xFF2E7D32));
            continue;
          }
          final receta = o.receta!;
          // Ingredientes de la receta: los que ya están, en color; los que faltan, en gris
          final faltan = o.faltan;
          var j = 0;
          for (final i in o.dentro) {
            dibujarEmoji(c, i.tipo.emoji, Offset(r.left + 20 + j++ * 28.0, r.top + 40), 22);
          }
          for (final id in faltan) {
            final x = Offset(r.left + 20 + j++ * 28.0, r.top + 40);
            c.drawCircle(x, 12, _p(const Color(0x66FFFFFF)));
            dibujarEmoji(c, tiposIngrediente[id]!.emoji, x, 14);
            textoJuego(c, '?', x.translate(9, 9), tam: 8, fondo: const Color(0xFFE53935));
          }
          if (o.cocinando || o.metodo != null) {
            final barra = Rect.fromLTWH(r.left + 8, r.top + 62, r.width - 16, 12);
            c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(6)), _p(const Color(0xFFFFF59D)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * 0.8 / 1.45, barra.top, barra.width * 0.45 / 1.45, barra.height), _p(const Color(0xFF66BB6A)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * 1.25 / 1.45, barra.top, barra.width * 0.2 / 1.45, barra.height), _p(const Color(0xFF6D4C41)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * (o.coccion / 1.45).clamp(0.0, 1.0) - 2, barra.top - 3, 4, barra.height + 6),
                _p(const Color(0xFF263238)));
            textoJuego(c, '${o.metodo}', Offset(r.center.dx, r.bottom - 12), tam: 9, fondo: const Color(0xAA000000));
          } else if (o.completa) {
            textoJuego(c, '¡Elige el método abajo!', Offset(r.center.dx, r.bottom - 14), tam: 9, fondo: const Color(0xFFE65100));
          } else {
            textoJuego(c, receta.metodo == 'Lavar y desinfectar' ? 'Verduras lavadas' : 'Faltan ingredientes', Offset(r.center.dx, r.bottom - 14),
                tam: 8.5, fondo: const Color(0xAA000000));
          }
        }
        // Ingredientes
        for (final i in m.items) {
          if (i == m.arrastrando) continue;
          final p = m.posicion(i);
          if (i == m.seleccion) c.drawCircle(p, 24, _p(const Color(0xAAFFEB3B)));
          _frescura(c, p, i.frescura, i.echado, 18);
          dibujarEmoji(c, i.deshidratado ? '🟤' : i.tipo.emoji, p, i.deshidratado ? 14 : 24);
          if (i.deshidratado) dibujarEmoji(c, i.tipo.emoji, p.translate(8, 8), 12);
          if (i.echado) dibujarEmoji(c, '🤢', p.translate(12, -12), 14);
          if (i.lavado) dibujarEmoji(c, '🫧', p.translate(-13, -13), 11);
          if (i.lugar == 'deshidratador' && !i.deshidratado) {
            c.drawArc(
                Rect.fromCircle(center: p, radius: 22),
                -math.pi / 2,
                math.pi * 2 * (i.secando / 4),
                false,
                Paint()
                  ..color = const Color(0xFFFF6F00)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3);
          }
        }
        final a = m.arrastrando, pp = m.puntero;
        if (a != null && pp != null) {
          _frescura(c, pp, a.frescura, a.echado, 20);
          dibujarEmoji(c, a.tipo.emoji, pp, 28);
        }
        // Moscas del acontecimiento
        if (m.evento?.id == 'moscas') {
          for (var k = 0; k < 5; k++) {
            final ang = m.tiempo * 3 + k * 1.3;
            dibujarEmoji(c, '🪰', Offset(130 + math.cos(ang) * 90, 90 + math.sin(ang * 1.4) * 40), 14);
          }
        }
        // Recetario del turno
        const rec = Rect.fromLTWH(486, 214, 116, 76);
        c.drawRRect(RRect.fromRectAndRadius(rec, const Radius.circular(10)), _p(Colors.white));
        textoJuego(c, '📋 Menú', Offset(rec.center.dx, rec.top + 10), tam: 10, color: const Color(0xFFE65100));
        for (var k = 0; k < 2; k++) {
          final r = t.recetas[k];
          textoJuego(c, '${m.ollas[k].servida ? '✅' : r.emoji} ${r.nombre}', Offset(rec.center.dx, rec.top + 30 + k * 22.0),
              tam: 8.5, color: const Color(0xFF4E342E));
        }
        // Estufa
        c.drawRect(const Rect.fromLTWH(134, 290, 252, 6), _p(const Color(0xFF455A64)));
      }),
    ];

Widget juegoCocinaComunitaria(String actividad, {Color color = const Color(0xFF6A1B9A)}) => PantallaMiniJuego<ModeloCocinaComunitaria>(
      actividad: actividad,
      titulo: 'La cocina comunitaria',
      seccion: 'Integradora',
      color: color,
      crearModelo: ModeloCocinaComunitaria.new,
      capas: capasCocina,
      aprendizaje:
          'Cocinar bien elimina microorganismos, guardar cada alimento en su lugar frena la descomposición y conservar lo que sobra evita el desperdicio.',
      alTocar: (m, p) => m.tocar(p),
      alArrastrar: (m, p) => m.arrastrar(p),
      alSoltar: (m) => m.soltar(),
      control: AccionControl.arrastrar,
      meta: 'cada ingrediente a una olla o a donde se conserve.',
      controles: (context, m) {
        if (!m.jugando) return const SizedBox();
        final e = m.evento;
        if (e != null) {
          final opciones = [...e.opciones]..sort();
          return Wrap(spacing: 4, runSpacing: 4, children: [
            for (final o in opciones) ChipEle(texto: o, activo: true, color: const Color(0xFF6A1B9A), onTap: () => m.responder(o)),
          ]);
        }
        if (m.pausaTurno > 0) {
          return Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text('${m.finDeDia ? '🧺 Guarda lo que sobró' : '⏳ Siguiente turno'} · ${m.pausaTurno.ceil()} s',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
            ChipEle(
                texto: m.turno == turnosCocina.length - 1 ? '🏁 Terminar' : (m.finDeDia ? '🌙 Ir a dormir' : '▶ Siguiente turno'),
                activo: true,
                color: const Color(0xFF6A1B9A),
                onTap: m.siguienteTurno),
          ]);
        }
        return Wrap(spacing: 4, runSpacing: 4, children: [
          for (var k = 0; k < 2; k++)
            if (m.ollas[k].completa && m.ollas[k].metodo == null && !m.ollas[k].servida) ...[
              Text('${m.ollas[k].receta!.emoji}:', style: const TextStyle(fontSize: 18)),
              for (final mt in metodosCocina) ChipEle(texto: mt, activo: true, color: const Color(0xFFE65100), onTap: () => m.elegirMetodo(k, mt)),
            ] else if (m.ollas[k].cocinando)
              Parpadeo(
                activo: m.ollas[k].coccion >= 0.8,
                periodo: const Duration(milliseconds: 900),
                child: ChipEle(
                    texto: '🍽️ Servir ${m.ollas[k].receta!.nombre.toLowerCase()}',
                    activo: m.ollas[k].coccion >= 0.8,
                    color: const Color(0xFF2E7D32),
                    onTap: () => m.servir(k)),
              ),
        ]);
      },
    );
