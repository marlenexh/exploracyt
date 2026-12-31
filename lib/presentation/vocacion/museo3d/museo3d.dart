/// Museo en 3D para caminar con controles, como en un videojuego.
///
/// El museo se dibuja con three.js dentro de una página web local
/// (assets/museo3d/index.html). En la web va dentro de un iframe; en Android
/// y iOS, dentro de una vista web. En los demás sistemas no está disponible y
/// la app usa el recorrido con fotos.
library;

export 'museo3d_io.dart' if (dart.library.js_interop) 'museo3d_web.dart';
