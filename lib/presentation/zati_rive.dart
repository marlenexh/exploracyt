import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

import '../main.dart' show store;
import 'game_widgets.dart' show Zati;

/// Indica si el motor de Rive se pudo iniciar. Si no (sin conexión la primera
/// vez, pruebas o plataforma sin soporte), se muestra la imagen fija de Zati.
bool riveDisponible = false;

/// Inicia el motor de Rive sin detener el arranque de la aplicación.
Future<void> iniciarRive() async {
  try {
    riveDisponible = await RiveNative.init().timeout(const Duration(seconds: 8));
  } catch (_) {
    riveDisponible = false;
  }
}

/// Zati animado (archivo Rive `assets/zati_saludo.riv`).
/// Solo se usa en la pantalla de bienvenida y en la de inicio; en el resto de
/// la plataforma Zati sigue siendo la imagen `assets/zati.png`.
class ZatiAnimado extends StatefulWidget {
  final double size;
  const ZatiAnimado({super.key, this.size = 140});

  @override
  State<ZatiAnimado> createState() => _ZatiAnimadoState();
}

class _ZatiAnimadoState extends State<ZatiAnimado> {
  FileLoader? _loader;

  @override
  void initState() {
    super.initState();
    if (riveDisponible) {
      _loader = FileLoader.fromAsset('assets/zati_saludo.riv', riveFactory: Factory.flutter);
    }
  }

  @override
  void dispose() {
    _loader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final respaldo = Zati(size: widget.size);
    if (_loader == null || store.reducirAnim) return respaldo;
    // Mismo espacio que ocupa la imagen de Zati, para no mover el diseño.
    return Semantics(
      label: 'Zati, el temazate, saluda',
      child: SizedBox(
        width: widget.size * .9,
        height: widget.size * 1.2 + 10,
        child: RiveWidgetBuilder(
          fileLoader: _loader!,
          builder: (context, state) => switch (state) {
            RiveLoaded() => RiveWidget(controller: state.controller, fit: Fit.contain),
            _ => respaldo,
          },
        ),
      ),
    );
  }
}
