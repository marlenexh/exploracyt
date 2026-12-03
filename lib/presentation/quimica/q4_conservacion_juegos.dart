import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/comunes.dart';
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';
import 'q3_comun.dart' show termometro;
import 'q4_descomposicion.dart' show fresa, panMohoso, moho, malOlor;

/// Química · Tema 4 · Misión 2: laboratorio de las cámaras experimentales,
/// el juego de las cintas transportadoras y la sopa de letras.

Paint _p(Color c) => Paint()..color = c;

// ===========================================================================
// Laboratorio (Flame): dos cámaras experimentales
// ===========================================================================

class MuestraCamara {
  const MuestraCamara(this.clave, this.emoji, this.nombre, this.rapidez);
  final String clave, emoji, nombre;
  final double rapidez;
}

const muestrasCamara = [
  MuestraCamara('fresa', '🍓', 'Fresa', 0.16),
  MuestraCamara('pan', '🍞', 'Pan', 0.11),
  MuestraCamara('carne', '🥩', 'Carne', 0.18),
];

class CamaraExperimental {
  int? muestra;
  double temp = 22;
  bool humedo = true, aire = true, abierta = false;
  double puerta = 0, deterioro = 0;

  double get rapidezTemp => temp <= -5 ? 0.02 : (temp <= 8 ? 0.2 : 0.2 + (temp - 8) / 14 * 0.8);
  double get factor => rapidezTemp * (humedo ? 1 : 0.35) * (aire ? 1 : 0.45);
}

class ModeloCamaras extends ModeloJuego {
  static const camaras = [Rect.fromLTWH(14, 34, 262, 236), Rect.fromLTWH(332, 34, 262, 236)];
  static const minT = -20.0, maxT = 45.0;
  static Offset muestraEnBandeja(int i) => Offset(214 + i * 90.0, 314);
  static Rect interior(int k) => Rect.fromLTWH(camaras[k].left + 12, camaras[k].top + 44, camaras[k].width - 74, camaras[k].height - 56);
  static Offset baseTermometro(int k) => Offset(camaras[k].right - 30, camaras[k].bottom - 22);
  static const altoTermometro = 160.0;
  static Offset botonHumedad(int k) => Offset(camaras[k].left + 30, camaras[k].top + 22);
  static Offset botonAire(int k) => Offset(camaras[k].left + 80, camaras[k].top + 22);

  final cam = [CamaraExperimental(), CamaraExperimental()];
  final comparaciones = <String>{};
  int? seleccion, arrastrando, ajustando;
  Offset? puntero;
  bool corriendo = false;
  double dia = 0, tiempo = 0;
  String? aviso;

  @override
  void reiniciar() {
    for (final c in cam) {
      c
        ..muestra = null
        ..temp = 22
        ..humedo = true
        ..aire = true
        ..abierta = false
        ..puerta = 0
        ..deterioro = 0;
    }
    comparaciones.clear();
    seleccion = arrastrando = ajustando = null;
    corriendo = false;
    dia = 0;
    aviso = null;
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    for (final c in cam) {
      final meta = c.abierta && !corriendo ? 1.0 : 0.0;
      c.puerta += (meta - c.puerta).clamp(-dt * 3, dt * 3);
    }
    if (!corriendo) return;
    dia += dt * 2;
    for (var k = 0; k < 2; k++) {
      final c = cam[k];
      c.deterioro = math.min(1.4, muestrasCamara[c.muestra!].rapidez * c.factor * dia);
      if (c.deterioro > 0.3 && azar.nextDouble() < dt * 3 * c.deterioro) {
        final r = interior(k);
        efecto(Offset(r.left + 20 + azar.nextDouble() * (r.width - 40), r.top + 30 + azar.nextDouble() * 60), const Color(0xFF9CCC65));
      }
    }
    if (dia >= 7) {
      dia = 7;
      corriendo = false;
      _resultado();
    }
    notifyListeners();
  }

  List<String> get diferencias => [
        if ((cam[0].temp - cam[1].temp).abs() >= 6) 'temperatura',
        if (cam[0].humedo != cam[1].humedo) 'humedad',
        if (cam[0].aire != cam[1].aire) 'aire',
      ];

  String _estado(double d) => d < 0.3 ? 'casi fresca' : (d < 0.7 ? 'empieza a descomponerse' : 'echada a perder');

  void _resultado() {
    final v = diferencias.single;
    comparaciones.add(v);
    final mejor = cam[0].deterioro <= cam[1].deterioro ? 0 : 1;
    final porque = switch (v) {
      'temperatura' => 'el frío frena a los microorganismos y el calor los acelera',
      'humedad' => 'sin humedad los microorganismos casi no crecen',
      _ => 'sin aire (al vacío) hay menos oxidación y menos microorganismos',
    };
    aviso =
        'Día 7 → Cámara A: ${_estado(cam[0].deterioro)}; Cámara B: ${_estado(cam[1].deterioro)}. La cámara ${mejor == 0 ? 'A' : 'B'} conservó mejor: $porque.';
    puntos = comparaciones.length;
    if (comparaciones.length == 3) terminar(true);
  }

  bool get puedeCorrer => cam.every((c) => c.muestra != null) && !corriendo;

