import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/motor.dart' show Emoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../ciencia/control_dispositivo.dart';
import '../ciencia/visor_3d.dart';

/// Química · Tema 1 · Reto final: construye tu casa completa con bloques 3D
/// (piso, paredes, techo, ventanas, puerta, tubería, cortinas, muebles y
/// patio). Al elegir cada material se pregunta qué propiedad tiene y al final
/// se analiza si la casa cuida o contamina el ambiente.

const propDureza = 'Dureza';
const propFlexible = 'Flexibilidad';
const propPermeable = 'Permeabilidad';
const propImpermeable = 'Impermeabilidad';
const propiedadesCasa = [propDureza, propFlexible, propPermeable, propImpermeable];

/// Cómo se dibuja cada pieza en 3D.
enum FormaCasa { bloque, vidrio, tubo, cortina, cama, mesa, silla, sofa, maceta, tinaco }

class ItemCasa {
  const ItemCasa(this.id, this.categoria, this.nombre, this.emoji, this.color, this.forma, this.propiedad, this.eco, this.nota);
  final String id, categoria, nombre, emoji;
  final Color color;
  final FormaCasa forma;
  final String propiedad;

  /// 1 = cuida el ambiente · 0 = neutral · -1 = contamina o es poco ético.
  final int eco;
  final String nota;

  bool get solido => forma == FormaCasa.bloque || forma == FormaCasa.vidrio;
}

class CategoriaCasa {
  const CategoriaCasa(this.id, this.nombre, this.emoji, this.necesita, this.items, {this.minimo = 1});
  final String id, nombre, emoji, necesita;
  final List<ItemCasa> items;

  /// Piezas mínimas para considerar terminada esta parte de la casa.
  final int minimo;
}

