import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;

/// Tema 3 · Integradora: “Chef Científico”. Llegan clientes con un pedido;
/// el alumno va al mercado (sin monedas) a elegir ingredientes y en la
/// cocina usa la tabla, la estufa, el plato y el vaso para preparar la
/// comida. Al servir, el cliente revisa si el plato es equilibrado.

enum Herramienta {
  tabla('Tabla de picar', Icons.content_cut_rounded),
  estufa('Estufa', Icons.local_fire_department_rounded),
  plato('Plato', Icons.dinner_dining_rounded),
  vaso('Vaso', Icons.local_drink_rounded);

  const Herramienta(this.nombre, this.icono);
  final String nombre;
  final IconData icono;
}

/// Grupo: 0 verduras y frutas · 1 cereales · 2 leguminosas · 3 origen animal
/// · 4 bebida saludable · 5 bebida azucarada · 6 comida chatarra.
class Ingrediente {
  const Ingrediente(this.emoji, this.nombre, this.grupo, this.preparacion);
  final String emoji, nombre;
  final int grupo;

  /// Cómo se prepara antes del plato: tabla (picar), estufa (cocer) o nada.
  final Herramienta? preparacion;

  bool get bebida => grupo == 4 || grupo == 5;
}

const ingredientesMercado = [
  Ingrediente('🥕', 'Zanahoria', 0, Herramienta.tabla),
  Ingrediente('🥦', 'Brócoli', 0, Herramienta.estufa),
  Ingrediente('🍅', 'Jitomate', 0, Herramienta.tabla),
  Ingrediente('🥬', 'Lechuga', 0, Herramienta.tabla),
  Ingrediente('🍎', 'Manzana', 0, Herramienta.tabla),
  Ingrediente('🍌', 'Plátano', 0, Herramienta.tabla),
  Ingrediente('🍊', 'Naranja', 0, Herramienta.tabla),
  Ingrediente('🥑', 'Aguacate', 0, Herramienta.tabla),
  Ingrediente('🫓', 'Tortilla', 1, Herramienta.estufa),
  Ingrediente('🍚', 'Arroz', 1, Herramienta.estufa),
  Ingrediente('🍞', 'Pan integral', 1, null),
  Ingrediente('🥣', 'Avena', 1, Herramienta.estufa),
  Ingrediente('🌽', 'Elote', 1, Herramienta.estufa),
  Ingrediente('🫘', 'Frijoles', 2, Herramienta.estufa),
  Ingrediente('🥜', 'Cacahuates', 2, null),
  Ingrediente('🥚', 'Huevo', 3, Herramienta.estufa),
  Ingrediente('🍗', 'Pollo', 3, Herramienta.estufa),
  Ingrediente('🐟', 'Pescado', 3, Herramienta.estufa),
  Ingrediente('🧀', 'Queso', 3, null),
  Ingrediente('💧', 'Agua simple', 4, null),
  Ingrediente('🥛', 'Leche', 4, null),
  Ingrediente('🥤', 'Refresco', 5, null),
  Ingrediente('🍩', 'Dona', 6, null),
  Ingrediente('🍟', 'Papas fritas', 6, null),
  Ingrediente('🍬', 'Dulces', 6, null),
];

const puestosMercado = [
  ('Frutas y verduras', [0], Color(0xFF66BB6A)),
  ('Cereales', [1], Color(0xFFFFA726)),
  ('Leguminosas y origen animal', [2, 3], Color(0xFFEF5350)),
  ('Bebidas', [4, 5], Color(0xFF29B6F6)),
  ('Antojitos', [6], Color(0xFF8D6E63)),
];

class Cliente {
  const Cliente(this.nombre, this.pedido, this.color, this.requiere, this.pista);
  final String nombre, pedido, pista;
  final Color color;

  /// Grupos que el cliente pide de forma especial.
  final Set<int> requiere;
}