  void correr() {
    if (!jugando || corriendo) return;
    if (cam.any((c) => c.muestra == null)) {
      aviso = '🤔 Coloca una muestra en cada cámara.';
    } else if (cam[0].muestra != cam[1].muestra) {
      aviso = '🤔 Para comparar, pon el MISMO alimento en las dos cámaras.';
      errores++;
    } else if (diferencias.length != 1) {
      aviso = diferencias.isEmpty
          ? '🤔 Las dos cámaras están iguales. Cambia UNA condición (temperatura, humedad o aire) en una de ellas.'
          : '🤔 Cambiaste ${diferencias.join(' y ')}. Cambia solo UNA condición para saber cuál influye.';
      errores++;
    } else if (comparaciones.contains(diferencias.single)) {
      aviso = '✅ Ya comparaste la ${diferencias.single}. Prueba ahora con otra condición.';
    } else {
      HapticFeedback.mediumImpact();
      for (final c in cam) {
        c
          ..abierta = false
          ..deterioro = 0;
      }
      dia = 0;
      corriendo = true;
      aviso = null;
    }
    notifyListeners();
  }

  void colocar(int k, int muestra) {
    if (corriendo) return;
    cam[k]
      ..muestra = muestra
      ..deterioro = 0
      ..abierta = true;
    seleccion = null;
    efecto(interior(k).center, const Color(0xFFFFF176));
    notifyListeners();
  }

  void ponerTemperatura(int k, double t) {
    if (corriendo) return;
    cam[k].temp = t.clamp(minT, maxT).roundToDouble();
    notifyListeners();
  }

  void alternarHumedad(int k) {
    if (corriendo) return;
    cam[k].humedo = !cam[k].humedo;
    notifyListeners();
  }

  void alternarAire(int k) {
    if (corriendo) return;
    cam[k].aire = !cam[k].aire;
    notifyListeners();
  }

  void alternarPuerta(int k) {
    if (corriendo) return;
    cam[k].abierta = !cam[k].abierta;
    notifyListeners();
  }

  void vaciar() {
    if (corriendo) return;
    for (final c in cam) {
      c
        ..muestra = null
        ..deterioro = 0;
    }
    aviso = null;
    notifyListeners();
  }

  double _tempEn(int k, double y) {
    final abajo = baseTermometro(k).dy;
    return minT + (abajo - y) / altoTermometro * (maxT - minT);
  }

  void tocar(Offset p) {
    if (!jugando || corriendo) return;
    for (var i = 0; i < muestrasCamara.length; i++) {
      if ((p - muestraEnBandeja(i)).distance < 34) {
        seleccion = seleccion == i ? null : i;
        notifyListeners();
        return;
      }
    }
    for (var k = 0; k < 2; k++) {
      if ((p - botonHumedad(k)).distance < 20) return alternarHumedad(k);
      if ((p - botonAire(k)).distance < 20) return alternarAire(k);
      final b = baseTermometro(k);
      if ((p.dx - b.dx).abs() < 22 && p.dy < b.dy + 10 && p.dy > b.dy - altoTermometro - 10) return ponerTemperatura(k, _tempEn(k, p.dy));
      if (interior(k).contains(p)) {
        if (seleccion != null) return colocar(k, seleccion!);
        return alternarPuerta(k);
      }
    }
  }

  void arrastrar(Offset p) {
    if (!jugando || corriendo) return;
    if (puntero == null) {
      arrastrando = ajustando = null;
      for (var i = 0; i < muestrasCamara.length; i++) {
        if ((p - muestraEnBandeja(i)).distance < 34) arrastrando = i;
      }
      for (var k = 0; k < 2; k++) {
        final b = baseTermometro(k);
        if ((p.dx - b.dx).abs() < 24 && p.dy < b.dy + 10 && p.dy > b.dy - altoTermometro - 10) ajustando = k;
      }
    }
    puntero = p;
    if (ajustando != null) ponerTemperatura(ajustando!, _tempEn(ajustando!, p.dy));
    notifyListeners();
  }

  void soltar() {
    final p = puntero, a = arrastrando;
    puntero = null;
    arrastrando = ajustando = null;
    if (p != null && a != null) {
      for (var k = 0; k < 2; k++) {
        if (camaras[k].contains(p)) return colocar(k, a);
      }
    }
    notifyListeners();
  }

  @override
  int get estrellas => errores <= 1 ? 3 : (errores <= 4 ? 2 : 1);

  @override
  String get marcador =>
      '🧪 Comparaciones: ${comparaciones.length}/3\n${['temperatura', 'humedad', 'aire'].map((v) => '${comparaciones.contains(v) ? '✅' : '⬜'} $v').join('\n')}';

  @override
  String get mensaje {
    if (terminado) return '¡Experimento completo! La temperatura, la humedad y el aire cambian la rapidez con que se descompone un alimento.';
    if (!jugando) {
      return 'Tienes dos cámaras experimentales. Pon el mismo alimento en las dos, cambia UNA condición (temperatura, humedad o aire) y compara qué pasa en 7 días.';
    }
    if (corriendo) return '⏳ Día ${dia.floor()}… observa las dos cámaras.';
    if (aviso != null) return aviso!;
    if (cam.any((c) => c.muestra == null)) return 'Arrastra una muestra de la bandeja a cada cámara (o tócala y luego toca la cámara).';
    return 'Arrastra el termómetro, toca 💧 (humedad) o 💨 (aire) para cambiar UNA condición. Luego presiona «Cerrar y pasar 7 días».';
  }
}

