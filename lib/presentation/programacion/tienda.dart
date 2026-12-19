import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/escenario.dart';
import '../biology/temas/pasos.dart' show estrellasPorErrores;
import '../electronica/comun.dart';
import 'heroe.dart';
import 'variables.dart' show CajaVariable;

/// Programación · Integradora del Tema 2: la tienda del héroe. La variable
/// «monedas» cambia con cada compra y cada compra escribe una línea de código.

class Articulo {
  const Articulo(this.nombre, this.emoji, this.precio);
  final String nombre, emoji;
  final int precio;
}

const articulosTienda = [
  Articulo('Espada', '🗡️', 8),
  Articulo('Escudo', '🛡️', 6),
  Articulo('Poción', '🧪', 4),
  Articulo('Mapa', '🗺️', 5),
  Articulo('Botas', '👢', 7),
  Articulo('Manzana', '🍎', 2),
];

class RondaTienda {
  const RondaTienda(this.monedas, this.pedido, {this.gastarTodo = false, required this.instruccion, required this.logro});
  final int monedas;

  /// Lo que hay que comprar exactamente (vacío si la meta es gastar todo).
  final Set<String> pedido;
  final bool gastarTodo;
  final String instruccion, logro;
}

const rondasTienda = [
  RondaTienda(20, {'Escudo', 'Poción', 'Mapa'},
      instruccion: 'El rey le dio 20 monedas a tu héroe. Compra lo de la lista: algo para defenderse 🛡️, algo para curarse 🧪 y algo para no perderse 🗺️.',
      logro: 'Cada compra cambió el valor de «monedas». ¡Así trabaja una variable!'),
  RondaTienda(25, {},
      gastarTodo: true,
      instruccion: 'Nuevo día: tu héroe tiene 25 monedas. Reto: compra cosas hasta que «monedas» valga exactamente 0. ¡Piensa qué precios suman 25!',
      logro: 'Gastaste todo: «monedas» llegó a 0 restando precio por precio.'),
];

class TiendaHeroe extends StatefulWidget {
  const TiendaHeroe({super.key, required this.actividad, required this.color});
  final String actividad;
  final Color color;
  @override
  State<TiendaHeroe> createState() => TiendaHeroeState();
}

class TiendaHeroeState extends State<TiendaHeroe> {
  int ronda = 0;
  late int monedas;
  final mochila = <Articulo>[];
  final codigo = <String>[];
  int errores = 0;
  bool listo = false;
  late String _mensaje;

  RondaTienda get r => rondasTienda[ronda];

  @override
  void initState() {
    super.initState();
    _nueva();
  }

  void _nueva() {
    monedas = r.monedas;
    mochila.clear();
    codigo
      ..clear()
      ..add('monedas = ${r.monedas}');
    listo = false;
    _mensaje = r.instruccion;
  }