const categoriasCasa = [
  CategoriaCasa(
      'piso',
      'Piso',
      '🟫',
      'debe ser duro y resistir los pasos sin rayarse',
      [
        ItemCasa('losa', 'piso', 'Losa de barro', '🟧', Color(0xFFC1683C), FormaCasa.bloque, propDureza, 1, 'Barro cocido local: dura muchos años.'),
        ItemCasa('duela', 'piso', 'Madera certificada', '🪵', Color(0xFFB07A4A), FormaCasa.bloque, propDureza, 1, 'Viene de bosques que se reforestan.'),
        ItemCasa('vinil', 'piso', 'Loseta de vinil', '⬜', Color(0xFFD7CCC8), FormaCasa.bloque, propDureza, -1, 'Es PVC: un plástico difícil de reciclar.'),
      ],
      minimo: 12),
  CategoriaCasa(
      'paredes',
      'Paredes',
      '🧱',
      'deben ser resistentes y no rayarse ni romperse',
      [
        ItemCasa('adobe', 'paredes', 'Adobe', '🟫', Color(0xFFBF8B5E), FormaCasa.bloque, propDureza, 1, 'Barro y paja secados al sol: no necesita hornos.'),
        ItemCasa(
            'ladrillo', 'paredes', 'Ladrillo', '🧱', Color(0xFFB5493A), FormaCasa.bloque, propDureza, 0, 'Muy duradero, pero se cuece en hornos con humo.'),
        ItemCasa(
            'bambu', 'paredes', 'Bambú', '🎋', Color(0xFFC5B358), FormaCasa.bloque, propFlexible, 1, 'Crece rápido y se dobla sin romperse en los sismos.'),
        ItemCasa('concreto', 'paredes', 'Bloque de concreto', '◻️', Color(0xFF9E9E9E), FormaCasa.bloque, propDureza, -1,
            'Fabricar cemento libera mucho dióxido de carbono.'),
      ],
      minimo: 12),
  CategoriaCasa(
      'ventanas',
      'Ventanas',
      '🪟',
      'deben dejar pasar la luz pero no la lluvia',
      [
        ItemCasa('vidrio_rec', 'ventanas', 'Vidrio reciclado', '♻️', Color(0xFF80DEEA), FormaCasa.vidrio, propImpermeable, 1,
            'Reciclar vidrio ahorra arena y energía.'),
        ItemCasa('vidrio', 'ventanas', 'Vidrio nuevo', '🪟', Color(0xFFB3E5FC), FormaCasa.vidrio, propImpermeable, 0, 'Se funde arena a más de 1 500 °C.'),
        ItemCasa('plastico_v', 'ventanas', 'Plástico desechable', '🛍️', Color(0xFFE1F5FE), FormaCasa.vidrio, propImpermeable, -1,
            'Se rompe pronto y termina como basura.'),
      ],
      minimo: 2),
  CategoriaCasa('puerta', 'Puerta', '🚪', 'debe ser resistente a los golpes', [
    ItemCasa('puerta_cert', 'puerta', 'Madera certificada', '🚪', Color(0xFF8D5A35), FormaCasa.bloque, propDureza, 1, 'Viene de bosques que se reforestan.'),
    ItemCasa('puerta_metal', 'puerta', 'Metal reciclado', '🔩', Color(0xFF607D8B), FormaCasa.bloque, propDureza, 1, 'El acero se recicla muchas veces.'),
    ItemCasa('puerta_ilegal', 'puerta', 'Madera de tala ilegal', '🪓', Color(0xFF5D4037), FormaCasa.bloque, propDureza, -1,
        'Uso poco ético: destruye bosques y hábitats.'),
  ]),
  CategoriaCasa(
      'techo',
      'Techo',
      '🏠',
      'no debe dejar pasar la lluvia',
      [
        ItemCasa('teja', 'techo', 'Teja de barro', '🟧', Color(0xFFD84315), FormaCasa.bloque, propImpermeable, 1, 'Material natural que se reutiliza.'),
        ItemCasa('lamina_rec', 'techo', 'Lámina reciclada', '🔲', Color(0xFF78909C), FormaCasa.bloque, propImpermeable, 1,
            'Hecha con plástico y aluminio reciclados.'),
        ItemCasa('asbesto', 'techo', 'Lámina de asbesto', '⚠️', Color(0xFFBDBDBD), FormaCasa.bloque, propImpermeable, -1,
            'Su polvo daña los pulmones: usarlo es poco ético.'),
      ],
      minimo: 12),
  CategoriaCasa('tuberia', 'Tubería', '🚰', 'debe llevar el agua sin que se salga', [
    ItemCasa('cobre', 'tuberia', 'Cobre reciclado', '🟠', Color(0xFFE67E22), FormaCasa.tubo, propImpermeable, 1, 'Dura décadas y se recicla.'),
    ItemCasa('pvc', 'tuberia', 'Tubo de PVC', '⚪', Color(0xFFECEFF1), FormaCasa.tubo, propImpermeable, 0, 'Durable, pero es un plástico difícil de reciclar.'),
    ItemCasa('barro_crudo', 'tuberia', 'Barro sin cocer', '🏺', Color(0xFFA1887F), FormaCasa.tubo, propPermeable, -1,
        '¡Es permeable! El agua se fuga y se desperdicia.'),
  ]),
  CategoriaCasa('cortinas', 'Cortinas', '🧺', 'deben doblarse y moverse sin romperse', [
    ItemCasa('algodon', 'cortinas', 'Algodón orgánico', '☁️', Color(0xFFFFF59D), FormaCasa.cortina, propFlexible, 1, 'Fibra natural cultivada sin pesticidas.'),
    ItemCasa('henequen', 'cortinas', 'Henequén', '🌵', Color(0xFFD4C08A), FormaCasa.cortina, propFlexible, 1, 'Fibra natural mexicana que se degrada pronto.'),
    ItemCasa(
        'sintetica', 'cortinas', 'Tela sintética', '🧵', Color(0xFFCE93D8), FormaCasa.cortina, propFlexible, -1, 'Al lavarse suelta microplásticos al agua.'),
  ]),
  CategoriaCasa(
      'muebles',
      'Muebles',
      '🛋️',
      'cada mueble necesita su propiedad: duro para cargar, flexible para ser cómodo',
      [
        ItemCasa('cama', 'muebles', 'Cama con colchón de algodón', '🛏️', Color(0xFFFFFFFF), FormaCasa.cama, propFlexible, 1,
            'El algodón es natural y el colchón se adapta a tu cuerpo.'),
        ItemCasa(
            'mesa', 'muebles', 'Mesa de madera certificada', '🪑', Color(0xFFA1704A), FormaCasa.mesa, propDureza, 1, 'Madera de bosques que se reforestan.'),
        ItemCasa('silla', 'muebles', 'Silla de bambú', '🎋', Color(0xFFC5B358), FormaCasa.silla, propFlexible, 1, 'El bambú crece rápido y es flexible.'),
        ItemCasa(
            'sofa', 'muebles', 'Sofá de tela sintética', '🛋️', Color(0xFF5C6BC0), FormaCasa.sofa, propFlexible, 0, 'Dura años, pero es difícil de reciclar.'),
        ItemCasa('maceta', 'muebles', 'Maceta de barro', '🪴', Color(0xFFC1683C), FormaCasa.maceta, propPermeable, 1,
            'Deja salir el agua sobrante y las raíces respiran.'),
        ItemCasa('tinaco', 'muebles', 'Tinaco de plástico', '🛢️', Color(0xFF263238), FormaCasa.tinaco, propImpermeable, 0,
            'Guarda el agua sin fugas; cuídalo para que dure.'),
        ItemCasa('mesa_ilegal', 'muebles', 'Mesa de tala ilegal', '🪓', Color(0xFF5D4037), FormaCasa.mesa, propDureza, -1, 'Uso poco ético: destruye bosques.'),
      ],
      minimo: 3),
  CategoriaCasa(
      'patio',
      'Patio',
      '🌿',
      'debe dejar que la lluvia se filtre al suelo',
      [
        ItemCasa('adoquin', 'patio', 'Adoquín permeable', '🔳', Color(0xFF8D8D8D), FormaCasa.bloque, propPermeable, 1,
            'El agua de lluvia se filtra y recarga el suelo.'),
        ItemCasa('pasto', 'patio', 'Pasto y grava', '🌱', Color(0xFF43A047), FormaCasa.bloque, propPermeable, 1, 'Deja pasar el agua y refresca la casa.'),
        ItemCasa('concreto_liso', 'patio', 'Concreto liso', '⬛', Color(0xFF616161), FormaCasa.bloque, propImpermeable, -1,
            'El agua no se filtra: hay encharcamientos.'),
      ],
      minimo: 4),
];