void carneCruda(Canvas c, Offset centro, double tam, double d) {
  c.drawOval(Rect.fromCenter(center: centro, width: tam, height: tam * 0.62), _p(Color.lerp(const Color(0xFFE57373), const Color(0xFF8D6E63), d)!));
  c.drawOval(Rect.fromCenter(center: centro.translate(-tam * 0.15, -tam * 0.05), width: tam * 0.35, height: tam * 0.2), _p(const Color(0xFFFFEBEE)));
  moho(c, Rect.fromCenter(center: centro, width: tam, height: tam * 0.62), (d - 0.5) * 2, n: 5, color: const Color(0xFF9CCC65));
}

void _muestra(Canvas c, int i, Offset centro, double tam, double d) {
  switch (muestrasCamara[i].clave) {
    case 'fresa':
      fresa(c, centro, tam, d);
    case 'pan':
      panMohoso(c, centro.translate(0, tam / 2), tam, d);
    default:
      carneCruda(c, centro, tam, d);
  }
}

List<Component> capasCamaras(ModeloCamaras m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFE0F2F1)));
        // Bandeja con muestras
        c.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(160, 284, 288, 60), const Radius.circular(14)), _p(const Color(0xFFB0BEC5)));
        for (var i = 0; i < muestrasCamara.length; i++) {
          final p = ModeloCamaras.muestraEnBandeja(i);
          if (m.seleccion == i) c.drawCircle(p, 30, _p(const Color(0x88FFEB3B)));
          if (m.arrastrando != i) dibujarEmoji(c, muestrasCamara[i].emoji, p, 38);
        }
        for (var k = 0; k < 2; k++) {
          final cm = m.cam[k];
          final r = ModeloCamaras.camaras[k];
          c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(16)), _p(const Color(0xFF90A4AE)));
          c.drawRRect(
              RRect.fromRectAndRadius(r, const Radius.circular(16)),
              Paint()
                ..color = const Color(0xFF455A64)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 4);
          final dentro = ModeloCamaras.interior(k);
          final f = ((cm.temp - ModeloCamaras.minT) / (ModeloCamaras.maxT - ModeloCamaras.minT)).clamp(0.0, 1.0);
          c.drawRRect(RRect.fromRectAndRadius(dentro, const Radius.circular(10)), _p(Color.lerp(const Color(0xFFB3E5FC), const Color(0xFFFFCC80), f)!));
          if (cm.temp < 0) {
            for (var j = 0; j < 8; j++) {
              dibujarEmoji(c, '❄️', Offset(dentro.left + (j * 37 % dentro.width), dentro.top + ((m.tiempo * 15 + j * 29) % dentro.height)), 11);
            }
          }
          if (cm.humedo) {
            for (var j = 0; j < 7; j++) {
              c.drawCircle(
                  Offset(dentro.left + 10 + (j * 31 % (dentro.width - 20)), dentro.top + 12 + (j * 47 % (dentro.height - 24))), 3, _p(const Color(0x8829B6F6)));
            }
          }
          if (!cm.aire) {
            c.drawRRect(RRect.fromRectAndRadius(dentro.deflate(16), const Radius.circular(18)), _p(const Color(0x55FFFFFF)));
            textoEn(c, 'AL VACÍO', dentro.bottomCenter.translate(0, -12), tam: 10, color: Colors.white, fondo: const Color(0xFF6D4C41));
          }
          final mu = cm.muestra;
          if (mu != null) {
            final d = cm.deterioro.clamp(0.0, 1.0);
            _muestra(c, mu, dentro.center.translate(0, 18), 90, d);
            malOlor(c, dentro.center.translate(0, -40), m.tiempo, (cm.deterioro - 0.6) * 2);
          } else {
            textoEn(c, 'Vacía', dentro.center, tam: 13, color: const Color(0xFF546E7A));
          }
          // Puerta de vidrio que sube y baja
          final alto = dentro.height * (1 - cm.puerta);
          if (alto > 1) {
            final pr = Rect.fromLTWH(dentro.left, dentro.top, dentro.width, alto);
            c.drawRect(pr, _p(const Color(0x5590CAF9)));
            c.drawRect(
                pr,
                Paint()
                  ..color = const Color(0xFF607D8B)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 6);
            c.drawLine(
                Offset(pr.left + 12, pr.top + 12),
                Offset(pr.left + 40, pr.top + 40),
                Paint()
                  ..color = const Color(0x88FFFFFF)
                  ..strokeWidth = 4);
            c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(pr.center.dx, pr.bottom - 10), width: 40, height: 8), const Radius.circular(4)),
                _p(const Color(0xFF455A64)));
          }
          // Controles de la cámara
          textoEn(c, 'Cámara ${k == 0 ? 'A' : 'B'}', Offset(r.center.dx + 50, r.top + 22), tam: 13, color: Colors.white, fondo: const Color(0xFF455A64));
          for (final (pos, emoji, activo) in [
            (ModeloCamaras.botonHumedad(k), cm.humedo ? '💧' : '🌵', cm.humedo),
            (ModeloCamaras.botonAire(k), cm.aire ? '💨' : '📦', cm.aire),
          ]) {
            c.drawCircle(pos, 18, _p(activo ? Colors.white : const Color(0xFFFFE0B2)));
            dibujarEmoji(c, emoji, pos, 22);
          }
          final b = ModeloCamaras.baseTermometro(k);
          termometro(c, b, ModeloCamaras.altoTermometro, cm.temp, min: ModeloCamaras.minT, max: ModeloCamaras.maxT);
          c.drawCircle(Offset(b.dx, b.dy - ModeloCamaras.altoTermometro * f), 10, _p(const Color(0xFF5E35B1)));
          c.drawCircle(Offset(b.dx, b.dy - ModeloCamaras.altoTermometro * f), 5, _p(Colors.white));
          // Barra de deterioro
          final barra = Rect.fromLTWH(r.left + 12, r.bottom - 10, dentro.width, 6);
          c.drawRect(barra, _p(const Color(0xFFCFD8DC)));
          c.drawRect(Rect.fromLTWH(barra.left, barra.top, barra.width * cm.deterioro.clamp(0.0, 1.0), 6),
              _p(Color.lerp(const Color(0xFF66BB6A), const Color(0xFF6D4C41), cm.deterioro.clamp(0.0, 1.0))!));
        }
        if (m.corriendo || m.dia > 0) {
          textoEn(c, '📅 Día ${m.dia.floor()}', const Offset(304, 152), tam: 16, color: Colors.white, fondo: const Color(0xFF5E35B1));
        }
        // Muestra que se arrastra
        final a = m.arrastrando, p = m.puntero;
        if (a != null && p != null) dibujarEmoji(c, muestrasCamara[a].emoji, p, 44);
      }),
    ];