const clientesChef = [
  Cliente(
      'Ana', 'Quiero un desayuno equilibrado para ir a la escuela.', Color(0xFFEC407A), {}, 'Un desayuno equilibrado tiene de varios grupos y agua o leche.'),
  Cliente('Don Luis', 'Una comida con frijoles y verduras. ¡Y sin refresco, por favor!', Color(0xFF8D6E63), {2, 0},
      'Don Luis pidió leguminosas (frijoles) y verduras.'),
  Cliente('Sofi', 'Tengo partido de fútbol: necesito energía y una fruta.', Color(0xFF42A5F5), {1, 0}, 'Para tener energía: cereales. Y no olvides la fruta.'),
  Cliente(
      'Abuela Rosa', 'Una cena ligera con pescado o pollo y verduras.', Color(0xFF7E57C2), {3, 0}, 'Ella pidió origen animal (pescado o pollo) y verduras.'),
];

enum EtapaChef { pedido, mercado, cocina, resultado }

class ChefCocina extends StatefulWidget {
  const ChefCocina({super.key, required this.actividad, this.color = const Color(0xFF8E24AA)});
  final String actividad;
  final Color color;
  @override
  State<ChefCocina> createState() => ChefCocinaState();
}

class ChefCocinaState extends State<ChefCocina> {
  int cliente = 0;
  EtapaChef etapa = EtapaChef.pedido;
  final canasta = <int>[];
  int puesto = 0;

  // Cocina: estado de cada ingrediente de la canasta
  final preparados = <int>{}; // índices de la canasta ya picados o cocidos
  final enPlato = <int>{};
  final enVaso = <int>{};
  int? seleccionado;
  int? _cocinando;
  double _fuego = 0, _ultimoT = 0;
  String? aviso;
  final resultados = <int>[]; // estrellas por cliente
  ({int estrellas, List<String> notas})? evaluacion;

  Cliente get c => clientesChef[cliente];
  bool get terminado => cliente >= clientesChef.length;

  // ------------------------------------------------------------ acciones
  void verMercado() => setState(() => etapa = EtapaChef.mercado);

