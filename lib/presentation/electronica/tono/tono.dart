/// Tonos sencillos (para el zumbador). En la web usa Web Audio; en otras
/// plataformas no suena, pero la animación del zumbador sigue funcionando.
export 'tono_stub.dart' if (dart.library.js_interop) 'tono_web.dart';
