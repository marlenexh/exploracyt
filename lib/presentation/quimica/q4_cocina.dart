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

// ------------------------------------------------------------ ilustración

Paint _grad(Rect r, List<Color> colores, {bool vertical = true, List<double>? stops}) => Paint()
  ..shader = LinearGradient(
          begin: vertical ? Alignment.topCenter : Alignment.centerLeft,
          end: vertical ? Alignment.bottomCenter : Alignment.centerRight,
          colors: colores,
          stops: stops)
      .createShader(r);

Paint _trazo(Color c, double w) => Paint()
  ..color = c
  ..style = PaintingStyle.stroke
  ..strokeWidth = w
  ..strokeCap = StrokeCap.round;

void _sombra(Canvas c, RRect r, {double blur = 6, Offset d = const Offset(3, 5), int alfa = 0x55}) => c.drawRRect(
    r.shift(d),
    Paint()
      ..color = Color.fromARGB(alfa, 0, 0, 0)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur));

void _brillo(Canvas c, Rect r) => c.drawRRect(
    RRect.fromRectAndRadius(Rect.fromLTWH(r.left + 5, r.top + 4, r.width * 0.35, r.height - 8), const Radius.circular(8)),
    _grad(r, const [Color(0x55FFFFFF), Color(0x00FFFFFF)], vertical: false));

/// Letrero de madera o de lámina con el nombre de la estación.
void _letrero(Canvas c, Offset centro, String texto, Color color) {
  textoJuego(c, texto, centro, tam: 9, fondo: color);
}

void _pared(Canvas c, ModeloCocinaComunitaria m) {
  const pared = Rect.fromLTWH(0, 0, anchoJuego, 300);
  c.drawRect(pared, _grad(pared, const [Color(0xFFFFF1DA), Color(0xFFFFE2B8)]));
  // Azulejos de la pared
  final linea = _trazo(const Color(0x22B07A3C), 1);
  for (var y = 30.0; y < 300; y += 22) {
    c.drawLine(Offset(0, y), Offset(anchoJuego, y), linea);
    final des = (y ~/ 22).isEven ? 0.0 : 14.0;
    for (var x = des; x < anchoJuego; x += 28) {
      c.drawLine(Offset(x, y), Offset(x, y + 22), linea);
    }
  }
  // Piso de mosaico en perspectiva
  const piso = Rect.fromLTWH(0, 296, anchoJuego, 54);
  c.drawRect(piso, _grad(piso, const [Color(0xFFB98B63), Color(0xFF8D6142)]));
  final pl = _trazo(const Color(0x33FFFFFF), 1);
  for (var k = -8; k <= 20; k++) {
    final x = k * 40.0;
    c.drawLine(Offset(x, 296), Offset(x + (x - anchoJuego / 2) * 0.5, 350), pl);
  }
  for (final y in [306.0, 320.0, 337.0]) {
    c.drawLine(Offset(0, y), Offset(anchoJuego, y), pl);
  }
  c.drawRect(const Rect.fromLTWH(0, 292, anchoJuego, 6), _p(const Color(0xFF6D4C41)));
  // Luz del momento del día
  final t = m.turnoActual;
  final tinte = switch (t.nombre) {
    'Desayuno' => const Color(0x18FF9800),
    'Cena' => const Color(0x332A1B5C),
    _ => const Color(0x00000000),
  };
  c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(tinte));
  if (m.calor > 0) {
    c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(Color.fromARGB((40 + 20 * math.sin(m.tiempo * 3)).round(), 255, 87, 34)));
  }
}

void _mesa(Canvas c, Rect r) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(10));
  _sombra(c, rr);
  // Cubierta de madera
  c.drawRRect(rr, _grad(r, const [Color(0xFFD7A26C), Color(0xFFB57A45)]));
  final veta = _trazo(const Color(0x338B5A2B), 1.4);
  for (var k = 0; k < 7; k++) {
    final y = r.top + 14 + k * 15.0;
    c.drawPath(
        Path()
          ..moveTo(r.left + 6, y)
          ..cubicTo(r.left + r.width * 0.3, y - 4, r.left + r.width * 0.6, y + 5, r.right - 6, y - 1),
        veta);
  }
  // Canto frontal
  final canto = Rect.fromLTWH(r.left, r.bottom - 10, r.width, 10);
  c.drawRRect(RRect.fromRectAndCorners(canto, bottomLeft: const Radius.circular(10), bottomRight: const Radius.circular(10)),
      _grad(canto, const [Color(0xFF9C6534), Color(0xFF6D4321)]));
  // Canasta de mimbre detrás
  _letrero(c, Offset(r.center.dx, r.top + 8), '🧺 Mesa de llegada', const Color(0xFF8D5A2B));
}