Widget labCamaras(String actividad, {Color color = const Color(0xFF7CB342)}) => PantallaMiniJuego<ModeloCamaras>(
      actividad: actividad,
      titulo: 'Las cámaras experimentales',
      seccion: 'Laboratorio',
      color: color,
      crearModelo: ModeloCamaras.new,
      capas: capasCamaras,
      aprendizaje: 'El frío, la falta de humedad y la falta de aire hacen que los alimentos se descompongan más despacio.',
      alTocar: (m, p) => m.tocar(p),
      alArrastrar: (m, p) => m.arrastrar(p),
      alSoltar: (m) => m.soltar(),
      control: AccionControl.arrastrar,
      meta: 'las muestras y el termómetro; compara una condición a la vez.',
      controles: (context, m) {
        if (!m.jugando) return const SizedBox();
        return Wrap(spacing: 4, runSpacing: 4, children: [
          Parpadeo(
            activo: m.puedeCorrer,
            periodo: const Duration(milliseconds: 1300),
            child: ChipEle(texto: '⏩ Cerrar y pasar 7 días', activo: m.puedeCorrer, color: const Color(0xFF5E35B1), onTap: m.correr),
          ),
          ChipEle(texto: '🧹 Vaciar cámaras', activo: !m.corriendo, color: const Color(0xFF546E7A), onTap: m.vaciar),
        ]);
      },
    );

// ===========================================================================
// Juego (Flame): la fábrica de conservación con cintas transportadoras
// ===========================================================================

class MaquinaFabrica {
  const MaquinaFabrica(this.id, this.nombre, this.emoji, this.color);
  final String id, nombre, emoji;
  final Color color;
}

const maquinasFabrica = {
  'refri': MaquinaFabrica('refri', 'Refrigerador', '🧊', Color(0xFF29B6F6)),
  'congelador': MaquinaFabrica('congelador', 'Congelador', '❄️', Color(0xFF3949AB)),
  'deshidratador': MaquinaFabrica('deshidratador', 'Deshidratador', '🌞', Color(0xFFFFA000)),
  'termico': MaquinaFabrica('termico', 'Tratamiento térmico', '🔥', Color(0xFFE53935)),
};

class PedidoFabrica {
  const PedidoFabrica(this.emoji, this.nombre, this.procesos, this.entrada, this.salida, this.maquinas, this.cajas, this.solucion);
  final String emoji, nombre;
  final List<String> procesos;
  final int entrada, salida;
  final Map<(int, int), String> maquinas;
  final Set<(int, int)> cajas;

  /// Una ruta que funciona (para la pista y las pruebas): celda → dirección.
  final Map<(int, int), int> solucion;
}

/// Direcciones: 1 derecha, 2 abajo, 3 arriba, 4 izquierda.
const _d = 1, _ab = 2, _ar = 3;

