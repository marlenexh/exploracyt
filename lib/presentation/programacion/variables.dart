import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../biology/temas/pasos.dart' show estrellasPorErrores;
import '../electronica/comun.dart';
import 'heroe.dart';

/// Programación · Variables: programas cortos que se ejecutan paso a paso
/// mientras las "cajas" de la memoria cambian de valor. También sirven para
/// las decisiones con variables (si… si no).

enum TipoInstr { asignar, sumar, mostrar, preguntar, si }

class Instr {
  const Instr.asignar(this.variable, this.valor, {this.nota})
      : tipo = TipoInstr.asignar,
        n = 0,
        opciones = const [],
        comparador = '',
        entonces = const [],
        sino = const [];
  const Instr.sumar(this.variable, this.n, {this.nota})
      : tipo = TipoInstr.sumar,
        valor = null,
        opciones = const [],
        comparador = '',
        entonces = const [],
        sino = const [];
  const Instr.mostrar(String plantilla, {this.nota})
      : tipo = TipoInstr.mostrar,
        variable = plantilla,
        valor = null,
        n = 0,
        opciones = const [],
        comparador = '',
        entonces = const [],
        sino = const [];

  /// El programa pide un dato: el alumno elige una de las [opciones].
  const Instr.preguntar(this.variable, this.opciones, {this.nota})
      : tipo = TipoInstr.preguntar,
        valor = null,
        n = 0,
        comparador = '',
        entonces = const [],
        sino = const [];
  const Instr.si(this.variable, this.comparador, this.valor, this.entonces, {this.sino = const [], this.nota})
      : tipo = TipoInstr.si,
        n = 0,
        opciones = const [];

  final TipoInstr tipo;

  /// Nombre de la variable (o el texto a mostrar en [TipoInstr.mostrar]).
  final String variable;
  final Object? valor;
  final int n;
  final List<Object> opciones;
  final String comparador;
  final List<Instr> entonces, sino;

  /// Comentario corto que se ve al lado de la línea (qué pasó en el juego).
  final String? nota;
}

String _valorTexto(Object? v) => v is String ? '"$v"' : '$v';

String textoLinea(Instr i) => switch (i.tipo) {
      TipoInstr.asignar => '${i.variable} = ${_valorTexto(i.valor)}',
      TipoInstr.sumar => '${i.variable} = ${i.variable} ${i.n >= 0 ? '+' : '−'} ${i.n.abs()}',
      TipoInstr.mostrar => 'mostrar "${i.variable}"',
      TipoInstr.preguntar => 'preguntar ${i.variable}',
      TipoInstr.si => 'si ${i.variable} ${i.comparador} ${_valorTexto(i.valor)}:',
    };

/// Programa con su pregunta.
class ProgramaVar {
  const ProgramaVar({
    required this.titulo,
    required this.instrucciones,
    required this.pregunta,
    required this.opciones,
    this.correcta = 0,
    this.antes = true,
    required this.logro,
  });
  final String titulo, pregunta, logro;
  final List<Instr> instrucciones;

  /// La opción correcta es [correcta]; en pantalla se muestran en este orden.
  final List<String> opciones;
  final int correcta;

  /// true: se pregunta antes de ejecutar (predicción); false: al final.
  final bool antes;
}

class _Fila {
  _Fila(this.instr, this.texto, this.sangria);
  final Instr? instr;
  final String texto;
  final int sangria;
}

List<_Fila> _filas(List<Instr> l, [int s = 0]) => [
      for (final i in l) ...[
        _Fila(i, textoLinea(i), s),
        if (i.tipo == TipoInstr.si) ...[
          ..._filas(i.entonces, s + 1),
          if (i.sino.isNotEmpty) ...[_Fila(null, 'si no:', s), ..._filas(i.sino, s + 1)],
        ],
      ],
    ];

class _Marco {
  _Marco(this.l);
  final List<Instr> l;
  int i = 0;
}

/// Ejecuta un programa paso a paso.
class MaquinaVar {
  MaquinaVar(List<Instr> p) : _pila = [_Marco(p)];
  final List<_Marco> _pila;
  final memoria = <String, Object>{};
  final pantalla = <String>[];
  Instr? actual;
  Instr? esperando;
  bool get terminado => _pila.isEmpty && esperando == null;

