import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Indicaciones según el aparato: en celular o tableta se habla del dedo;
/// en computadora, de las flechas del teclado o del mouse.

/// Para pruebas: fuerza el modo táctil (true) o de computadora (false).
@visibleForTesting
bool? forzarTactil;

/// true en celulares y tabletas (también cuando la web se abre en ellos).
bool esTactil() => forzarTactil ?? (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

/// Qué se hace en el juego o la actividad.
enum AccionControl {
  /// Mover algo por la pantalla (personaje, recolector…).
  mover,

  /// Arrastrar piezas o tarjetas a su lugar.
  arrastrar,

  /// Tocar o hacer clic en algo.
  tocar,

  /// Correr y saltar (juego de plataformas).
  correr,
}

/// Texto corto de cómo se controla, adaptado al aparato. Si hay [extra]
/// (qué tocar o qué lograr), se une en una sola frase.
String textoControl(AccionControl accion, {bool flechas = true, String? extra}) {
  final tactil = esTactil();
  final base = switch (accion) {
    AccionControl.mover =>
      tactil ? 'Arrastra tu dedo para moverte.' : (flechas ? 'Muévete con las flechas del teclado o con el mouse.' : 'Muévete arrastrando con el mouse.'),
    AccionControl.arrastrar => tactil
        ? (extra == null ? 'Arrastra con tu dedo cada pieza a su lugar.' : 'Arrastra con tu dedo')
        : (extra == null ? 'Arrastra con el mouse cada pieza a su lugar.' : 'Arrastra con el mouse'),
    AccionControl.tocar => tactil ? 'Toca con tu dedo' : (extra == null ? 'Haz clic con el mouse' : 'Haz clic con el mouse en'),
    AccionControl.correr =>
      tactil ? 'Usa los botones ◀ ▶ para correr y ⤒ para saltar.' : 'Corre con las flechas ◀ ▶ y salta con la flecha ▲ o la barra espaciadora.',
  };
  if (accion == AccionControl.tocar || accion == AccionControl.arrastrar) return extra == null ? (base.endsWith('.') ? base : '$base.') : '$base $extra';
  return extra == null ? base : '$base $extra';
}

/// Etiqueta que parpadea suavemente para que se note qué hay que hacer.
class Parpadeo extends StatefulWidget {
  const Parpadeo({super.key, required this.child, this.activo = true, this.periodo = const Duration(milliseconds: 900)});
  final Widget child;
  final bool activo;
  final Duration periodo;

  @override
  State<Parpadeo> createState() => _ParpadeoState();
}

class _ParpadeoState extends State<Parpadeo> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.periodo);

  @override
  void initState() {
    super.initState();
    if (widget.activo) _c.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(Parpadeo old) {
    super.didUpdateWidget(old);
    if (widget.activo && !_c.isAnimating) _c.repeat(reverse: true);
    if (!widget.activo && _c.isAnimating) {
      _c
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        child: widget.child,
        builder: (_, child) {
          final v = Curves.easeInOut.transform(_c.value);
          return Opacity(opacity: 1 - 0.45 * v, child: Transform.scale(scale: 1 + 0.06 * v, child: child));
        },
      );
}

/// Indicación visible (con ícono de dedo o de teclado y mouse) que parpadea.
class IndicacionControl extends StatelessWidget {
  const IndicacionControl({super.key, required this.accion, this.flechas = true, this.color = const Color(0xFF5B2EBF), this.extra, this.tam = 14});
  final AccionControl accion;
  final bool flechas;
  final Color color;

  /// Texto que sigue a la indicación (qué hay que lograr).
  final String? extra;
  final double tam;

  @override
  Widget build(BuildContext context) {
    final tactil = esTactil();
    final iconos = tactil
        ? [
            Icon(accion == AccionControl.tocar || accion == AccionControl.correr ? Icons.touch_app_rounded : Icons.swipe_rounded,
                color: Colors.white, size: tam + 6)
          ]
        : [
            if ((accion == AccionControl.mover && flechas) || accion == AccionControl.correr) Icon(Icons.keyboard_rounded, color: Colors.white, size: tam + 6),
            if (accion != AccionControl.correr) Icon(Icons.mouse_rounded, color: Colors.white, size: tam + 6),
          ];
    return Semantics(
      liveRegion: true,
      child: Parpadeo(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 6, offset: Offset(0, 2))],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            ...iconos,
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                textoControl(accion, flechas: flechas, extra: extra),
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: tam, height: 1.2),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Lleva la cuenta de las flechas del teclado presionadas.
/// Devuelve la dirección (−1…1 en x e y) para mover personajes en computadora.
class FlechasTeclado {
  final _presionadas = <LogicalKeyboardKey>{};
  bool _activo = false;

  void activar() {
    if (_activo) return;
    _activo = true;
    HardwareKeyboard.instance.addHandler(_alTecla);
  }

  void desactivar() {
    if (!_activo) return;
    _activo = false;
    _presionadas.clear();
    HardwareKeyboard.instance.removeHandler(_alTecla);
  }

  static final _teclas = {
    LogicalKeyboardKey.arrowLeft,
    LogicalKeyboardKey.arrowRight,
    LogicalKeyboardKey.arrowUp,
    LogicalKeyboardKey.arrowDown,
    LogicalKeyboardKey.space,
  };

  bool _alTecla(KeyEvent e) {
    if (!_teclas.contains(e.logicalKey)) return false;
    if (e is KeyDownEvent || e is KeyRepeatEvent) {
      _presionadas.add(e.logicalKey);
    } else if (e is KeyUpEvent) {
      _presionadas.remove(e.logicalKey);
    }
    return true;
  }

  Offset get direccion {
    var x = 0.0, y = 0.0;
    if (_presionadas.contains(LogicalKeyboardKey.arrowLeft)) x -= 1;
    if (_presionadas.contains(LogicalKeyboardKey.arrowRight)) x += 1;
    if (_presionadas.contains(LogicalKeyboardKey.arrowUp) || _presionadas.contains(LogicalKeyboardKey.space)) y -= 1;
    if (_presionadas.contains(LogicalKeyboardKey.arrowDown)) y += 1;
    return Offset(x, y);
  }
}