void _refri(Canvas c, Rect r, bool sinLuz, double t) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(12));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFFF5F7FA), Color(0xFFCFD8DC)], vertical: false));
  final dentro = Rect.fromLTWH(r.left + 7, r.top + 18, r.width - 14, r.height - 26);
  c.drawRRect(
      RRect.fromRectAndRadius(dentro, const Radius.circular(6)),
      _grad(dentro, sinLuz ? const [Color(0xFF90A4AE), Color(0xFF607D8B)] : const [Color(0xFFFFFFFF), Color(0xFFD6F0FF), Color(0xFFB3E1FA)],
          stops: sinLuz ? null : const [0, 0.25, 1]));
  // Foco y aire frío
  if (!sinLuz) {
    c.drawCircle(
        Offset(dentro.center.dx, dentro.top + 4),
        14,
        Paint()
          ..color = const Color(0x66FFFDE7)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8));
    for (var k = 0; k < 3; k++) {
      final y = dentro.top + 20 + ((t * 14 + k * 40) % (dentro.height - 20));
      c.drawLine(Offset(dentro.left + 6, y), Offset(dentro.left + 16, y - 3), _trazo(const Color(0x664FC3F7), 2));
    }
  }
  // Repisas de vidrio
  for (var k = 1; k < 4; k++) {
    final y = r.top + 32 + k * 40.0 - 18;
    c.drawRect(Rect.fromLTWH(dentro.left, y, dentro.width, 3), _p(const Color(0x8890CAF9)));
    c.drawLine(Offset(dentro.left, y), Offset(dentro.right, y), _trazo(const Color(0xAAFFFFFF), 1));
  }
  _brillo(c, r);
  // Manija
  c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(r.right - 5, r.top + 26, 4, 46), const Radius.circular(2)), _p(const Color(0xFF90A4AE)));
  _letrero(c, Offset(r.center.dx, r.top + 9), sinLuz ? '💡 Refri sin luz' : '🧊 Refrigerador 4 °C', sinLuz ? const Color(0xFF455A64) : const Color(0xFF0277BD));
}

void _congelador(Canvas c, Rect r, double t) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(12));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFFECEFF1), Color(0xFFB0BEC5)], vertical: false));
  final dentro = Rect.fromLTWH(r.left + 6, r.top + 18, r.width - 12, r.height - 24);
  c.drawRRect(RRect.fromRectAndRadius(dentro, const Radius.circular(6)), _grad(dentro, const [Color(0xFFE8EAF6), Color(0xFF9FA8DA)]));
  // Escarcha en las orillas
  final escarcha = _p(const Color(0xCCFFFFFF));
  for (var k = 0; k < 9; k++) {
    final x = dentro.left + 4 + k * dentro.width / 9;
    c.drawPath(
        Path()
          ..moveTo(x, dentro.top)
          ..lineTo(x + 5, dentro.top + 6 + (k % 3) * 3)
          ..lineTo(x + 10, dentro.top)
          ..close(),
        escarcha);
  }
  for (var k = 0; k < 4; k++) {
    final p = Offset(dentro.left + 12 + k * 22.0, dentro.bottom - 10 - (k.isEven ? 0 : 8));
    final a = t * 0.6 + k;
    for (var j = 0; j < 3; j++) {
      final d = Offset(math.cos(a + j * math.pi / 3), math.sin(a + j * math.pi / 3)) * 4;
      c.drawLine(p - d, p + d, _trazo(const Color(0x99FFFFFF), 1.2));
    }
  }
  _brillo(c, r);
  _letrero(c, Offset(r.center.dx, r.top + 9), '❄️ Congelador −18 °C', const Color(0xFF3949AB));
}