const pedidosFabrica = [
  PedidoFabrica('🍓', 'Fresas congeladas', ['congelador'], 1, 1, {(3, 1): 'congelador', (3, 3): 'refri'}, {},
      {(0, 1): _d, (1, 1): _d, (2, 1): _d, (4, 1): _d, (5, 1): _d, (6, 1): _d}),
  PedidoFabrica('🥛', 'Leche pasteurizada y fría', ['termico', 'refri'], 0, 3, {(2, 0): 'termico', (4, 3): 'refri', (4, 0): 'congelador'}, {(2, 2), (5, 1)},
      {(0, 0): _d, (1, 0): _d, (3, 0): _ab, (3, 1): _ab, (3, 2): _ab, (3, 3): _d, (5, 3): _d, (6, 3): _d}),
  PedidoFabrica('🥭', 'Mango deshidratado', ['deshidratador'], 2, 2, {(3, 0): 'deshidratador', (3, 2): 'congelador'}, {(3, 1), (3, 3)},
      {(0, 2): _d, (1, 2): _ar, (1, 1): _ar, (1, 0): _d, (2, 0): _d, (4, 0): _ab, (4, 1): _ab, (4, 2): _d, (5, 2): _d, (6, 2): _d}),
  PedidoFabrica('🥩', 'Carne refrigerada', ['refri'], 3, 0, {(2, 3): 'congelador', (3, 0): 'termico', (5, 0): 'refri'}, {(1, 1), (4, 2)},
      {(0, 3): _ar, (0, 2): _ar, (0, 1): _ar, (0, 0): _d, (1, 0): _d, (2, 0): _ab, (2, 1): _d, (3, 1): _d, (4, 1): _ar, (4, 0): _d, (6, 0): _d}),
  PedidoFabrica(
      '🫛',
      'Chícharos congelados',
      ['termico', 'congelador'],
      1,
      2,
      {(2, 1): 'deshidratador', (2, 3): 'termico', (5, 0): 'congelador', (5, 3): 'refri'},
      {(4, 2), (1, 1)},
      {(0, 1): _ab, (0, 2): _ab, (0, 3): _d, (1, 3): _d, (3, 3): _ar, (3, 2): _ar, (3, 1): _ar, (3, 0): _d, (4, 0): _d, (6, 0): _ab, (6, 1): _ab, (6, 2): _d}),
];

class ModeloFabrica extends ModeloJuego {
  static const columnas = 7, filas = 4, lado = 62.0;
  static const origen = Offset(88, 44);
  static Rect celda(int c, int f) => Rect.fromLTWH(origen.dx + c * lado, origen.dy + f * lado, lado, lado);
  static Offset centroDe(int c, int f) => celda(c, f).center;

  int nivel = 0;
  final cintas = <(int, int), int>{};

  /// 1..4 = cinta en esa dirección, 0 = borrar.
  int herramienta = 1;
  bool corriendo = false, pista = false;
  (int, int) pos = (-1, 0), antes = (-1, 0);
  int dir = 1, pasos = 0;
  double avance = 0, pausa = 0, tiempo = 0;
  final procesos = <String>[];
  String? aviso;
  bool _exito = false;

  PedidoFabrica get pedido => pedidosFabrica[nivel];

  @override
  void reiniciar() {
    nivel = 0;
    _nuevoNivel();
  }

  void _nuevoNivel() {
    cintas.clear();
    corriendo = pista = false;
    procesos.clear();
    aviso = null;
    pausa = 0;
    _exito = false;
    pos = antes = (-1, pedido.entrada);
  }

  void elegirHerramienta(int h) {
    herramienta = h;
    notifyListeners();
  }

  void poner(int c, int f, int d) {
    if (corriendo) return;
    if (c < 0 || f < 0 || c >= columnas || f >= filas) return;
    if (pedido.maquinas.containsKey((c, f)) || pedido.cajas.contains((c, f))) return;
    if (d == 0 || cintas[(c, f)] == d) {
      cintas.remove((c, f));
    } else {
      cintas[(c, f)] = d;
    }
    aviso = null;
    notifyListeners();
  }

  void tocar(Offset p) {
    if (!jugando) return;
    final c = ((p.dx - origen.dx) / lado).floor(), f = ((p.dy - origen.dy) / lado).floor();
    poner(c, f, herramienta);
  }

  void limpiar() {
    if (corriendo) return;
    cintas.clear();
    aviso = null;
    notifyListeners();
  }

  void verPista() {
    pista = !pista;
    notifyListeners();
  }

  void encender() {
    if (!jugando || corriendo || pausa > 0) return;
    HapticFeedback.lightImpact();
    procesos.clear();
    pos = antes = (-1, pedido.entrada);
    dir = 1;
    pasos = 0;
    avance = 0;
    corriendo = true;
    aviso = null;
    notifyListeners();
  }

  static (int, int) _mover((int, int) p, int d) => switch (d) { 1 => (p.$1 + 1, p.$2), 2 => (p.$1, p.$2 + 1), 3 => (p.$1, p.$2 - 1), _ => (p.$1 - 1, p.$2) };

  void _fallo(String porque) {
    corriendo = false;
    errores++;
    aviso = porque;
    efecto(centroDe(pos.$1.clamp(0, columnas - 1), pos.$2.clamp(0, filas - 1)), const Color(0xFF9E9E9E), '¡Ups!');
  }