  void comprar(Articulo a) {
    if (listo) return;
    if (a.precio > monedas) {
      HapticFeedback.heavyImpact();
      setState(() {
        errores++;
        _mensaje = '¡No alcanza! «monedas» vale $monedas y ${a.nombre.toLowerCase()} cuesta ${a.precio}. Devuelve algo tocándolo en la mochila.';
      });
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      monedas -= a.precio;
      mochila.add(a);
      codigo.add('monedas = monedas − ${a.precio}   ${a.emoji}');
      _revisar(a);
    });
  }

  void devolver(int i) {
    if (listo) return;
    HapticFeedback.selectionClick();
    setState(() {
      final a = mochila.removeAt(i);
      monedas += a.precio;
      codigo.add('monedas = monedas + ${a.precio}   ↩️${a.emoji}');
      _mensaje = 'Devolviste ${a.nombre.toLowerCase()}: «monedas» sube a $monedas.';
    });
  }

  void _revisar(Articulo a) {
    final nombres = mochila.map((x) => x.nombre).toSet();
    if (r.gastarTodo) {
      if (monedas == 0) {
        listo = true;
        _mensaje = '¡Lo lograste! 🎉 ${r.logro}';
      } else {
        _mensaje = 'Compraste ${a.nombre.toLowerCase()}: «monedas» ahora vale $monedas. ¡Sigue hasta llegar a 0!';
      }
      return;
    }
    if (!r.pedido.contains(a.nombre)) {
      errores++;
      _mensaje = '${a.emoji} ${a.nombre} no estaba en la lista. ¡No pasa nada! Tócalo en la mochila para devolverlo.';
    } else if (nombres.containsAll(r.pedido) && nombres.length == r.pedido.length) {
      listo = true;
      _mensaje = '¡Listo! 🎉 Te quedan $monedas monedas. ${r.logro}';
    } else {
      _mensaje = '¡Bien! «monedas» bajó a $monedas. Faltan: ${r.pedido.difference(nombres).join(', ').toLowerCase()}.';
    }
  }

  void siguiente() {
    if (ronda < rondasTienda.length - 1) {
      setState(() {
        ronda++;
        _nueva();
      });
    } else {
      terminarPaso(context,
          actividad: widget.actividad,
          estrellas: estrellasPorErrores(errores, dos: 3),
          titulo: '¡Comprador experto!',
          mensaje: 'Usaste la variable «monedas»: guardó un número que cambió con cada compra y cada devolución.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = heroeActual;
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle('Integradora', 'La tienda del héroe · Día ${ronda + 1} de ${rondasTienda.length}', widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 180, child: GloboZatiEle(_mensaje, tam: 13)),
        Positioned(
          left: 8,
          top: 248,
          width: 230,
          height: 224,
          child: PanelEle(
            titulo: 'Mochila de ${h.nombre}',
            icono: Icons.backpack_rounded,
            color: widget.color,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Center(child: CajaVariable(nombre: 'monedas', valor: monedas, color: const Color(0xFFFFA000))),
              const SizedBox(height: 8),
              if (mochila.isEmpty)
                const Text('Vacía. Toca un artículo de la tienda para comprarlo.', style: TextStyle(fontSize: 12.5, color: Colors.black54))
              else
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final (i, a) in mochila.indexed)
                    Tooltip(
                      message: 'Devolver ${a.nombre}',
                      child: GestureDetector(
                        onTap: () => devolver(i),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration:
                              BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.black12)),
                          child: Text(a.emoji, style: const TextStyle(fontSize: 26)),
                        ),
                      ),
                    ),
                ]),
            ]),
          ),
        ),
        // Tienda
        Positioned(
          left: 246,
          top: 60,
          width: 340,
          height: 352,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF8D6E63), width: 4)),
            child: Column(children: [
              Row(children: [
                Text(h.emoji, style: const TextStyle(fontSize: 30)),
                const SizedBox(width: 6),
                const Expanded(child: Text('🏪 Tienda del reino', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 22, color: Color(0xFF5D4037)))),
                if (!r.gastarTodo)
                  Text('Lista: ${r.pedido.map((n) => articulosTienda.firstWhere((a) => a.nombre == n).emoji).join(' ')}', style: const TextStyle(fontSize: 16)),
              ]),
              const SizedBox(height: 6),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.05,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (final a in articulosTienda)
                      Tooltip(
                        message: 'Comprar ${a.nombre}',
                        child: Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          elevation: 2,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => comprar(a),
                            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                              Text(a.emoji, style: const TextStyle(fontSize: 34)),
                              Text(a.nombre, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                              Container(
                                margin: const EdgeInsets.only(top: 2),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                                decoration: BoxDecoration(color: const Color(0xFFFFD54F), borderRadius: BorderRadius.circular(10)),
                                child: Text('🪙 ${a.precio}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
                              ),
                            ]),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ]),
          ),
        ),
        // Código que se escribe solo
        Positioned(
          left: 594,
          top: 60,
          width: 258,
          height: 352,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFF263238), borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('📄 El código de tus compras', style: TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w800)),
              const Divider(color: Colors.white24),
              Expanded(
                child: ListView(reverse: true, children: [
                  for (final (i, l) in codigo.indexed.toList().reversed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text('${i + 1}  $l',
                          style: TextStyle(
                              color: i == codigo.length - 1 ? const Color(0xFFFFD54F) : const Color(0xFFECEFF1),
                              fontFamily: 'monospace',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700)),
                    ),
                ]),
              ),
            ]),
          ),
        ),
        if (listo)
          Positioned(left: 690, top: 420, child: BotonSiguiente(texto: ronda < rondasTienda.length - 1 ? 'Siguiente día' : 'Terminar', onTap: siguiente)),
        const BotonVolverEscena(),
      ],
    );
  }
}