void _deshidratador(Canvas c, Rect r, double t, bool activo) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(10));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFFFFE0A3), Color(0xFFF0A93B)]));
  // Charolas de malla
  for (var k = 0; k < 2; k++) {
    final y = r.top + 30 + k * 22.0;
    c.drawRect(Rect.fromLTWH(r.left + 6, y, r.width - 12, 3), _p(const Color(0xFF8D6E63)));
    for (var x = r.left + 8; x < r.right - 8; x += 6) {
      c.drawLine(Offset(x, y - 2), Offset(x, y + 4), _trazo(const Color(0x558D6E63), 0.8));
    }
  }
  // Aire caliente
  if (activo) {
    for (var k = 0; k < 4; k++) {
      final x = r.left + 16 + k * 22.0;
      final dy = (t * 20 + k * 9) % 20;
      c.drawPath(
          Path()
            ..moveTo(x, r.bottom - 4 - dy)
            ..quadraticBezierTo(x + 4, r.bottom - 10 - dy, x, r.bottom - 16 - dy),
          _trazo(const Color(0x88FF5722), 1.6));
    }
  }
  _letrero(c, Offset(r.center.dx, r.top + 8), '🌞 Deshidratador', const Color(0xFFE65100));
}

void _alacena(Canvas c, Rect r) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(8));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFF9C6B3F), Color(0xFF7A4E2A)], vertical: false));
  final dentro = Rect.fromLTWH(r.left + 7, r.top + 18, r.width - 14, r.height - 25);
  c.drawRect(dentro, _grad(dentro, const [Color(0xFF5D3A1E), Color(0xFF7B5232)]));
  for (var k = 1; k < 4; k++) {
    final y = r.top + 32 + k * 40.0 - 18;
    c.drawRect(Rect.fromLTWH(dentro.left - 2, y, dentro.width + 4, 5), _grad(Rect.fromLTWH(0, y, 1, 5), const [Color(0xFFC08A55), Color(0xFF8D5A2B)]));
  }
  // Frascos de adorno al fondo
  for (var k = 0; k < 3; k++) {
    final f = Rect.fromLTWH(dentro.left + 8 + k * 30.0, dentro.bottom - 26, 16, 22);
    c.drawRRect(RRect.fromRectAndRadius(f, const Radius.circular(4)), _p(const Color(0x33FFFFFF)));
    c.drawRect(Rect.fromLTWH(f.left - 1, f.top - 4, f.width + 2, 5), _p(const Color(0x66D32F2F)));
  }
  _letrero(c, Offset(r.center.dx, r.top + 9), '🥫 Alacena', const Color(0xFF5D4037));
}

void _fregadero(Canvas c, Rect r, double t, bool lavando) {
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(10));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFFF5F5F5), Color(0xFFBDBDBD)]));
  final tarja = Rect.fromLTWH(r.left + 12, r.top + 36, r.width - 24, r.height - 46);
  c.drawRRect(RRect.fromRectAndRadius(tarja, const Radius.circular(10)), _grad(tarja, const [Color(0xFF78909C), Color(0xFFCFD8DC)]));
  // Llave
  final base = Offset(r.center.dx, r.top + 30);
  c.drawPath(
      Path()
        ..moveTo(base.dx - 4, base.dy)
        ..lineTo(base.dx - 4, base.dy - 12)
        ..quadraticBezierTo(base.dx - 4, base.dy - 18, base.dx + 6, base.dy - 18)
        ..lineTo(base.dx + 16, base.dy - 18)
        ..lineTo(base.dx + 16, base.dy - 12),
      _trazo(const Color(0xFF90A4AE), 5));
  final chorro = Rect.fromLTWH(base.dx + 13, base.dy - 12, 6, tarja.center.dy - base.dy + 12);
  c.drawRect(chorro, _grad(chorro, const [Color(0xCC81D4FA), Color(0x8829B6F6)]));
  for (var k = 0; k < 5; k++) {
    final a = t * 2 + k * 1.3;
    c.drawCircle(Offset(tarja.center.dx + math.cos(a) * 22, tarja.center.dy + math.sin(a * 1.3) * 6), lavando ? 4 : 2.5, _trazo(const Color(0xBBFFFFFF), 1.2));
  }
  _letrero(c, Offset(r.center.dx, r.top + 9), '🧼 Lavar y desinfectar', const Color(0xFF00838F));
}

