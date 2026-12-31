import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// En las pruebas se puede apagar para usar siempre el recorrido con fotos.
@visibleForTesting
bool? museo3dForzado;

/// Si este dispositivo puede mostrar el museo en 3D.
bool museo3dDisponible() => museo3dForzado ?? (!kIsWeb && (Platform.isAndroid || Platform.isIOS));

/// Vista del museo en 3D. Avisa con [alMensaje] cuando se toca un cuadro
/// (`{tipo: persona, id}`) o se cambia de sala (`{tipo: sala, indice}`).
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
  late final WebViewController _c;
  bool _listo = false;

  @override
  void initState() {
    super.initState();
    _c = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF1B1430))
      ..addJavaScriptChannel('Museo', onMessageReceived: (m) {
        final datos = jsonDecode(m.message) as Map<String, dynamic>;
        if (datos['tipo'] == 'listo') {
          _listo = true;
          _enviarVisitados();
        }
        widget.alMensaje(datos);
      });
    final sala = widget.sala;
    // loadFlutterAsset no acepta parámetros: la sala inicial se pasa al cargar.
    _c.loadFlutterAsset('assets/museo3d/index.html').then((_) {
      if (sala != null) _c.runJavaScript('window.museoIrASala && window.museoIrASala($sala)');
    });
  }

  void _enviarVisitados() {
    if (_listo) _c.runJavaScript('window.museoVisitados(${jsonEncode(widget.visitados)})');
  }

  @override
  void didUpdateWidget(Museo3D old) {
    super.didUpdateWidget(old);
    if (!listEquals(old.visitados, widget.visitados)) _enviarVisitados();
  }

  @override
  Widget build(BuildContext context) => WebViewWidget(controller: _c);
}