  String _rellenar(String t) => t.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) => '${m[1] == 'heroe' ? heroeActual.nombre : memoria[m[1]] ?? '?'}');

  bool _cumple(Instr i) {
    final a = memoria[i.variable];
    final b = i.valor is String ? _rellenar(i.valor! as String) : i.valor;
    if (a is int && b is int) {
      return switch (i.comparador) { '==' => a == b, '>=' => a >= b, '<=' => a <= b, '>' => a > b, '<' => a < b, _ => a != b };
    }
    return i.comparador == '==' ? a == b : a != b;
  }

  /// Ejecuta la siguiente instrucción.
  void paso() {
    if (esperando != null) return;
    while (_pila.isNotEmpty && _pila.last.i >= _pila.last.l.length) {
      _pila.removeLast();
    }
    if (_pila.isEmpty) {
      actual = null;
      return;
    }
    final ins = _pila.last.l[_pila.last.i++];
    actual = ins;
    switch (ins.tipo) {
      case TipoInstr.asignar:
        memoria[ins.variable] = ins.valor is String ? _rellenar(ins.valor! as String) : ins.valor!;
      case TipoInstr.sumar:
        memoria[ins.variable] = (memoria[ins.variable] as int? ?? 0) + ins.n;
      case TipoInstr.mostrar:
        pantalla.add(_rellenar(ins.variable));
      case TipoInstr.preguntar:
        esperando = ins;
      case TipoInstr.si:
        _pila.add(_Marco(_cumple(ins) ? ins.entonces : ins.sino));
    }
    while (_pila.isNotEmpty && _pila.last.i >= _pila.last.l.length) {
      _pila.removeLast();
    }
  }

  void responder(Object v) {
    final e = esperando;
    if (e == null) return;
    memoria[e.variable] = v;
    esperando = null;
  }

  /// Corre todo el programa respondiendo con la primera opción (para pruebas).
  static MaquinaVar correr(List<Instr> p, {Object? respuesta}) {
    final m = MaquinaVar(p);
    for (var k = 0; k < 200 && !m.terminado; k++) {
      m.paso();
      if (m.esperando != null) m.responder(respuesta ?? m.esperando!.opciones.first);
    }
    return m;
  }
}

const _coloresVar = [Color(0xFFFFA000), Color(0xFFE53935), Color(0xFF8E24AA), Color(0xFF1E88E5), Color(0xFF43A047)];

/// Actividad: ejecuta programas línea por línea y observa la memoria.
class TrazaVariables extends StatefulWidget {
  const TrazaVariables(
      {super.key,
      required this.actividad,
      required this.seccion,
      required this.titulo,
      required this.color,
      required this.programas,
      required this.mensajeFinal});
  final String actividad, seccion, titulo, mensajeFinal;
  final Color color;
  final List<ProgramaVar> programas;
  @override
  State<TrazaVariables> createState() => TrazaVariablesState();
}

class TrazaVariablesState extends State<TrazaVariables> {
  int n = 0;
  late MaquinaVar maquina;
  int? respuesta;
  bool respondio = false;
  int errores = 0;
  late String _mensaje;
  final _nombres = <String>[];

  ProgramaVar get prog => widget.programas[n];

  @override
  void initState() {
    super.initState();
    _nuevo();
  }

  void _nuevo() {
    maquina = MaquinaVar(prog.instrucciones);
    respuesta = null;
    respondio = false;
    _nombres.clear();
    _mensaje = prog.antes
        ? '🤔 Antes de ejecutar: ${prog.pregunta} Elige tu respuesta abajo y luego ejecuta el programa para comprobarlo.'
        : 'Toca «Paso» para que la computadora haga una línea a la vez. Mira cómo cambian las cajas de la memoria.';
  }

  bool get puedeCorrer => !prog.antes || respuesta != null;
  bool get completo => maquina.terminado && respondio;

  void paso() {
    if (!puedeCorrer || maquina.terminado) return;
    HapticFeedback.selectionClick();
    setState(() {
      maquina.paso();
      for (final k in maquina.memoria.keys) {
        if (!_nombres.contains(k)) _nombres.add(k);
      }
      if (maquina.esperando != null) {
        _mensaje = '⌨️ El programa te pregunta «${maquina.esperando!.variable}». Elige tu respuesta.';
      } else if (maquina.terminado) {
        _fin();
      } else {
        _mensaje = _explicar(maquina.actual);
      }
    });
  }