  void _llegar() {
    pasos++;
    final (c, f) = pos;
    if (c == columnas) {
      if (f != pedido.salida) return _fallo('🤔 El ${pedido.nombre.toLowerCase()} salió por el lugar equivocado. Llévalo hasta el camión 🚚.');
      if (listEquals(procesos, pedido.procesos)) {
        corriendo = false;
        _exito = true;
        puntos++;
        pausa = 1.6;
        aviso = '✅ ¡Pedido listo! ${pedido.emoji} ${pedido.nombre}.';
        efecto(Offset(origen.dx + columnas * lado + 30, centroDe(0, f).dy), const Color(0xFF66BB6A), '¡Listo!');
        return;
      }
      final hecho = procesos.isEmpty ? 'sin procesar' : procesos.map((p) => maquinasFabrica[p]!.nombre.toLowerCase()).join(' → ');
      final pide = pedido.procesos.map((p) => maquinasFabrica[p]!.nombre.toLowerCase()).join(' → ');
      return _fallo('🤔 El pedido llegó $hecho, pero se necesitaba: $pide.');
    }
    if (c < 0 || f < 0 || c > columnas || f >= filas) return _fallo('🤔 ¡El alimento se cayó de la fábrica! Revisa las cintas.');
    if (pedido.cajas.contains((c, f))) return _fallo('🤔 El alimento chocó con una caja. Busca otro camino.');
    final maq = pedido.maquinas[(c, f)];
    if (maq != null) {
      procesos.add(maq);
      efecto(centroDe(c, f), maquinasFabrica[maq]!.color, maquinasFabrica[maq]!.emoji);
      return;
    }
    final cinta = cintas[(c, f)];
    if (cinta == null) return _fallo('🤔 ¡Falta una cinta! El alimento se cayó al piso.');
    dir = cinta;
    if (pasos > 60) _fallo('🤔 El alimento da vueltas sin salir.');
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (pausa > 0) {
      pausa -= dt;
      if (pausa <= 0 && _exito) {
        if (nivel == pedidosFabrica.length - 1) return terminar(true);
        nivel++;
        _nuevoNivel();
      }
      notifyListeners();
      return;
    }
    if (!corriendo) return;
    avance += dt / 0.3;
    while (avance >= 1 && corriendo) {
      avance -= 1;
      antes = pos;
      pos = _mover(pos, dir);
      _llegar();
    }
    notifyListeners();
  }

  /// Posición dibujada del alimento.
  Offset get posicionAlimento {
    Offset centro((int, int) p) => Offset(origen.dx + (p.$1 + 0.5) * lado, origen.dy + (p.$2 + 0.5) * lado);
    final siguiente = corriendo ? _mover(pos, dir) : pos;
    return Offset.lerp(centro(pos), centro(siguiente), corriendo ? avance : 0)!;
  }

  @override
  int get estrellas => errores <= 3 ? 3 : (errores <= 7 ? 2 : 1);

  @override
  String get marcador => '📦 Pedidos: $puntos/${pedidosFabrica.length}\n❌ Intentos fallidos: $errores';

  @override
  String get mensaje {
    if (terminado) return '¡Tu fábrica funciona! Cada alimento necesita su método: frío, calor o quitarle el agua.';
    if (!jugando) {
      return 'Construye la fábrica: coloca cintas transportadoras para llevar cada alimento por las máquinas de conservación que pide el pedido, hasta el camión 🚚.';
    }
    if (aviso != null) return aviso!;
    if (corriendo) return '⚙️ La fábrica está trabajando…';
    final ruta = pedido.procesos.map((p) => '${maquinasFabrica[p]!.emoji} ${maquinasFabrica[p]!.nombre}').join(' → ');
    return 'Pedido ${nivel + 1}: ${pedido.emoji} ${pedido.nombre}. Debe pasar por: $ruta. ¡Evita las otras máquinas!';
  }
}

void _flecha(Canvas c, Offset centro, int dir, double tam, Color color) {
  final a = switch (dir) { 1 => 0.0, 2 => math.pi / 2, 3 => -math.pi / 2, _ => math.pi };
  c.save();
  c.translate(centro.dx, centro.dy);
  c.rotate(a);
  c.drawPath(
      Path()
        ..moveTo(tam * 0.5, 0)
        ..lineTo(-tam * 0.1, -tam * 0.45)
        ..lineTo(-tam * 0.1, -tam * 0.18)
        ..lineTo(-tam * 0.5, -tam * 0.18)
        ..lineTo(-tam * 0.5, tam * 0.18)
        ..lineTo(-tam * 0.1, tam * 0.18)
        ..lineTo(-tam * 0.1, tam * 0.45)
        ..close(),
      _p(color));
  c.restore();
}