  void tomarDelMercado(int i) {
    if (canasta.contains(i)) {
      setState(() => canasta.remove(i));
      return;
    }
    if (canasta.length >= 6) {
      setState(() => aviso = 'Tu canasta está llena (6). Toca un ingrediente de la canasta para regresarlo.');
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      canasta.add(i);
      aviso = null;
    });
  }

  void irACocina() {
    if (canasta.isEmpty) return;
    setState(() {
      etapa = EtapaChef.cocina;
      preparados.clear();
      enPlato.clear();
      enVaso.clear();
      seleccionado = null;
      aviso = 'Toca un ingrediente de tu canasta y luego la herramienta donde lo vas a preparar.';
    });
  }

  void seleccionar(int k) => setState(() {
        seleccionado = k;
        aviso = null;
      });

  /// Usa una herramienta con el ingrediente seleccionado (índice en la canasta).
  void usar(Herramienta h) {
    final k = seleccionado;
    if (k == null) {
      setState(() => aviso = 'Primero toca un ingrediente de la canasta.');
      return;
    }
    if (_cocinando != null) return;
    final ing = ingredientesMercado[canasta[k]];
    String? error;
    switch (h) {
      case Herramienta.vaso:
        if (!ing.bebida) error = '${ing.nombre} no es una bebida: va en el plato.';
      case Herramienta.plato:
        if (ing.bebida) {
          error = '${ing.nombre} va en el vaso.';
        } else if (ing.preparacion != null && !preparados.contains(k)) {
          error = 'Primero prepara ${ing.nombre.toLowerCase()} en la ${ing.preparacion!.nombre.toLowerCase()}.';
        }
      case Herramienta.tabla:
      case Herramienta.estufa:
        if (ing.preparacion != h) {
          error = ing.preparacion == null
              ? '${ing.nombre} no necesita ${h == Herramienta.estufa ? 'cocinarse' : 'picarse'}: ${ing.bebida ? 'sírvela en el vaso' : 'ponlo directo en el plato'}.'
              : '${ing.nombre} se prepara en la ${ing.preparacion!.nombre.toLowerCase()}.';
        } else if (preparados.contains(k)) {
          error = '${ing.nombre} ya está listo. Ponlo en el plato.';
        }
    }
    if (error != null) {
      HapticFeedback.heavyImpact();
      setState(() => aviso = '🤔 $error');
      return;
    }
    HapticFeedback.lightImpact();
    setState(() {
      switch (h) {
        case Herramienta.vaso:
          enVaso.add(k);
          aviso = '${ing.nombre} servida en el vaso.';
          seleccionado = null;
        case Herramienta.plato:
          enPlato.add(k);
          aviso = '${ing.nombre} en el plato.';
          seleccionado = null;
        case Herramienta.tabla:
          preparados.add(k);
          aviso = '¡Chop, chop! ${ing.nombre} picada. Ahora ponla en el plato.';
        case Herramienta.estufa:
          _cocinando = k;
          _fuego = 0;
          aviso = 'Cocinando ${ing.nombre.toLowerCase()}…';
      }
    });
  }

  /// Avance de la estufa (lo llama el reloj de la pantalla).
  void _tick(double dt) {
    final k = _cocinando;
    if (k == null) return;
    _fuego += dt / 1.4;
    if (_fuego >= 1) {
      _cocinando = null;
      preparados.add(k);
      aviso = '¡${ingredientesMercado[canasta[k]].nombre} listo! Ahora ponlo en el plato.';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    }
  }

  /// Para pruebas: termina de cocinar al instante.
  void terminarDeCocinar() => _tick(10);

  bool get todoServido => enPlato.length + enVaso.length == canasta.length && _cocinando == null;

  void servir() {
    final grupos = [
      for (final k in [...enPlato, ...enVaso]) ingredientesMercado[canasta[k]].grupo
    ];
    final notas = <String>[];
    var faltas = 0;
    if (!grupos.contains(0)) {
      faltas++;
      notas.add('Faltan verduras o frutas.');
    }
    if (!grupos.contains(1)) {
      faltas++;
      notas.add('Falta un cereal (tortilla, arroz, pan…).');
    }
    if (!grupos.contains(2) && !grupos.contains(3)) {
      faltas++;
      notas.add('Falta una leguminosa o algo de origen animal.');
    }
    if (!grupos.contains(4)) {
      faltas++;
      notas.add('Falta una bebida saludable (agua o leche).');
    }
    if (grupos.contains(5)) {
      faltas++;
      notas.add('El refresco tiene mucha azúcar.');
    }
    if (grupos.contains(6)) {
      faltas++;
      notas.add('Los antojitos (dona, papas, dulces) no son parte de un plato equilibrado.');
    }
    for (final g in c.requiere) {
      if (!grupos.contains(g)) {
        faltas++;
        notas.add(c.pista);
        break;
      }
    }
    final estrellas = faltas == 0 ? 3 : (faltas == 1 ? 2 : 1);
    HapticFeedback.mediumImpact();
    setState(() {
      evaluacion = (estrellas: estrellas, notas: notas.isEmpty ? ['¡Plato equilibrado y delicioso!'] : notas);
      etapa = EtapaChef.resultado;
    });
  }

  void siguienteCliente() => setState(() {
        resultados.add(evaluacion!.estrellas);
        cliente++;
        canasta.clear();
        evaluacion = null;
        aviso = null;
        etapa = EtapaChef.pedido;
      });

  void reintentar() => setState(() {
        canasta.clear();
        evaluacion = null;
        aviso = null;
        etapa = EtapaChef.mercado;
      });

  // ------------------------------------------------------------ pantalla
  @override
  Widget build(BuildContext context) => Escenario(
        velo: 0.02,
        colorVelo: widget.color,
        children: [
          Positioned.fill(
            child: Reloj(builder: (_, t) {
              _tick((t - _ultimoT).clamp(0.0, 0.1));
              _ultimoT = t;
              return CustomPaint(painter: _FondoChef(etapa == EtapaChef.mercado || etapa == EtapaChef.pedido, t, _cocinando != null));
            }),
          ),
          const BotonVolverEscena(),
          Positioned(
            left: 64,
            top: 8,
            right: 8,
            child: Row(children: [
              const EtiquetaSeccion('Reto de chef'),
              const SizedBox(width: 10),
              Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo('Chef Científico', tam: 22, color: oscurecer(widget.color, 0.05)))),
              const Spacer(),
              if (!terminado)
                Text('Cliente ${cliente + 1} de ${clientesChef.length}',
                    style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
            ]),
          ),
          if (terminado)
            ..._final()
          else
            ...switch (etapa) {
              EtapaChef.pedido => _pedido(),
              EtapaChef.mercado => _mercado(),
              EtapaChef.cocina => _cocina(),
              EtapaChef.resultado => _resultado(),
            },
        ],
      );

  Widget _personaje({double tam = 150, bool feliz = true}) => SizedBox(
        width: tam * 0.8,
        height: tam,
        child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorCliente(c.color, feliz, t))),
      );

  Widget _globo(String texto, {double ancho = 330}) => Container(
        width: ancho,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.color, width: 3),
          boxShadow: const [BoxShadow(color: Color(0x44000000), blurRadius: 8)],
        ),
        child: Text(texto, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.25)),
      );

  List<Widget> _pedido() => [
        Positioned(left: 120, top: 150, child: _personaje(tam: 260)),
        Positioned(
          left: 360,
          top: 120,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _globo('Hola, soy ${c.nombre}. ${c.pedido}'),
            const SizedBox(height: 14),
            const IndicacionControl(accion: AccionControl.tocar, extra: '“Ir al mercado” para elegir los ingredientes.'),
          ]),
        ),
        Positioned(left: 640, top: 420, child: BotonSiguiente(texto: 'Ir al mercado', onTap: verMercado)),
      ];

  List<Widget> _mercado() {
    final (nombre, grupos, color) = puestosMercado[puesto];
    return [
      // Pestañas de los puestos
      Positioned(
        left: 8,
        top: 56,
        right: 8,
        child: Row(children: [
          for (var i = 0; i < puestosMercado.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Rebote(
                  onTap: () => setState(() => puesto = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: i == puesto ? puestosMercado[i].$3 : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: puestosMercado[i].$3, width: 2),
                    ),
                    child: Text(puestosMercado[i].$1,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w900, color: i == puesto ? Colors.white : ColoresJuego.texto)),
                  ),
                ),
              ),
            ),
        ]),
      ),
      // Puesto con sus ingredientes
      Positioned(
        left: 8,
        top: 100,
        width: 600,
        height: 270,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration:
              BoxDecoration(color: Colors.white.withValues(alpha: 0.93), borderRadius: BorderRadius.circular(20), border: Border.all(color: color, width: 4)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Puesto de $nombre (sin monedas: toma lo que necesites)', style: TextStyle(fontWeight: FontWeight.w900, color: oscurecer(color, 0.2))),
            const SizedBox(height: 6),
            Expanded(
              child: Wrap(spacing: 10, runSpacing: 10, children: [
                for (var i = 0; i < ingredientesMercado.length; i++)
                  if (grupos.contains(ingredientesMercado[i].grupo))
                    Rebote(
                      onTap: () => tomarDelMercado(i),
                      child: Container(
                        width: 104,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: canasta.contains(i) ? aclarar(color, 0.75) : const Color(0xFFFFFDF5),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: canasta.contains(i) ? color : Colors.black12, width: 2),
                        ),
                        child: Column(children: [
                          Emoji(ingredientesMercado[i].emoji, tam: 36),
                          Text(ingredientesMercado[i].nombre, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800)),
                          if (canasta.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 16),
                        ]),
                      ),
                    ),
              ]),
            ),
          ]),
        ),
      ),
      // Canasta y pedido
      Positioned(
        left: 618,
        top: 100,
        width: 236,
        height: 270,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF8D6E63), width: 3)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Pedido de ${c.nombre}:', style: const TextStyle(fontWeight: FontWeight.w900)),
            Text(c.pedido, style: const TextStyle(fontSize: 12.5)),
            const Divider(),
            Row(children: [
              const Icon(Icons.shopping_basket_rounded, color: Color(0xFF8D6E63)),
              Text(' Mi canasta (${canasta.length}/6)', style: const TextStyle(fontWeight: FontWeight.w900)),
            ]),
            const SizedBox(height: 4),
            Wrap(spacing: 4, runSpacing: 4, children: [
              for (final i in [...canasta])
                Tooltip(
                  message: 'Regresar ${ingredientesMercado[i].nombre}',
                  child: Rebote(onTap: () => tomarDelMercado(i), child: Emoji(ingredientesMercado[i].emoji, tam: 30)),
                ),
            ]),
            const Spacer(),
            if (aviso != null) Text(aviso!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: ColoresJuego.incorrecto)),
          ]),
        ),
      ),
      Positioned(
          left: 8,
          top: 384,
          child: IndicacionControl(accion: AccionControl.tocar, extra: 'los ingredientes para ponerlos en tu canasta.', color: widget.color, tam: 12.5)),
      if (canasta.isNotEmpty) Positioned(left: 640, top: 420, child: BotonSiguiente(texto: 'Ir a la cocina', onTap: irACocina)),
    ];
  }

  List<Widget> _cocina() {
    Widget herramienta(Herramienta h, double x, double y, double w, double hgt) {
      final contenido = switch (h) {
        Herramienta.plato => [for (final k in enPlato) ingredientesMercado[canasta[k]].emoji],
        Herramienta.vaso => [for (final k in enVaso) ingredientesMercado[canasta[k]].emoji],
        Herramienta.estufa => [if (_cocinando != null) ingredientesMercado[canasta[_cocinando!]].emoji],
        Herramienta.tabla => <String>[],
      };
      return Positioned(
        left: x,
        top: y,
        width: w,
        height: hgt,
        child: Semantics(
          button: true,
          label: h.nombre,
          child: Rebote(
            onTap: () => usar(h),
            child: Parpadeo(
              activo: seleccionado != null,
              periodo: const Duration(milliseconds: 1200),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: seleccionado != null ? 0.35 : 0.0),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: seleccionado != null ? const Color(0xFFFFEB3B) : Colors.transparent, width: 3),
                ),
                child: Stack(alignment: Alignment.center, children: [
                  Wrap(alignment: WrapAlignment.center, children: [for (final e in contenido) Emoji(e, tam: h == Herramienta.plato ? 30 : 34)]),
                  Positioned(
                    bottom: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xCC3E2723), borderRadius: BorderRadius.circular(10)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(h.icono, color: Colors.white, size: 14),
                        const SizedBox(width: 3),
                        Text(h.nombre, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w800)),
                      ]),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      );
    }

    return [
      herramienta(Herramienta.tabla, 40, 190, 170, 120),
      herramienta(Herramienta.estufa, 230, 150, 190, 160),
      herramienta(Herramienta.plato, 440, 200, 190, 120),
      herramienta(Herramienta.vaso, 650, 180, 110, 140),
      // Canasta
      Positioned(
        left: 8,
        top: 360,
        width: 600,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF8D6E63), width: 3)),
          child: Row(children: [
            const Icon(Icons.shopping_basket_rounded, color: Color(0xFF8D6E63), size: 28),
            const SizedBox(width: 6),
            for (var k = 0; k < canasta.length; k++)
              if (!enPlato.contains(k) && !enVaso.contains(k) && _cocinando != k)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Rebote(
                    onTap: () => seleccionar(k),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: seleccionado == k ? const Color(0xFFFFEB3B) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: preparados.contains(k) ? ColoresJuego.correcto : Colors.black12, width: 2),
                      ),
                      child: Column(children: [
                        Emoji(ingredientesMercado[canasta[k]].emoji, tam: 28),
                        Text(preparados.contains(k) ? 'listo' : ingredientesMercado[canasta[k]].nombre,
                            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
                      ]),
                    ),
                  ),
                ),
          ]),
        ),
      ),
      Positioned(
        left: 8,
        top: 56,
        width: 600,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(14)),
          child: Text(aviso ?? 'Prepara la comida de ${c.nombre}.', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        ),
      ),
      Positioned(left: 620, top: 56, child: _personaje(tam: 110)),
      Positioned(
          left: 700,
          top: 66,
          width: 154,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: c.color, width: 2)),
            child: Text(c.pedido, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
          )),
      if (todoServido) Positioned(left: 660, top: 420, child: BotonSiguiente(texto: 'Servir', onTap: servir)),
    ];
  }

  List<Widget> _resultado() {
    final e = evaluacion!;
    final bien = e.estrellas == 3;
    return [
      Positioned(left: 80, top: 130, child: _personaje(tam: 240, feliz: e.estrellas >= 2)),
      Positioned(
        left: 330,
        top: 90,
        width: 480,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: c.color, width: 4)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(bien ? '¡Delicioso, gracias!' : 'Mmm… le falta algo', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 26, color: oscurecer(c.color, 0.1))),
            Text('⭐' * e.estrellas, style: const TextStyle(fontSize: 28)),
            Wrap(spacing: 4, children: [
              for (final k in [...enPlato, ...enVaso]) Emoji(ingredientesMercado[canasta[k]].emoji, tam: 30)
            ]),
            const SizedBox(height: 6),
            for (final n in e.notas) Text('• $n', style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, children: [
              if (!bien) BotonJuego(texto: 'Intentar otra vez', icono: Icons.replay_rounded, color: const Color(0xFF7C4DFF), onTap: reintentar),
              BotonJuego(texto: 'Siguiente cliente', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: siguienteCliente),
            ]),
          ]),
        ),
      ),
    ];
  }

  List<Widget> _final() {
    final total = resultados.fold<int>(0, (a, b) => a + b);
    final estrellas = total >= 11 ? 3 : (total >= 8 ? 2 : 1);
    return [
      Positioned(
        left: 180,
        top: 110,
        width: 500,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26), border: Border.all(color: widget.color, width: 4)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.restaurant_menu_rounded, size: 60, color: Color(0xFF8E24AA)),
            const Text('¡Atendiste a todos los clientes!', style: TextStyle(fontFamily: 'LilitaOne', fontSize: 26)),
            Text('Estrellas del restaurante: $total de ${clientesChef.length * 3}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Un plato equilibrado tiene verduras o frutas, cereales, leguminosas u origen animal, y agua simple.', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            BotonJuego(
              texto: 'Terminar',
              icono: Icons.check_rounded,
              color: const Color(0xFF2DB84C),
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: estrellas,
                titulo: '¡Eres Chef Científico!',
                mensaje: 'Preparaste comidas equilibradas para todos los clientes de la cafetería.',
              ),
            ),
          ]),
        ),
      ),
    ];
  }
}