  String _explicar(Instr? i) {
    if (i == null) return '';
    final nota = i.nota == null ? '' : ' (${i.nota})';
    return switch (i.tipo) {
      TipoInstr.asignar => 'Se guarda ${_valorTexto(maquina.memoria[i.variable])} en la caja «${i.variable}».$nota',
      TipoInstr.sumar => 'La caja «${i.variable}» cambia: ahora vale ${maquina.memoria[i.variable]}.$nota',
      TipoInstr.mostrar => 'En la pantalla aparece: ${maquina.pantalla.last}$nota',
      TipoInstr.preguntar => '',
      TipoInstr.si => 'La computadora revisa: ¿${i.variable} ${i.comparador} ${_valorTexto(i.valor)}? ${maquina._cumple(i) ? 'Sí ✅' : 'No ❌'}.$nota',
    };
  }

  void _fin() {
    if (prog.antes) {
      respondio = true;
      final bien = respuesta == prog.correcta;
      if (!bien) errores++;
      _mensaje = bien ? '¡Acertaste! 🎉 ${prog.logro}' : '¡Encontraste una pista! 🔍 Tu idea era otra, pero mira la memoria: ${prog.logro}';
    } else {
      _mensaje = '🤔 ${prog.pregunta}';
    }
  }

  void elegir(int i) {
    if (prog.antes) {
      if (maquina.actual != null || respondio) return;
      setState(() {
        respuesta = i;
        _mensaje = '¡Anotado! Ahora toca «Paso» para ejecutar el programa línea por línea.';
      });
      return;
    }
    if (!maquina.terminado || respondio) return;
    setState(() {
      respuesta = i;
      if (i == prog.correcta) {
        respondio = true;
        _mensaje = '¡Correcto! 🎉 ${prog.logro}';
      } else {
        errores++;
        _mensaje = '¡Casi! Pista: vuelve a mirar las cajas de la memoria y la pantalla. ${prog.pregunta}';
      }
    });
  }

  void responderEntrada(Object v) {
    setState(() {
      maquina.responder(v);
      if (!_nombres.contains(maquina.esperando?.variable ?? '')) {
        for (final k in maquina.memoria.keys) {
          if (!_nombres.contains(k)) _nombres.add(k);
        }
      }
      _mensaje = 'Se guardó tu respuesta en la caja. Sigue con «Paso».';
      if (maquina.terminado) _fin();
    });
  }

  void reiniciar() => setState(_nuevo);