void _estufa(Canvas c) {
  const r = Rect.fromLTWH(128, 268, 264, 28);
  final rr = RRect.fromRectAndRadius(r, const Radius.circular(6));
  _sombra(c, rr);
  c.drawRRect(rr, _grad(r, const [Color(0xFF546E7A), Color(0xFF263238)]));
  for (var k = 0; k < 4; k++) {
    final p = Offset(r.left + 30 + k * 68.0, r.center.dy + 2);
    c.drawCircle(p, 6, _grad(Rect.fromCircle(center: p, radius: 6), const [Color(0xFFECEFF1), Color(0xFF90A4AE)]));
    c.drawLine(p, p.translate(0, -5), _trazo(const Color(0xFF37474F), 2));
  }
}

void _olla(Canvas c, Rect r, OllaCocina o, double t) {
  final centro = r.center.dx;
  final boca = Rect.fromCenter(center: Offset(centro, r.top + 50), width: r.width - 18, height: 18);
  final cuerpo = Rect.fromLTRB(boca.left + 4, boca.center.dy, boca.right - 4, r.bottom - 24);
  // Rejilla del quemador
  c.drawLine(Offset(cuerpo.left - 6, r.bottom - 12), Offset(cuerpo.right + 6, r.bottom - 12), _trazo(const Color(0xFF212121), 3));
  // Cuerpo metálico
  _sombra(c, RRect.fromRectAndRadius(cuerpo, const Radius.circular(8)), blur: 4, d: const Offset(2, 3));
  c.drawRRect(RRect.fromRectAndCorners(cuerpo, bottomLeft: const Radius.circular(12), bottomRight: const Radius.circular(12)),
      _grad(cuerpo, const [Color(0xFF78909C), Color(0xFFECEFF1), Color(0xFFB0BEC5), Color(0xFF607D8B)], vertical: false, stops: const [0, 0.3, 0.6, 1]));
  // Fuego
  if (o.cocinando) {
    for (var j = 0; j < 7; j++) {
      final x = cuerpo.left + 8 + j * (cuerpo.width - 16) / 6;
      final h = 5 + 2.5 * math.sin(t * 14 + j * 1.7);
      c.drawPath(
          Path()
            ..moveTo(x - 5, r.bottom - 8)
            ..quadraticBezierTo(x, r.bottom - 8 - h * 2, x + 5, r.bottom - 8)
            ..close(),
          _grad(Rect.fromLTWH(x - 5, r.bottom - 8 - h * 2, 10, h * 2), const [Color(0xFFFFEB3B), Color(0xFFFF7043), Color(0xFF42A5F5)]));
    }
  }
  // Asas
  for (final x in [cuerpo.left - 8, cuerpo.right + 1]) {
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x, cuerpo.top + 6, 7, 6), const Radius.circular(3)), _p(const Color(0xFF37474F)));
  }
  // Boca de la olla con caldo
  c.drawOval(boca, _p(const Color(0xFF90A4AE)));
  final caldo = boca.deflate(3);
  final colorCaldo = o.dentro.isEmpty
      ? const Color(0xFF546E7A)
      : (o.coccion > 1.25 ? const Color(0xFF3E2723) : Color.lerp(const Color(0xFFFFE082), const Color(0xFFD84315), (o.coccion / 1.25).clamp(0.0, 1.0))!);
  c.drawOval(caldo, _p(colorCaldo));
  // Vapor
  if (o.cocinando) {
    for (var j = 0; j < 3; j++) {
      final f = (t * 0.8 + j / 3) % 1;
      final p = Offset(centro - 20 + j * 20 + math.sin(t * 3 + j) * 4, boca.top - f * 30);
      c.drawCircle(p, 4 + f * 6, _p(Color.fromARGB((120 * (1 - f)).round(), 255, 255, 255)));
    }
  }
}

void _frescura(Canvas c, Offset p, double f, bool echado, double r) {
  c.drawOval(
      Rect.fromCenter(center: p.translate(2, r - 2), width: r * 1.8, height: r * 0.6),
      Paint()
        ..color = const Color(0x44000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3));
  c.drawCircle(p, r, _p(echado ? const Color(0xCCA1887F) : const Color(0xBBFFFFFF)));
  if (!echado) {
    final color = f > 0.6 ? const Color(0xFF43A047) : (f > 0.3 ? const Color(0xFFFFB300) : const Color(0xFFE53935));
    c.drawArc(Rect.fromCircle(center: p, radius: r), -math.pi / 2, math.pi * 2 * f, false, _trazo(color, 3.5));
  }
}