/// Tamaño del terreno (casillas) y niveles de altura.
const ladoTerreno = 8, nivelesCasa = 6;

/// Zona sugerida para la casa (x 1..6, z 1..5) y para el patio (z 6..7).
bool enCasa(int x, int z) => x >= 1 && x <= 6 && z >= 1 && z <= 5;
bool enBordeCasa(int x, int z) => enCasa(x, z) && (x == 1 || x == 6 || z == 1 || z == 5);
bool enPatio(int x, int z) => z >= 6;

typedef Celda = (int, int, int);

class CasaBloques3D extends StatefulWidget {
  const CasaBloques3D({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<CasaBloques3D> createState() => CasaBloques3DState();
}

class CasaBloques3DState extends State<CasaBloques3D> {
  int cat = 0;
  int nivel = 0;
  bool borrar = false;
  ItemCasa? activo, pendiente;
  final preguntados = <String>{};
  int aciertos = 0;
  bool verAnalisis = false;

  /// Vista en corte: oculta el techo y las paredes altas para ver los muebles.
  bool sinTecho = false;
  String mensaje = 'Construye tu casa completa bloque por bloque. Empieza por el piso: elige un material.';

  /// Lo que hay en cada casilla (x, nivel, z).
  final celdas = <Celda, ItemCasa>{};

  int cuenta(String categoria) => celdas.values.where((i) => i.categoria == categoria).length;
  bool lista(CategoriaCasa c) => cuenta(c.id) >= c.minimo;
  bool get completa => categoriasCasa.every(lista);

  Map<ItemCasa, int> get usados {
    final m = <ItemCasa, int>{};
    for (final i in celdas.values) {
      m[i] = (m[i] ?? 0) + 1;
    }
    return m;
  }

  int get cuida => usados.keys.where((i) => i.eco > 0).length;
  int get contamina => usados.keys.where((i) => i.eco < 0).length;

  void elegirCategoria(int i) => setState(() {
        cat = i;
        pendiente = null;
      });

  void elegirItem(ItemCasa it) {
    HapticFeedback.selectionClick();
    setState(() {
      borrar = false;
      if (!preguntados.contains(it.id)) {
        pendiente = it;
        mensaje = 'Elegiste ${it.nombre.toLowerCase()}. Antes de usarlo: ¿qué propiedad tiene?';
      } else {
        _activar(it);
      }
    });
  }

  void responder(String propiedad) {
    final it = pendiente;
    if (it == null) return;
    final bien = propiedad == it.propiedad;
    HapticFeedback.mediumImpact();
    setState(() {
      preguntados.add(it.id);
      if (bien) aciertos++;
      pendiente = null;
      _activar(it);
      mensaje = '${bien ? '¡Correcto!' : 'Casi.'} ${it.nombre}: ${it.propiedad.toLowerCase()}. ${_instruccion(it)}';
    });
  }

  String _instruccion(ItemCasa it) => switch (it.categoria) {
        'piso' => 'Toca o arrastra en el plano, o usa “Rellenar” para todo el piso.',
        'paredes' => 'Coloca bloques en el nivel ${nivel + 1} o usa “Rellenar” para levantar el contorno. ¡Sube de nivel para hacer paredes altas!',
        'techo' => 'Sube al nivel más alto y usa “Rellenar” para cubrir la casa.',
        'patio' => 'Pon el patio en la zona verde del frente.',
        'ventanas' || 'puerta' => 'Toca un bloque de la pared para cambiarlo por ${it.categoria == 'puerta' ? 'la puerta' : 'una ventana'}.',
        _ => 'Toca una casilla libre dentro de la casa para colocarlo.',
      };

  void _activar(ItemCasa it) {
    activo = it;
    final paredes = celdas.entries.where((e) => e.value.categoria == 'paredes').map((e) => e.key.$2);
    nivel = switch (it.categoria) {
      'piso' || 'patio' => 0,
      'techo' => paredes.isEmpty ? 3 : math.min(nivelesCasa - 1, paredes.reduce(math.max) + 1),
      _ => math.max(1, nivel == nivelesCasa - 1 ? 1 : nivel),
    };
  }

  void cambiarNivel(int d) => setState(() => nivel = (nivel + d).clamp(0, nivelesCasa - 1));

  void tocarCelda(int x, int z) {
    if (verAnalisis || x < 0 || z < 0 || x >= ladoTerreno || z >= ladoTerreno) return;
    final c = (x, nivel, z);
    if (borrar) {
      if (celdas.remove(c) != null) setState(() {});
      return;
    }
    final it = activo;
    if (it == null || celdas[c] == it) return;
    HapticFeedback.selectionClick();
    setState(() => celdas[c] = it);
  }

  /// Rellena según el material activo: piso y techo cubren la casa, las paredes
  /// levantan el contorno y el patio cubre la zona del frente.
  void rellenar() {
    final it = activo;
    if (it == null) return;
    setState(() {
      for (var x = 0; x < ladoTerreno; x++) {
        for (var z = 0; z < ladoTerreno; z++) {
          final ok = switch (it.categoria) {
            'piso' || 'techo' => enCasa(x, z),
            'paredes' => enBordeCasa(x, z),
            'patio' => enPatio(x, z),
            _ => false,
          };
          if (ok && !celdas.containsKey((x, nivel, z))) celdas[(x, nivel, z)] = it;
        }
      }
    });
  }

  bool get puedeRellenar => activo != null && const {'piso', 'techo', 'paredes', 'patio'}.contains(activo!.categoria);

  // ---------------------------------------------------------------------------
  // Escena 3D
  // ---------------------------------------------------------------------------

  static const _s = 0.36;

  /// El frente de la casa (el patio, z grande) queda hacia la cámara.
  static V3 centro(int x, int y, int z) => V3((x - 3.5) * _s, -1.0 + (y + 0.5) * _s, (3.5 - z) * _s);

  static const _vert = [
    V3(-1, -1, -1), V3(1, -1, -1), V3(1, 1, -1), V3(-1, 1, -1), //
    V3(-1, -1, 1), V3(1, -1, 1), V3(1, 1, 1), V3(-1, 1, 1),
  ];

  /// (vecino, triángulos) de cada cara del cubo.
  static const _caras = [
    ((0, 0, -1), [0, 1, 2, 0, 2, 3]),
    ((0, 0, 1), [4, 6, 5, 4, 7, 6]),
    ((0, -1, 0), [0, 4, 5, 0, 5, 1]),
    ((0, 1, 0), [3, 2, 6, 3, 6, 7]),
    ((-1, 0, 0), [0, 3, 7, 0, 7, 4]),
    ((1, 0, 0), [1, 5, 6, 1, 6, 2]),
  ];

  Escena3D escena() {
    final objetos = <Objeto3D>[
      Objeto3D(
          id: 'terreno',
          malla: mallaCaja(),
          color: const Color(0xFF7CB342),
          posicion: const V3(0, -1.04, 0),
          escala: const V3(1.5, 0.04, 1.5),
          seleccionable: false),
    ];
    // Bloques sólidos: una malla por material (con dos tonos tipo cuadrícula)
    // y solo con las caras que se ven, como en los juegos de bloques.
    final grupos = <String, (ItemCasa, bool, List<V3>, List<List<int>>)>{};
    final visibles = {
      for (final e in celdas.entries)
        if (!(sinTecho && (e.value.categoria == 'techo' || (e.value.solido && e.key.$2 >= 2)))) e.key: e.value,
    };
    for (final e in visibles.entries) {
      final it = e.value;
      if (!it.solido) continue;
      final (x, y, z) = e.key;
      final par = (x + y + z).isEven;
      final g = grupos.putIfAbsent('${it.id}_$par', () => (it, par, <V3>[], <List<int>>[]));
      final base = g.$3.length;
      final c = centro(x, y, z);
      for (final v in _vert) {
        g.$3.add(c + v * (_s / 2));
      }
      for (final ((dx, dy, dz), tris) in _caras) {
        if (dy == -1 && y == 0) continue;
        final vecino = visibles[(x + dx, y + dy, z + dz)];
        if (vecino != null && vecino.solido && (vecino.forma != FormaCasa.vidrio || it.forma == FormaCasa.vidrio)) continue;
        for (var k = 0; k < 6; k += 3) {
          g.$4.add([base + tris[k], base + tris[k + 1], base + tris[k + 2]]);
        }
      }
    }
    for (final g in grupos.entries) {
      final (it, par, v, caras) = g.value;
      if (caras.isEmpty) continue;
      final col = par ? it.color : Color.lerp(it.color, Colors.black, 0.1)!;
      objetos.add(Objeto3D(
        id: g.key,
        malla: Malla(v, caras),
        color: col,
        opacidad: it.forma == FormaCasa.vidrio ? 0.5 : 1,
        brillo: it.forma == FormaCasa.vidrio ? 0.8 : 0.15,
        seleccionable: false,
      ));
    }
    // Objetos: tubería, cortinas y muebles.
    final caja = mallaCaja(), cil = mallaCilindro(segmentos: 10), esfera = Malla.esfera(lat: 6, lon: 8);
    var n = 0;
    void parte(Malla m, Color col, V3 c, V3 off, V3 esc) =>
        objetos.add(Objeto3D(id: 'o${n++}', malla: m, color: col, posicion: c + off * _s, escala: esc * _s, seleccionable: false));
    const madera = Color(0xFF8D6E63);
    for (final e in celdas.entries) {
      final it = e.value;
      if (it.solido) continue;
      final c = centro(e.key.$1, e.key.$2, e.key.$3);
      switch (it.forma) {
        case FormaCasa.tubo:
          parte(cil, it.color, c, V3.cero, const V3(0.12, 0.5, 0.12));
          parte(cil, it.color, c, const V3(0, 0.3, 0), const V3(0.12, 0.12, 0.5));
        case FormaCasa.cortina:
          parte(caja, it.color, c, const V3(-0.28, 0.02, 0.44), const V3(0.2, 0.44, 0.03));
          parte(caja, it.color, c, const V3(0.28, 0.02, 0.44), const V3(0.2, 0.44, 0.03));
          parte(caja, madera, c, const V3(0, 0.46, 0.44), const V3(0.5, 0.03, 0.03));
        case FormaCasa.cama:
          parte(caja, madera, c, const V3(0, -0.36, 0), const V3(0.46, 0.1, 0.42));
          parte(caja, it.color, c, const V3(0, -0.2, 0), const V3(0.44, 0.07, 0.4));
          parte(caja, const Color(0xFF42A5F5), c, const V3(0, -0.12, 0.1), const V3(0.44, 0.04, 0.3));
          parte(caja, madera, c, const V3(0, -0.1, -0.44), const V3(0.46, 0.3, 0.04));
        case FormaCasa.mesa || FormaCasa.silla:
          final silla = it.forma == FormaCasa.silla;
          final a = silla ? 0.26 : 0.42, h = silla ? -0.12 : 0.0;
          parte(caja, it.color, c, V3(0, h, 0), V3(a, 0.04, a));
          for (final (sx, sz) in const [(1, 1), (1, -1), (-1, 1), (-1, -1)]) {
            parte(caja, it.color, c, V3(sx * (a - 0.04), (h - 0.5) / 2, sz * (a - 0.04)), V3(0.035, (h + 0.5) / 2, 0.035));
          }
          if (silla) parte(caja, it.color, c, V3(0, 0.12, -a + 0.03), V3(a, 0.22, 0.03));
        case FormaCasa.sofa:
          parte(caja, it.color, c, const V3(0, -0.32, 0), const V3(0.46, 0.14, 0.3));
          parte(caja, it.color, c, const V3(0, -0.05, -0.26), const V3(0.46, 0.2, 0.08));
          parte(caja, it.color, c, const V3(-0.42, -0.18, 0), const V3(0.06, 0.12, 0.3));
          parte(caja, it.color, c, const V3(0.42, -0.18, 0), const V3(0.06, 0.12, 0.3));
        case FormaCasa.maceta:
          parte(cil, it.color, c, const V3(0, -0.34, 0), const V3(0.18, 0.15, 0.18));
          parte(esfera, const Color(0xFF2E7D32), c, const V3(0, -0.02, 0), const V3(0.26, 0.26, 0.26));
        case FormaCasa.tinaco:
          parte(cil, it.color, c, const V3(0, -0.1, 0), const V3(0.36, 0.4, 0.36));
          parte(cil, it.color, c, const V3(0, 0.32, 0), const V3(0.2, 0.04, 0.2));
        case FormaCasa.bloque || FormaCasa.vidrio:
          break;
      }
    }
    return Escena3D(objetos: objetos, distancia: 7.5, fondo: const [Color(0xFF81D4FA), Color(0xFFE1F5FE)]);
  }

  // ---------------------------------------------------------------------------
  // Pantalla
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Reto final', 'Construye tu casa completa', widget.color),
        Positioned(
          left: 6,
          top: 58,
          width: 404,
          height: 318,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Visor3D(escena: escena(), yaw: 0.65, pitch: -0.45, ayuda: 'Arrastra para girar tu casa'),
          ),
        ),
        if (cuenta('techo') > 0)
          Positioned(
            left: 14,
            top: 66,
            child: Tooltip(
              message: sinTecho ? 'Mostrar el techo' : 'Quitar el techo para ver por dentro',
              child: Material(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => setState(() => sinTecho = !sinTecho),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    child: Text(sinTecho ? '🏠 Poner techo' : '👀 Ver por dentro', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                  ),
                ),
              ),
            ),
          ),
        Positioned(
          left: 6,
          top: 380,
          width: 404,
          height: 52,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: widget.color, width: 2)),
            child: Row(children: [
              const Text('🦌', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(mensaje,
                    maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, height: 1.15)),
              ),
            ]),
          ),
        ),
        Positioned(left: 416, top: 58, width: 200, height: 200, child: _plano()),
        Positioned(left: 416, top: 262, width: 200, child: _herramientas()),
        Positioned(left: 416, top: 330, width: 200, child: _lista()),
        Positioned(left: 622, top: 58, width: 232, height: 374, child: verAnalisis ? _analisis() : _paleta()),
        if (!completa)
          Positioned(
            left: 14,
            top: 440,
            child: IndicacionControl(
              accion: AccionControl.tocar,
              extra: activo == null ? 'un material de la paleta.' : 'o arrastra en el plano para construir.',
              color: widget.color,
              tam: 12,
            ),
          ),
        if (completa && !verAnalisis)
          Positioned(
            left: 640,
            top: 436,
            child: Parpadeo(
              activo: true,
              child: BotonJuego(
                texto: 'Análisis ambiental',
                icono: Icons.eco_rounded,
                color: ColoresJuego.correcto,
                onTap: () => setState(() {
                  verAnalisis = true;
                  mensaje = contamina == 0
                      ? '¡Tu casa está completa y cuida el ambiente! Elegiste materiales con la propiedad correcta y de origen responsable.'
                      : 'Tu casa está completa, pero $contamina material${contamina == 1 ? '' : 'es'} puede${contamina == 1 ? '' : 'n'} contaminar o ser poco ético${contamina == 1 ? '' : 's'}. Lee el análisis.';
                }),
              ),
            ),
          ),
        if (verAnalisis)
          Positioned(
            left: 680,
            top: 436,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: contamina == 0 && aciertos >= preguntados.length - 1
                    ? 3
                    : contamina <= 2
                        ? 2
                        : 1,
                titulo: contamina == 0 ? '¡Casa sustentable!' : '¡Casa construida!',
                mensaje: 'Acertaste $aciertos de ${preguntados.length} propiedades. $cuida materiales cuidan el ambiente y $contamina pueden contaminar.',
              ),
            ),
          ),
      ],
    );
  }

  Widget _plano() {
    void enPos(Offset p) => tocarCelda((p.dx / 25).floor(), (p.dy / 25).floor());
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: widget.color, width: 2), color: Colors.white),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: GestureDetector(
          onTapUp: (d) => enPos(d.localPosition),
          onPanStart: (d) => enPos(d.localPosition),
          onPanUpdate: (d) => enPos(d.localPosition),
          child: CustomPaint(painter: _PintorPlano(celdas, nivel), size: const Size(196, 196)),
        ),
      ),
    );
  }

  Widget _herramientas() {
    Widget boton(String t, VoidCallback? f, {Color? color, bool activo = false}) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.5),
            child: Material(
              color: f == null ? Colors.grey.shade300 : (activo ? const Color(0xFFE53935) : (color ?? widget.color)),
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: f,
                child: SizedBox(
                  height: 30,
                  child: Center(child: Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12))),
                ),
              ),
            ),
          ),
        );
    return Column(children: [
      Row(children: [
        boton('▼', nivel > 0 ? () => cambiarNivel(-1) : null),
        Expanded(
          flex: 2,
          child: Text('Nivel ${nivel + 1}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.white, shadows: [Shadow(blurRadius: 3)])),
        ),
        boton('▲', nivel < nivelesCasa - 1 ? () => cambiarNivel(1) : null),
      ]),
      const SizedBox(height: 4),
      Row(children: [
        boton('🧽 Borrar', () => setState(() => borrar = !borrar), activo: borrar),
        boton('🪣 Rellenar', puedeRellenar && !verAnalisis ? rellenar : null, color: const Color(0xFF1E88E5)),
      ]),
    ]);
  }

  Widget _lista() => Wrap(spacing: 3, runSpacing: 3, children: [
        for (final c in categoriasCasa)
          Tooltip(
            message: '${c.nombre}: ${math.min(cuenta(c.id), c.minimo)}/${c.minimo}',
            child: Container(
              width: 63,
              padding: const EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(color: lista(c) ? ColoresJuego.correcto : Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text('${c.emoji} ${math.min(cuenta(c.id), c.minimo)}/${c.minimo}',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: lista(c) ? Colors.white : Colors.black87)),
            ),
          ),
      ]);

  BoxDecoration get _deco => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: widget.color, width: 3));

  Widget _paleta() {
    final c = categoriasCasa[cat];
    final p = pendiente;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: _deco,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(spacing: 3, runSpacing: 3, alignment: WrapAlignment.center, children: [
          for (var i = 0; i < categoriasCasa.length; i++)
            Tooltip(
              message: categoriasCasa[i].nombre,
              child: Rebote(
                onTap: () => elegirCategoria(i),
                child: Container(
                  width: 40,
                  height: 32,
                  decoration: BoxDecoration(
                    color: cat == i ? widget.color : aclarar(widget.color, 0.8),
                    borderRadius: BorderRadius.circular(9),
                    border: lista(categoriasCasa[i]) ? Border.all(color: ColoresJuego.correcto, width: 2.5) : null,
                  ),
                  child: Center(child: Text(categoriasCasa[i].emoji, style: const TextStyle(fontSize: 17))),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 4),
        Text(c.nombre, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: widget.color)),
        Text('Necesita: ${c.necesita}.', style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
        const Divider(height: 8),
        if (p != null) ...[
          Text('${p.emoji} ${p.nombre}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
          const Text('¿Qué propiedad tiene este material?', style: TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          for (final prop in propiedadesCasa)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: BotonJuego(texto: prop, color: widget.color, onTap: () => responder(prop)),
            ),
        ] else
          Expanded(
            child: ListView(padding: EdgeInsets.zero, children: [
              for (final it in c.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Rebote(
                    onTap: () => elegirItem(it),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                      decoration: BoxDecoration(
                        color: aclarar(it.color, activo == it ? 0.3 : 0.7),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: activo == it ? Colors.black87 : it.color, width: activo == it ? 3 : 1.5),
                      ),
                      child: Row(children: [
                        Emoji(it.emoji, tam: 20),
                        const SizedBox(width: 5),
                        Expanded(child: Text(it.nombre, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12))),
                        if (preguntados.contains(it.id)) const Icon(Icons.check_circle_rounded, size: 15, color: ColoresJuego.correcto),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
      ]),
    );
  }

  Widget _analisis() {
    final u = usados;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: _deco,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('🌎 Análisis ambiental', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: widget.color)),
        Text('🌱 Cuidan: $cuida   ⚠️ Contaminan: $contamina', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
        Text('Propiedades correctas: $aciertos/${preguntados.length}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
        const Divider(height: 8),
        Expanded(
          child: ListView(padding: EdgeInsets.zero, children: [
            for (final e in u.entries.toList()..sort((a, b) => a.key.eco.compareTo(b.key.eco)))
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text.rich(
                  TextSpan(children: [
                    TextSpan(
                        text: '${e.key.eco > 0 ? '🌱' : e.key.eco < 0 ? '⚠️' : '➖'} ${e.key.nombre} (${e.value}): ',
                        style: TextStyle(fontWeight: FontWeight.w900, color: e.key.eco < 0 ? const Color(0xFFC62828) : Colors.black87)),
                    TextSpan(text: e.key.nota),
                  ]),
                  style: const TextStyle(fontSize: 11),
                ),
              ),
          ]),
        ),
      ]),
    );
  }
}

/// Vista desde arriba del terreno: muestra el nivel actual y, más tenue, lo
/// que hay debajo.
class _PintorPlano extends CustomPainter {
  _PintorPlano(this.celdas, this.nivel);
  final Map<Celda, ItemCasa> celdas;
  final int nivel;
  @override
  void paint(Canvas c, Size s) {
    const t = 196 / ladoTerreno;
    for (var x = 0; x < ladoTerreno; x++) {
      for (var z = 0; z < ladoTerreno; z++) {
        final r = Rect.fromLTWH(x * t, z * t, t, t);
        c.drawRect(r, Paint()..color = enPatio(x, z) ? const Color(0xFFDCEDC8) : (enCasa(x, z) ? const Color(0xFFFFF8E1) : const Color(0xFFF1F8E9)));
        // Lo que hay debajo del nivel actual, tenue.
        for (var y = nivel - 1; y >= 0; y--) {
          final it = celdas[(x, y, z)];
          if (it != null) {
            c.drawRect(r.deflate(1), Paint()..color = it.color.withValues(alpha: 0.35));
            break;
          }
        }
        final it = celdas[(x, nivel, z)];
        if (it != null) {
          c.drawRect(r.deflate(1), Paint()..color = it.solido ? it.color : Colors.white);
          if (!it.solido) dibujarEmojiPlano(c, it.emoji, r.center, t * 0.8);
          c.drawRect(
              r.deflate(1),
              Paint()
                ..color = Colors.black26
                ..style = PaintingStyle.stroke);
        }
        c.drawRect(
            r,
            Paint()
              ..color = Colors.black12
              ..style = PaintingStyle.stroke);
      }
    }
    // Contorno sugerido de la casa.
    c.drawRect(
        const Rect.fromLTWH(1 * t, 1 * t, 6 * t, 5 * t),
        Paint()
          ..color = const Color(0xFF8D6E63)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
  }

  void dibujarEmojiPlano(Canvas c, String e, Offset centro, double tam) {
    final tp = TextPainter(text: TextSpan(text: e, style: TextStyle(fontSize: tam * 0.8)), textDirection: TextDirection.ltr)..layout();
    tp.paint(c, centro - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_PintorPlano old) => true;
}