List<Component> capasFabrica(ModeloFabrica m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFECEFF1)));
        final pd = m.pedido;
        textoJuego(c, 'Pedido ${m.nivel + 1}/${pedidosFabrica.length}: ${pd.emoji} ${pd.nombre}', const Offset(304, 20),
            tam: 14, fondo: const Color(0xFF455A64));
        for (var f = 0; f < ModeloFabrica.filas; f++) {
          for (var col = 0; col < ModeloFabrica.columnas; col++) {
            final r = ModeloFabrica.celda(col, f).deflate(2);
            c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(8)), _p(const Color(0xFFCFD8DC)));
          }
        }
        // Entrada y salida
        final ent = ModeloFabrica.celda(-1, pd.entrada).deflate(4).translate(-8, 0);
        c.drawRRect(RRect.fromRectAndRadius(ent, const Radius.circular(10)), _p(const Color(0xFF8D6E63)));
        dibujarEmoji(c, pd.emoji, ent.center, 30);
        textoJuego(c, 'Entrada', ent.bottomCenter.translate(0, -6), tam: 9);
        final sal = ModeloFabrica.celda(ModeloFabrica.columnas, pd.salida).deflate(4).translate(8, 0);
        c.drawRRect(RRect.fromRectAndRadius(sal, const Radius.circular(10)), _p(const Color(0xFF43A047)));
        dibujarEmoji(c, '🚚', sal.center, 30);
        // Cajas
        for (final (col, f) in pd.cajas) {
          final r = ModeloFabrica.celda(col, f).deflate(6);
          c.drawRect(r, _p(const Color(0xFFA1887F)));
          final borde = Paint()
            ..color = const Color(0xFF6D4C41)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3;
          c.drawRect(r, borde);
          c.drawLine(r.topLeft, r.bottomRight, borde);
          c.drawLine(r.topRight, r.bottomLeft, borde);
        }
        // Máquinas
        pd.maquinas.forEach((pos, id) {
          final mq = maquinasFabrica[id]!;
          final r = ModeloFabrica.celda(pos.$1, pos.$2).deflate(3);
          final necesaria = pd.procesos.contains(id);
          c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(10)), _p(aclarar(mq.color, 0.3)));
          c.drawRRect(
              RRect.fromRectAndRadius(r, const Radius.circular(10)),
              Paint()
                ..color = necesaria ? const Color(0xFFFFEB3B) : oscurecer(mq.color, 0.3)
                ..style = PaintingStyle.stroke
                ..strokeWidth = necesaria ? 4 : 2);
          dibujarEmoji(c, mq.emoji, r.center.translate(0, -6), 26);
          textoJuego(c, mq.nombre.split(' ').first, r.bottomCenter.translate(0, -9), tam: 8.5, fondo: const Color(0xAA000000));
        });
        // Pista
        if (m.pista) {
          pd.solucion.forEach((pos, d) {
            if (!m.cintas.containsKey(pos)) _flecha(c, ModeloFabrica.centroDe(pos.$1, pos.$2), d, 30, const Color(0x664CAF50));
          });
        }
        // Cintas
        m.cintas.forEach((pos, d) {
          final r = ModeloFabrica.celda(pos.$1, pos.$2).deflate(4);
          c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(6)), _p(const Color(0xFF455A64)));
          c.save();
          c.clipRect(r);
          final horizontal = d == 1 || d == 4;
          final signo = (d == 1 || d == 2) ? 1 : -1;
          final mov = (m.tiempo * 30 * signo) % 12;
          for (var k = -1; k < 7; k++) {
            final x = k * 12 + mov;
            if (horizontal) {
              c.drawLine(
                  Offset(r.left + x, r.top),
                  Offset(r.left + x, r.bottom),
                  Paint()
                    ..color = const Color(0xFF607D8B)
                    ..strokeWidth = 3);
            } else {
              c.drawLine(
                  Offset(r.left, r.top + x),
                  Offset(r.right, r.top + x),
                  Paint()
                    ..color = const Color(0xFF607D8B)
                    ..strokeWidth = 3);
            }
          }
          c.restore();
          _flecha(c, r.center, d, 26, const Color(0xFFFFCA28));
        });
        // Alimento en camino
        if (m.corriendo || m.pausa > 0) {
          final p = m.pausa > 0
              ? Offset(ModeloFabrica.origen.dx + ModeloFabrica.columnas * ModeloFabrica.lado + 30, ModeloFabrica.centroDe(0, pd.salida).dy)
              : m.posicionAlimento;
          c.drawCircle(p, 20, _p(Colors.white));
          dibujarEmoji(c, pd.emoji, p, 28);
          for (var k = 0; k < m.procesos.length; k++) {
            dibujarEmoji(c, maquinasFabrica[m.procesos[k]]!.emoji, p.translate(-14 + k * 16.0, -24), 13);
          }
        }
        // Herramienta elegida
        textoJuego(c, m.herramienta == 0 ? 'Herramienta: borrar' : 'Herramienta: cinta', const Offset(526, 20), tam: 10, fondo: const Color(0xAA455A64));
        if (m.herramienta != 0) _flecha(c, const Offset(592, 20), m.herramienta, 16, const Color(0xFFFFCA28));
      }),
    ];

Widget juegoFabricaConservacion(String actividad, {Color color = const Color(0xFF7CB342)}) => PantallaMiniJuego<ModeloFabrica>(
      actividad: actividad,
      titulo: 'La fábrica de conservación',
      seccion: 'Juego',
      color: color,
      crearModelo: ModeloFabrica.new,
      capas: capasFabrica,
      aprendizaje: 'Cada alimento se conserva con un método: refrigerar, congelar, deshidratar o calentar para eliminar microorganismos.',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'las casillas para poner cintas.',
      controles: (context, m) {
        if (!m.jugando) return const SizedBox();
        Widget herr(int h, String texto) =>
            ChipEle(texto: texto, activo: m.herramienta == h, color: const Color(0xFF455A64), onTap: () => m.elegirHerramienta(h));
        return Wrap(spacing: 4, runSpacing: 4, children: [
          herr(1, 'Cinta ▶'),
          herr(2, 'Cinta ▼'),
          herr(3, 'Cinta ▲'),
          herr(4, '◀ Cinta'),
          herr(0, '🧽 Borrar'),
          Parpadeo(
            activo: m.cintas.isNotEmpty && !m.corriendo,
            periodo: const Duration(milliseconds: 1300),
            child: ChipEle(texto: '⚡ Encender', activo: !m.corriendo, color: const Color(0xFF2E7D32), onTap: m.encender),
          ),
          ChipEle(texto: '💡 Pista', activo: m.pista, color: const Color(0xFFFFA000), onTap: m.verPista),
          ChipEle(texto: '🔄 Limpiar', activo: !m.corriendo, color: const Color(0xFF8D6E63), onTap: m.limpiar),
        ]);
      },
    );

// ===========================================================================
// Mini misión: sopa de letras de la descomposición
// ===========================================================================

