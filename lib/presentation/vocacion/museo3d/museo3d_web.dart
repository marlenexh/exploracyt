import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

/// En las pruebas se puede apagar para usar siempre el recorrido con fotos.
@visibleForTesting
bool? museo3dForzado;

/// En la web el museo 3D siempre está disponible.
bool museo3dDisponible() => museo3dForzado ?? true;

int _siguiente = 0;

/// Vista del museo en 3D dentro de un iframe. Avisa con [alMensaje] cuando se
/// toca un cuadro (`{tipo: persona, id}`) o se cambia de sala (`{tipo: sala, indice}`).
class Museo3D extends StatefulWidget {
  const Museo3D({super.key, required this.alMensaje, required this.visitados, this.sala});
  final void Function(Map<String, dynamic> mensaje) alMensaje;

  /// Archivos de retrato de las personas ya visitadas.
  final List<String> visitados;

  /// Sala donde empieza (null: afuera del museo).
  final int? sala;
  @override
  State<Museo3D> createState() => _Museo3DState();
}

class _Museo3DState extends State<Museo3D> {
  late final String _tipo = 'museo3d-${_siguiente++}';
  late final web.HTMLIFrameElement _marco;
  JSFunction? _oyente;
  bool _listo = false;

  @override
  void initState() {
    super.initState();
    final url = ui_web.assetManager.getAssetUrl('assets/museo3d/index.html');
    _marco = web.HTMLIFrameElement()
      ..src = widget.sala == null ? url : '$url?sala=${widget.sala}'
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%'
      ..allow = 'fullscreen';
    ui_web.platformViewRegistry.registerViewFactory(_tipo, (int _) => _marco);
    _oyente = ((web.MessageEvent e) {
      if (e.source != _marco.contentWindow) return;
      final dato = e.data.dartify();
      if (dato is! Map || dato['museo3d'] is! Map) return;
      final m = Map<String, dynamic>.from(dato['museo3d'] as Map);
      if (m['tipo'] == 'listo') {
        _listo = true;
        _enviarVisitados();
      }
      widget.alMensaje(m);
    }).toJS;
    web.window.addEventListener('message', _oyente);
  }

  void _enviarVisitados() {
    if (!_listo) return;
    _marco.contentWindow?.postMessage({'museoVisitados': widget.visitados}.jsify(), '*'.toJS);
  }

  @override
  void didUpdateWidget(Museo3D old) {
    super.didUpdateWidget(old);
    if (!listEquals(old.visitados, widget.visitados)) _enviarVisitados();
  }

  @override
  void dispose() {
    if (_oyente != null) web.window.removeEventListener('message', _oyente);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => HtmlElementView(viewType: _tipo);
}