  void siguiente() {
    if (n < widget.programas.length - 1) {
      setState(() {
        n++;
        _nuevo();
      });
    } else {
      terminarPaso(context, actividad: widget.actividad, estrellas: estrellasPorErrores(errores), titulo: '¡${widget.titulo}!', mensaje: widget.mensajeFinal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filas = _filas(prog.instrucciones);
    final esperando = maquina.esperando;
    final mostrarOpciones = prog.antes ? !respondio : maquina.terminado && !respondio;
    return Escenario(
      velo: 0.08,
      colorVelo: widget.color,
      children: [
        encabezadoEle(widget.seccion, widget.programas.length > 1 ? '${widget.titulo} · ${n + 1} de ${widget.programas.length}' : widget.titulo, widget.color),
        Positioned(left: 8, top: 60, width: 230, height: 160, child: GloboZatiEle(_mensaje, tam: 13)),
        // Opciones (predicción, pregunta final o dato que pide el programa)
        Positioned(
          left: 8,
          top: 228,
          width: 230,
          height: 244,
          child: PanelEle(
            titulo: esperando != null ? 'Escribe tu dato' : (prog.antes ? 'Tu predicción' : 'Tu respuesta'),
            icono: esperando != null ? Icons.keyboard_rounded : Icons.lightbulb_rounded,
            color: widget.color,
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (esperando != null)
                  for (final o in esperando.opciones) _opcion(_valorTexto(o), false, () => responderEntrada(o), 'Responder ${_valorTexto(o)}')
                else ...[
                  Text(prog.pregunta, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, height: 1.15)),
                  const SizedBox(height: 6),
                  for (final (i, o) in prog.opciones.indexed)
                    _opcion(o, respuesta == i, mostrarOpciones ? () => elegir(i) : null, 'Opción $o',
                        bien: respondio && i == prog.correcta, mal: respondio && respuesta == i && i != prog.correcta),
                ],
              ]),
            ),
          ),
        ),
        // Código
        Positioned(
          left: 246,
          top: 60,
          width: 330,
          height: 352,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFF263238), borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('📄 Programa: ${prog.titulo}', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800)),
              const Divider(color: Colors.white24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    for (final (i, f) in filas.indexed)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 3),
                        padding: EdgeInsets.only(left: 6 + 20.0 * f.sangria, right: 6, top: 3, bottom: 3),
                        decoration: BoxDecoration(
                          color: f.instr != null && identical(f.instr, maquina.actual) ? const Color(0xFF546E7A) : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border:
                              Border.all(color: f.instr != null && identical(f.instr, maquina.actual) ? const Color(0xFFFFD600) : Colors.transparent, width: 2),
                        ),
                        child: Row(children: [
                          SizedBox(width: 20, child: Text('${i + 1}', style: const TextStyle(color: Colors.white38, fontSize: 12, fontFamily: 'monospace'))),
                          Expanded(
                            child: Text(f.texto,
                                style: TextStyle(
                                    color: f.instr?.tipo == TipoInstr.si || f.instr == null ? const Color(0xFFCE93D8) : const Color(0xFFECEFF1),
                                    fontFamily: 'monospace',
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700)),
                          ),
                          if (f.instr?.nota != null) Text(f.instr!.nota!.split(' ').first, style: const TextStyle(fontSize: 16)),
                        ]),
                      ),
                  ]),
                ),
              ),
            ]),
          ),
        ),
        // Memoria y pantalla
        Positioned(
          left: 584,
          top: 60,
          width: 268,
          height: 352,
          child: Column(children: [
            Expanded(
              flex: 3,
              child: PanelEle(
                titulo: 'Memoria (las cajas)',
                icono: Icons.inventory_2_rounded,
                color: widget.color,
                child: _nombres.isEmpty
                    ? const Text('Aquí aparecen las cajas cuando el programa guarde algo.', style: TextStyle(fontSize: 13, color: Colors.black54))
                    : Wrap(spacing: 8, runSpacing: 10, children: [
                        for (final (i, k) in _nombres.indexed) CajaVariable(nombre: k, valor: maquina.memoria[k], color: _coloresVar[i % _coloresVar.length]),
                      ]),
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: const Color(0xFF0D47A1), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFF90CAF9), width: 3)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('🖥️ Pantalla', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w800)),
                  for (final l in maquina.pantalla) Text(l, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
                ]),
              ),
            ),
          ]),
        ),
        Positioned(
          left: 246,
          top: 420,
          child: Row(children: [
            Tooltip(
              message: 'Ejecutar una línea',
              child: BotonJuego(
                  texto: 'Paso',
                  icono: Icons.play_arrow_rounded,
                  color: const Color(0xFF2DB84C),
                  onTap: puedeCorrer && !maquina.terminado && esperando == null ? paso : null),
            ),
            const SizedBox(width: 8),
            Tooltip(
                message: 'Volver a empezar',
                child: BotonJuego(texto: 'Reiniciar', icono: Icons.replay_rounded, color: const Color(0xFF78909C), onTap: completo ? null : reiniciar)),
          ]),
        ),
        if (completo)
          Positioned(left: 690, top: 420, child: BotonSiguiente(texto: n < widget.programas.length - 1 ? 'Siguiente programa' : 'Terminar', onTap: siguiente)),
        const BotonVolverEscena(),
      ],
    );
  }

  Widget _opcion(String texto, bool sel, VoidCallback? onTap, String tooltip, {bool bien = false, bool mal = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Tooltip(
          message: tooltip,
          child: Material(
            color: bien ? const Color(0xFFC8E6C9) : (mal ? const Color(0xFFFFCDD2) : (sel ? widget.color.withValues(alpha: 0.25) : const Color(0xFFF5F5F5))),
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Text(texto, style: TextStyle(fontSize: 13.5, fontWeight: sel ? FontWeight.w800 : FontWeight.w600)),
              ),
            ),
          ),
        ),
      );
}

/// Una caja de la memoria con su etiqueta y su valor.
class CajaVariable extends StatelessWidget {
  const CajaVariable({super.key, required this.nombre, required this.valor, required this.color, this.oculto = false});
  final String nombre;
  final Object? valor;
  final Color color;
  final bool oculto;
  @override
  Widget build(BuildContext context) => Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
          child: Text(nombre, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
          child: Container(
            key: ValueKey('$nombre-$valor-$oculto'),
            constraints: const BoxConstraints(minWidth: 70),
            margin: const EdgeInsets.only(top: 2),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
                color: Color.lerp(color, Colors.white, 0.8), borderRadius: BorderRadius.circular(10), border: Border.all(color: color, width: 2.5)),
            child: Text(oculto ? '🔒' : _valorTexto(valor),
                textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color.lerp(color, Colors.black, 0.35))),
          ),
        ),
      ]);
}