List<Component> capasCocina(ModeloCocinaComunitaria m) => [
      CapaJuego((c) {
        const l = ModeloCocinaComunitaria.lugares;
        final t = m.turnoActual;
        _pared(c, m);
        _mesa(c, l['mesa']!);
        _refri(c, l['refri']!, m.refriFalla > 0, m.tiempo);
        _congelador(c, l['congelador']!, m.tiempo);
        _alacena(c, l['alacena']!);
        _deshidratador(c, l['deshidratador']!, m.tiempo, m.items.any((i) => i.lugar == 'deshidratador' && !i.deshidratado));
        _fregadero(c, l['tabla']!, m.tiempo, m.seleccion?.tipo.lavar ?? false);
        _estufa(c);
        // Bote de basura con pedal
        final b = l['basura']!;
        final bote = Rect.fromLTWH(b.left + 14, b.top + 20, b.width - 28, b.height - 22);
        _sombra(c, RRect.fromRectAndRadius(bote, const Radius.circular(6)));
        c.drawRRect(RRect.fromRectAndRadius(bote, const Radius.circular(6)),
            _grad(bote, const [Color(0xFF388E3C), Color(0xFF81C784), Color(0xFF2E7D32)], vertical: false, stops: const [0, 0.4, 1]));
        c.drawRRect(
            RRect.fromRectAndRadius(Rect.fromLTWH(bote.left - 4, bote.top - 6, bote.width + 8, 8), const Radius.circular(4)), _p(const Color(0xFF1B5E20)));
        dibujarEmoji(c, '♻️', bote.center.translate(0, 4), 18);
        _letrero(c, Offset(b.center.dx, b.top + 8), '🗑️ Basura', const Color(0xFF455A64));
        // Ollas sobre la estufa
        for (var k = 0; k < 2; k++) {
          final r = l['olla$k']!;
          final o = m.ollas[k];
          _olla(c, r, o, m.tiempo);
          if (o.receta != null) {
            textoJuego(c, '${o.receta!.emoji} ${o.receta!.nombre}', Offset(r.center.dx, r.top + 8), tam: 8.5, fondo: const Color(0xFF4E342E));
          }
          if (o.servida) {
            final plato = Offset(r.center.dx, r.top + 44);
            c.drawOval(Rect.fromCenter(center: plato.translate(0, 10), width: 70, height: 20), _p(Colors.white));
            dibujarEmoji(c, o.receta!.emoji, plato, 30);
            textoJuego(c, '✅ ¡Servido!', Offset(r.center.dx, r.bottom - 32), tam: 11, fondo: const Color(0xFF2E7D32));
            continue;
          }
          final receta = o.receta!;
          // Ingredientes dentro de la olla y los que faltan, como fantasmas
          final total = receta.ingredientes.length;
          var j = 0;
          Offset pos(int n) => Offset(r.center.dx + (n - (total - 1) / 2) * 28, r.top + 36);
          for (final i in o.dentro) {
            dibujarEmoji(c, i.tipo.emoji, pos(j++), 22);
          }
          for (final id in o.faltan) {
            final x = pos(j++);
            c.drawCircle(x, 12, _trazo(const Color(0xAAFFFFFF), 1.5));
            c.drawCircle(x, 12, _p(const Color(0x55FFFFFF)));
            dibujarEmoji(c, tiposIngrediente[id]!.emoji, x, 13);
            textoJuego(c, '?', x.translate(9, 9), tam: 8, fondo: const Color(0xFFE53935));
          }
          if (o.cocinando || o.metodo != null) {
            final barra = Rect.fromLTWH(r.left + 10, r.top + 17, r.width - 20, 8);
            c.drawRRect(RRect.fromRectAndRadius(barra, const Radius.circular(5)), _p(const Color(0xFFFFF59D)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * 0.8 / 1.45, barra.top, barra.width * 0.45 / 1.45, barra.height), _p(const Color(0xFF66BB6A)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * 1.25 / 1.45, barra.top, barra.width * 0.2 / 1.45, barra.height), _p(const Color(0xFF6D4C41)));
            c.drawRect(Rect.fromLTWH(barra.left + barra.width * (o.coccion / 1.45).clamp(0.0, 1.0) - 2, barra.top - 3, 4, barra.height + 6),
                _p(const Color(0xFF263238)));
          } else if (o.completa) {
            textoJuego(c, '¡Elige el método abajo!', Offset(r.center.dx, r.bottom - 30), tam: 8.5, fondo: const Color(0xFFE65100));
          }
        }
        // Ingredientes
        for (final i in m.items) {
          if (i == m.arrastrando) continue;
          final p = m.posicion(i);
          if (i == m.seleccion) {
            c.drawCircle(
                p,
                23,
                Paint()
                  ..color = const Color(0xAAFFEB3B)
                  ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4));
          }
          _frescura(c, p, i.frescura, i.echado, 17);
          dibujarEmoji(c, i.deshidratado ? '🟤' : i.tipo.emoji, p, i.deshidratado ? 14 : 23);
          if (i.deshidratado) dibujarEmoji(c, i.tipo.emoji, p.translate(8, 8), 12);
          if (i.echado) {
            for (var k = 0; k < 3; k++) {
              final f = (m.tiempo * 0.7 + k / 3) % 1;
              c.drawCircle(p.translate(-6 + k * 6.0, -14 - f * 14), 2 + f * 2, _p(Color.fromARGB((150 * (1 - f)).round(), 104, 159, 56)));
            }
            dibujarEmoji(c, '🤢', p.translate(12, -12), 13);
          }
          if (i.lavado) dibujarEmoji(c, '✨', p.translate(-13, -13), 10);
          if (i.lugar == 'deshidratador' && !i.deshidratado) {
            c.drawArc(Rect.fromCircle(center: p, radius: 21), -math.pi / 2, math.pi * 2 * (i.secando / 4), false, _trazo(const Color(0xFFFF6F00), 3));
          }
        }
        final a = m.arrastrando, pp = m.puntero;
        if (a != null && pp != null) {
          _frescura(c, pp.translate(0, 6), a.frescura, a.echado, 20);
          dibujarEmoji(c, a.tipo.emoji, pp, 30);
        }
        // Moscas del acontecimiento
        if (m.evento?.id == 'moscas') {
          for (var k = 0; k < 5; k++) {
            final ang = m.tiempo * 3 + k * 1.3;
            dibujarEmoji(c, '🪰', Offset(130 + math.cos(ang) * 90, 90 + math.sin(ang * 1.4) * 40), 14);
          }
        }
        // Comanda del turno, prendida con una tachuela
        c.save();
        c.translate(544, 252);
        c.rotate(-0.04);
        const rec = Rect.fromLTWH(-56, -36, 112, 74);
        _sombra(c, RRect.fromRectAndRadius(rec, const Radius.circular(3)), blur: 4);
        c.drawRect(rec, _grad(rec, const [Color(0xFFFFFDE7), Color(0xFFFFF59D)]));
        for (var y = rec.top + 22; y < rec.bottom; y += 11) {
          c.drawLine(Offset(rec.left + 4, y), Offset(rec.right - 4, y), _trazo(const Color(0x3342A5F5), 1));
        }
        c.drawCircle(Offset(0, rec.top + 3), 5, _p(const Color(0xFFE53935)));
        textoJuego(c, '📋 Comanda', Offset(0, rec.top + 14), tam: 9.5, color: const Color(0xFFBF360C));
        for (var k = 0; k < 2; k++) {
          final r = t.recetas[k];
          textoJuego(c, '${m.ollas[k].servida ? '✅' : r.emoji} ${r.nombre}', Offset(0, rec.top + 34 + k * 20.0), tam: 8, color: const Color(0xFF4E342E));
        }
        c.restore();
        // Estado del día
        textoJuego(c, 'Día ${t.dia} · ${t.emoji} ${t.nombre}', const Offset(130, 14), tam: 12, fondo: const Color(0xFFE65100));
        if (m.calor > 0) textoJuego(c, '🌡️ ¡Ola de calor!', const Offset(300, 14), tam: 11, fondo: const Color(0xFFE53935));
        if (m.refriFalla > 0) textoJuego(c, '💡 Sin luz', const Offset(420, 14), tam: 11, fondo: const Color(0xFF37474F));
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