class _PintorCliente extends CustomPainter {
  _PintorCliente(this.color, this.feliz, this.t);
  final Color color;
  final bool feliz;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    final bob = math.sin(t * 2) * 3;
    // Cuerpo
    c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.2, h * 0.45 + bob, w * 0.6, h * 0.5), Radius.circular(w * 0.2)), Paint()..color = color);
    // Cabeza
    final cabeza = Offset(w / 2, h * 0.28 + bob);
    c.drawCircle(cabeza, w * 0.28, Paint()..color = const Color(0xFFFFCC80));
    c.drawArc(Rect.fromCircle(center: cabeza, radius: w * 0.29), math.pi, math.pi, true, Paint()..color = const Color(0xFF5D4037));
    for (final dx in [-0.1, 0.1]) {
      c.drawCircle(cabeza + Offset(w * dx, h * 0.01), w * 0.03, Paint()..color = const Color(0xFF263238));
    }
    final boca = Rect.fromCenter(center: cabeza + Offset(0, h * 0.07), width: w * 0.18, height: h * 0.06);
    c.drawArc(
        feliz ? boca : boca.shift(Offset(0, h * 0.03)),
        feliz ? 0.2 : math.pi + 0.3,
        math.pi - (feliz ? 0.4 : 0.6),
        false,
        Paint()
          ..color = const Color(0xFF263238)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(_PintorCliente old) => true;
}