class PalabraSopa {
  const PalabraSopa(this.palabra, this.fila, this.columna, this.vertical, this.pista);
  final String palabra, pista;
  final int fila, columna;
  final bool vertical;

  (int, int) get inicio => (fila, columna);
  (int, int) get fin => vertical ? (fila + palabra.length - 1, columna) : (fila, columna + palabra.length - 1);
  Iterable<(int, int)> get celdas sync* {
    for (var i = 0; i < palabra.length; i++) {
      yield vertical ? (fila + i, columna) : (fila, columna + i);
    }
  }
}

const palabrasSopa = [
  PalabraSopa('OXIDACION', 0, 0, false, 'El oxígeno pone café a la manzana cortada.'),
  PalabraSopa('BACTERIA', 2, 1, false, 'Ser de una sola célula que agria la leche.'),
  PalabraSopa('HUMEDAD', 4, 2, false, 'Agua en el ambiente que ayuda al moho a crecer.'),
  PalabraSopa('MOHO', 6, 2, false, 'Hongo que forma manchas verdes en el pan.'),
  PalabraSopa('ENZIMA', 1, 0, true, 'Sustancia propia del plátano que lo ablanda.'),
  PalabraSopa('LEVADURA', 0, 9, true, 'Hongo de una célula que fermenta el jugo.'),
];

class FaseSopaLetras extends StatefulWidget {
  const FaseSopaLetras({super.key, required this.onCompleto, required this.color, this.palabras = palabrasSopa, this.filas = 8, this.columnas = 10});
  final ValueChanged<int> onCompleto;
  final Color color;
  final List<PalabraSopa> palabras;
  final int filas, columnas;
  @override
  State<FaseSopaLetras> createState() => FaseSopaLetrasState();
}

class FaseSopaLetrasState extends State<FaseSopaLetras> {
  late final List<List<String>> letras = _armar();
  final encontradas = <int>{};
  (int, int)? primera;
  int errores = 0;
  String? aviso;

  bool get completa => encontradas.length == widget.palabras.length;

  List<List<String>> _armar() {
    const abc = 'ABCDEFGHIJLMNOPRSTUVZ';
    final g = List.generate(widget.filas, (f) => List.generate(widget.columnas, (c) => abc[(f * 7 + c * 11 + f * c) % abc.length]));
    for (final p in widget.palabras) {
      var i = 0;
      for (final (f, c) in p.celdas) {
        g[f][c] = p.palabra[i++];
      }
    }
    return g;
  }

  void tocar(int f, int c) {
    if (completa) return;
    HapticFeedback.selectionClick();
    final a = primera;
    if (a == null) {
      setState(() {
        primera = (f, c);
        aviso = null;
      });
      return;
    }
    if (a == (f, c)) {
      setState(() => primera = null);
      return;
    }
    for (var i = 0; i < widget.palabras.length; i++) {
      final p = widget.palabras[i];
      if (encontradas.contains(i)) continue;
      if ((p.inicio == a && p.fin == (f, c)) || (p.fin == a && p.inicio == (f, c))) {
        HapticFeedback.mediumImpact();
        setState(() {
          encontradas.add(i);
          primera = null;
          aviso = '✅ ¡${p.palabra}! ${p.pista}';
        });
        return;
      }
    }
    setState(() {
      errores++;
      primera = null;
      aviso = '🤔 Esa no es una palabra. Toca la PRIMERA y la ÚLTIMA letra de una palabra.';
    });
  }

  bool _resaltada(int f, int c) {
    for (final i in encontradas) {
      if (widget.palabras[i].celdas.contains((f, c))) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => Positioned(
        left: 244,
        top: 60,
        width: 610,
        height: 410,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.color, width: 4)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Column(children: [
              for (var f = 0; f < widget.filas; f++)
                Row(children: [
                  for (var c = 0; c < widget.columnas; c++)
                    GestureDetector(
                      onTap: () => tocar(f, c),
                      child: Container(
                        width: 36,
                        height: 36,
                        margin: const EdgeInsets.all(1.5),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: primera == (f, c) ? const Color(0xFFFFEB3B) : (_resaltada(f, c) ? aclarar(widget.color, 0.45) : const Color(0xFFF5F5F5)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(letras[f][c], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                      ),
                    ),
                ]),
            ]),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(
                    child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('Encuentra ${widget.palabras.length} palabras (${encontradas.length}/${widget.palabras.length})',
                        style: TextStyle(fontWeight: FontWeight.w900, color: oscurecer(widget.color, 0.25))),
                    const SizedBox(height: 4),
                    for (var i = 0; i < widget.palabras.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text(encontradas.contains(i) ? '✅ ${widget.palabras[i].palabra}' : '🔍 ${widget.palabras[i].pista}',
                            style: TextStyle(fontSize: 11.5, height: 1.15, fontWeight: encontradas.contains(i) ? FontWeight.w900 : FontWeight.w600)),
                      ),
                    if (aviso != null)
                      Text(aviso!,
                          style: TextStyle(
                              fontSize: 11.5, fontWeight: FontWeight.w800, color: aviso!.startsWith('✅') ? ColoresJuego.correcto : ColoresJuego.incorrecto)),
                  ]),
                )),
                if (completa)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: BotonJuego(
                        texto: 'Continuar', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: () => widget.onCompleto(errores ~/ 3)),
                  ),
              ]),
            ),
          ]),
        ),
      );
}