class _FondoChef extends CustomPainter {
  _FondoChef(this.mercado, this.t, this.fuego);
  final bool mercado, fuego;
  final double t;

  @override
  void paint(Canvas c, Size s) {
    if (mercado) {
      c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFF81D4FA));
      c.drawRect(Rect.fromLTWH(0, s.height * 0.75, s.width, s.height * 0.25), Paint()..color = const Color(0xFFBCAAA4));
      // Toldos del mercado
      for (var i = 0; i < 8; i++) {
        final x = i * s.width / 8;
        c.drawRect(Rect.fromLTWH(x, 40, s.width / 8, 22), Paint()..color = i.isEven ? const Color(0xFFE53935) : Colors.white);
      }
      return;
    }
    // Cocina: azulejos, barra y utensilios
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF8E1));
    for (var x = 0.0; x < s.width; x += 40) {
      for (var y = 0.0; y < s.height * 0.62; y += 40) {
        c.drawRect(
            Rect.fromLTWH(x, y, 40, 40),
            Paint()
              ..color = const Color(0x22000000)
              ..style = PaintingStyle.stroke);
      }
    }
    c.drawRect(Rect.fromLTWH(0, s.height * 0.62, s.width, s.height * 0.38), Paint()..color = const Color(0xFF8D6E63));
    c.drawRect(Rect.fromLTWH(0, s.height * 0.62, s.width, 10), Paint()..color = const Color(0xFF5D4037));
    // Tabla de picar
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(50, 240, 150, 60), const Radius.circular(12)), Paint()..color = const Color(0xFFD7A86E));
    c.drawLine(
        const Offset(150, 230),
        const Offset(195, 210),
        Paint()
          ..color = const Color(0xFF90A4AE)
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round);
    // Estufa
    c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(235, 200, 180, 110), const Radius.circular(10)), Paint()..color = const Color(0xFF455A64));
    c.drawOval(const Rect.fromLTWH(270, 196, 110, 30), Paint()..color = const Color(0xFF263238));
    c.drawRect(const Rect.fromLTWH(375, 205, 50, 8), Paint()..color = const Color(0xFF263238));
    if (fuego) {
      for (var i = 0; i < 6; i++) {
        final x = 285 + i * 16.0;
        final alto = 12 + 8 * math.sin(t * 12 + i).abs();
        c.drawPath(
            Path()
              ..moveTo(x - 6, 232)
              ..quadraticBezierTo(x, 232 - alto * 2, x + 6, 232)
              ..close(),
            Paint()..color = const Color(0xFFFF7043));
      }
      for (var i = 0; i < 3; i++) {
        final k = (t * 0.7 + i / 3) % 1;
        c.drawCircle(Offset(300 + i * 25.0, 190 - k * 50), 8 * (1 - k) + 2, Paint()..color = Colors.white.withValues(alpha: 0.6 * (1 - k)));
      }
    }
    // Plato y vaso
    c.drawOval(const Rect.fromLTWH(450, 250, 170, 60), Paint()..color = Colors.white);
    c.drawOval(
        const Rect.fromLTWH(470, 258, 130, 44),
        Paint()
          ..color = const Color(0xFFB0BEC5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    c.drawPath(
        Path()
          ..moveTo(670, 200)
          ..lineTo(740, 200)
          ..lineTo(730, 300)
          ..lineTo(680, 300)
          ..close(),
        Paint()..color = const Color(0x99E1F5FE));
    dibujarEmoji(c, '🧂', const Offset(800, 270), 26);
  }

  @override
  bool shouldRepaint(_FondoChef old) => true;
}
