import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../biology/tema1/ui_divertida.dart' show Reloj;

/// Ilustraciones del taller de profesiones (herramientas, lugares y cuartos).
const _carpeta = 'assets/images/taller';

const _herramientasDibujadas = {
  'Balanza': 'balanza',
  'Binoculares': 'binoculares',
  'Brújula': 'brujula',
  'Computadora': 'computadora',
  'Estetoscopio': 'estetoscopio',
  'Gráficas': 'graficas',
  'Guantes': 'guantes',
  'Láser': 'laser',
  'Martillo': 'martillo',
  'Matemáticas': 'matematicas',
  'Microscopio': 'microscopio',
  'Motores': 'motores',
  'Multímetro': 'multimetro',
  'Paneles solares': 'paneles_solares',
  'Placa de Petri': 'placa_de_petri',
  'Satélites': 'satelites',
  'Sensores': 'sensores',
  'Telescopio': 'telescopio',
  'Termómetro': 'termometro',
  'Tubos de ensayo': 'tubos_de_ensayo',
};

/// Imagen dibujada de una herramienta, o null si todavía no tiene dibujo.
String? imagenHerramienta(String nombre) {
  final k = _herramientasDibujadas[nombre];
  return k == null ? null : '$_carpeta/herr_$k.webp';
}

/// Imagen del lugar de trabajo, según su nombre o su emoji.
String? imagenLugar(String emoji, String nombre) {
  final n = nombre.toLowerCase();
  String? t;
  if (n.contains('universidad')) {
    t = 'universidad';
  } else if (n.contains('escuela')) {
    t = 'escuela';
  } else if (n.contains('farmac') && !n.contains('laborator')) {
    t = 'hosp';
  } else if (n.contains('laborator') || n.contains('investigación')) {
    t = 'lab';
  } else if (n.contains('hospital') || n.contains('médica')) {
    t = 'hosp';
  } else if (n.contains('fábrica') || n.contains('industri') || n.contains('reciclaje')) {
    t = 'fab';
  } else if (n.contains('energía') || n.contains('eléctrica')) {
    t = 'electrica';
  } else if (n.contains('bosque') || n.contains('selva')) {
    t = 'bosque';
  } else if (n.contains('campo') || n.contains('vivero')) {
    t = 'campo';
  } else if (n.contains('río') || n.contains('lago')) {
    t = 'rio';
  } else if (n.contains('observatorio')) {
    t = 'observatorio';
  } else if (n.contains('espacia') || n.contains('satelit') || n.contains('aeronáut')) {
    t = 'espacio';
  } else if (n.contains('restaurante')) {
    t = 'restaurante';
  } else if (n.contains('casa') || n.contains('comunidad')) {
    t = 'casa';
  } else if (n.contains('empresa') ||
      n.contains('oficina') ||
      n.contains('banco') ||
      n.contains('gobierno') ||
      n.contains('museo') ||
      n.contains('compañías') ||
      n.contains('radio') ||
      n.contains('estudios')) {
    t = 'oficina';
  }
  return t == null ? null : '$_carpeta/lugar_$t.webp';
}

/// Herramienta dibujada (o su emoji con sombra si no tiene dibujo).
class ArteHerramienta extends StatelessWidget {
  const ArteHerramienta({super.key, required this.emoji, required this.nombre, this.tamano = 64, this.apagada = false});
  final String emoji, nombre;
  final double tamano;
  final bool apagada;

  @override
  Widget build(BuildContext context) {
    final img = imagenHerramienta(nombre);
    final Widget w = img != null
        ? Image.asset(img, width: tamano, height: tamano, fit: BoxFit.contain, filterQuality: FilterQuality.medium)
        : SizedBox(
            width: tamano,
            height: tamano,
            child: FittedBox(
              child: Text(emoji, style: const TextStyle(fontSize: 60, shadows: [Shadow(color: Colors.black45, offset: Offset(0, 4), blurRadius: 6)])),
            ),
          );
    return Opacity(opacity: apagada ? 0.28 : 1, child: w);
  }
}

// ------------------------------------------------------------------ la casa

enum EstadoCuarto { hecho, ahora, cerrado, adorno }

class CuartoCasa {
  const CuartoCasa({required this.imagen, required this.etiqueta, required this.titulo, required this.estado, required this.tooltip, this.onTap});
  final String imagen, etiqueta, titulo, tooltip;
  final EstadoCuarto estado;
  final VoidCallback? onTap;
}

const _madera1 = Color(0xFF8D5A2B), _madera2 = Color(0xFF5D3A1C);

/// Casa del taller vista por dentro: cada cuarto es una estación.
/// [filas] se dibujan de arriba abajo; [zatiEn] es (fila, columna) del cuarto donde está Zati.
class CasaTaller extends StatelessWidget {
  const CasaTaller({super.key, required this.filas, required this.zati, required this.zatiEn, this.escaleras = const []});
  final List<List<CuartoCasa>> filas;
  final Widget zati;
  final (int, int) zatiEn;

  /// Cuartos con escalera: (fila, columna, lado derecho).
  final List<(int, int, bool)> escaleras;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth, h = c.maxHeight;
      final techo = math.min(90.0, h * 0.16);
      const margen = 16.0, muro = 12.0, pasto = 18.0;
      final altoPisos = h - techo - pasto;
      final nf = filas.length;
      final fh = (altoPisos - muro * (nf + 1)) / nf;
      final angosto = w < 560;
      return Stack(clipBehavior: Clip.none, children: [
        Positioned.fill(child: CustomPaint(painter: _FachadaPainter(techo: techo, pasto: pasto, margen: margen, angosto: angosto))),
        Positioned(
          left: 0,
          right: 0,
          top: techo * 0.22,
          child: Center(
            child: Text('TALLER DE PROFESIONES',
                style: TextStyle(
                  fontFamily: 'LilitaOne',
                  fontSize: angosto ? 17 : 24,
                  color: Colors.white,
                  shadows: const [Shadow(color: Color(0xFF5E150E), offset: Offset(0, 2), blurRadius: 3)],
                )),
          ),
        ),
        for (var r = 0; r < nf; r++)
          for (var k = 0; k < filas[r].length; k++)
            () {
              final nc = filas[r].length;
              final cw = (w - 2 * margen - muro * (nc + 1)) / nc;
              final x = margen + muro + k * (cw + muro), y = techo + muro + r * (fh + muro);
              final escalera = escaleras.where((e) => e.$1 == r && e.$2 == k).firstOrNull;
              return Positioned(
                left: x,
                top: y,
                width: cw,
                height: fh,
                child: _Cuarto(
                  cuarto: filas[r][k],
                  escalera: escalera == null ? null : escalera.$3,
                  zati: zatiEn == (r, k) ? zati : null,
                  puertaIzq: k > 0,
                  puertaDer: k < nc - 1,
                  angosto: angosto,
                ),
              );
            }(),
      ]);
    });
  }
}

class _Cuarto extends StatelessWidget {
  const _Cuarto({required this.cuarto, required this.escalera, required this.zati, required this.puertaIzq, required this.puertaDer, required this.angosto});
  final CuartoCasa cuarto;
  final bool? escalera;
  final Widget? zati;
  final bool puertaIzq, puertaDer, angosto;

  @override
  Widget build(BuildContext context) {
    final e = cuarto.estado;
    final encendido = e != EstadoCuarto.cerrado;
    return Tooltip(
      message: cuarto.tooltip,
      child: GestureDetector(
        onTap: cuarto.onTap,
        child: LayoutBuilder(builder: (context, c) {
          final h = c.maxHeight;
          return Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
            Image.asset(cuarto.imagen, fit: BoxFit.cover, alignment: Alignment.bottomCenter),
            if (escalera != null) CustomPaint(painter: _EscaleraPainter(derecha: escalera!)),
            CustomPaint(painter: _LuzPainter(encendido: encendido, puertaIzq: puertaIzq, puertaDer: puertaDer)),
            if (!encendido) Container(color: const Color(0xFF0B1030).withValues(alpha: 0.55)),
            if (e == EstadoCuarto.ahora)
              Reloj(
                builder: (_, t) => Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFFFD54F), width: 5),
                    boxShadow: [BoxShadow(color: const Color(0xFFFFD54F).withValues(alpha: 0.35 + 0.25 * math.sin(t * 3)), blurRadius: 16, spreadRadius: 2)],
                  ),
                ),
              ),
            if (zati != null)
              Positioned(
                right: angosto ? 10 : null,
                left: angosto ? null : c.maxWidth * 0.06,
                bottom: 4,
                height: h * (angosto ? 0.78 : 0.72),
                child: zati!,
              ),
            Positioned(top: angosto ? 6 : 10, left: 0, right: 0, child: Center(child: _Letrero(cuarto: cuarto, chico: angosto || h < 150))),
          ]);
        }),
      ),
    );
  }
}

class _Letrero extends StatelessWidget {
  const _Letrero({required this.cuarto, required this.chico});
  final CuartoCasa cuarto;
  final bool chico;

  @override
  Widget build(BuildContext context) {
    final sello = switch (cuarto.estado) {
      EstadoCuarto.hecho => (const Color(0xFF43A047), Icons.check_rounded),
      EstadoCuarto.ahora => (const Color(0xFFFFB300), Icons.play_arrow_rounded),
      EstadoCuarto.cerrado => (const Color(0xFF78909C), Icons.lock_rounded),
      EstadoCuarto.adorno => null,
    };
    return Stack(clipBehavior: Clip.none, children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: chico ? 10 : 14, vertical: chico ? 3 : 5),
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [_madera1, _madera2]),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF3E2410), width: 2.5),
          boxShadow: const [BoxShadow(color: Colors.black45, offset: Offset(0, 4), blurRadius: 6)],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(cuarto.etiqueta, style: TextStyle(fontFamily: 'LilitaOne', color: const Color(0xFFFFE0B2), fontSize: chico ? 11 : 13)),
          Text(cuarto.titulo, style: TextStyle(fontFamily: 'LilitaOne', color: Colors.white, fontSize: chico ? 14 : 17, height: 1.05)),
        ]),
      ),
      if (sello != null)
        Positioned(
          right: -14,
          top: -12,
          child: Container(
            width: chico ? 28 : 34,
            height: chico ? 28 : 34,
            decoration: BoxDecoration(color: sello.$1, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
            child: Icon(sello.$2, color: Colors.white, size: chico ? 16 : 20),
          ),
        ),
    ]);
  }
}

class _FachadaPainter extends CustomPainter {
  _FachadaPainter({required this.techo, required this.pasto, required this.margen, required this.angosto});
  final double techo, pasto, margen;
  final bool angosto;

  @override
  void paint(Canvas canvas, Size s) {
    final cielo = Rect.fromLTWH(0, 0, s.width, s.height);
    canvas.drawRect(
        cielo,
        Paint()
          ..shader = const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF6FB7E8), Color(0xFFCFE9F7)])
              .createShader(cielo));
    final nube = Paint()..color = Colors.white.withValues(alpha: 0.8);
    canvas.drawOval(Rect.fromCenter(center: Offset(s.width * .12, techo * .35), width: 120, height: 30), nube);
    canvas.drawOval(Rect.fromCenter(center: Offset(s.width * .88, techo * .25), width: 100, height: 24), nube);
    canvas.drawRect(Rect.fromLTWH(0, s.height - pasto, s.width, pasto), Paint()..color = const Color(0xFF7CB342));
    // chimenea
    final chim = Rect.fromLTWH(s.width * .74, techo * .05, angosto ? 24 : 34, techo * .8);
    canvas.drawRect(chim, Paint()..color = const Color(0xFFB07A58));
    // techo de tejas
    final techoPath = Path()
      ..moveTo(margen - 22, techo + 4)
      ..lineTo(s.width / 2, angosto ? techo * .12 : techo * .02)
      ..lineTo(s.width - margen + 22, techo + 4)
      ..close();
    canvas.drawShadow(techoPath, Colors.black, 6, false);
    final tr = techoPath.getBounds();
    canvas.drawPath(
        techoPath,
        Paint()
          ..shader =
              const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFC0392B), Color(0xFF7B1F16)]).createShader(tr));
    canvas.save();
    canvas.clipPath(techoPath);
    final teja = Paint()
      ..color = const Color(0xFF5E150E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    for (var y = tr.top + 14.0; y < tr.bottom; y += 14) {
      for (var x = tr.left - ((y ~/ 14).isOdd ? 14 : 0); x < tr.right; x += 28) {
        canvas.drawArc(Rect.fromLTWH(x, y - 10, 28, 20), 0.2, math.pi - 0.4, false, teja);
      }
    }
    canvas.restore();
    // muro de ladrillo
    final muro = Rect.fromLTWH(margen, techo, s.width - 2 * margen, s.height - techo - pasto);
    canvas.drawRect(muro.shift(const Offset(0, 5)), Paint()..color = Colors.black26);
    canvas.drawRect(muro, Paint()..color = const Color(0xFFD8A47F));
    final junta = Paint()
      ..color = const Color(0xFFB07A58)
      ..strokeWidth = 1.5;
    var fila = 0;
    for (var y = muro.top; y < muro.bottom; y += 11, fila++) {
      canvas.drawLine(Offset(muro.left, y), Offset(muro.right, y), junta);
      for (var x = muro.left + (fila.isOdd ? 12 : 0); x < muro.right; x += 24) {
        canvas.drawLine(Offset(x, y), Offset(x, math.min(y + 11, muro.bottom)), junta);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FachadaPainter old) => old.techo != techo || old.angosto != angosto;
}

class _LuzPainter extends CustomPainter {
  _LuzPainter({required this.encendido, required this.puertaIzq, required this.puertaDer});
  final bool encendido, puertaIzq, puertaDer;

  @override
  void paint(Canvas canvas, Size s) {
    final cx = s.width / 2;
    // puertas hacia los cuartos vecinos
    final marco = Paint()
      ..color = const Color(0xFFF5F0E6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    final altoP = math.min(s.height * .62, 110.0);
    for (final (hay, x) in [(puertaIzq, 0.0), (puertaDer, s.width - 22)]) {
      if (!hay) continue;
      final r = Rect.fromLTWH(x, s.height - altoP, 22, altoP);
      canvas.drawRect(r, Paint()..color = Colors.black26);
      canvas.drawPath(
          Path()
            ..moveTo(x == 0 ? r.right : r.left, r.bottom)
            ..lineTo(x == 0 ? r.right : r.left, r.top)
            ..lineTo(x == 0 ? r.left : r.right, r.top),
          marco);
    }
    // lámpara
    canvas.drawLine(
        Offset(cx, 0),
        Offset(cx, 18),
        Paint()
          ..color = const Color(0xFF333333)
          ..strokeWidth = 2.5);
    final pantalla = Path()
      ..moveTo(cx - 18, 34)
      ..quadraticBezierTo(cx, 6, cx + 18, 34)
      ..close();
    canvas.drawPath(pantalla, Paint()..color = const Color(0xFF37474F));
    canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, 35), width: 16, height: 8), Paint()..color = encendido ? const Color(0xFFFFF59D) : const Color(0xFF78909C));
    if (encendido) {
      final cono = Path()
        ..moveTo(cx - 8, 36)
        ..lineTo(cx - s.width * .42, s.height)
        ..lineTo(cx + s.width * .42, s.height)
        ..lineTo(cx + 8, 36)
        ..close();
      canvas.drawPath(
          cono,
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [const Color(0xFFFFF6C8).withValues(alpha: 0.55), const Color(0xFFFFF6C8).withValues(alpha: 0.0)],
            ).createShader(cono.getBounds()));
    }
  }

  @override
  bool shouldRepaint(covariant _LuzPainter old) => old.encendido != encendido;
}

class _EscaleraPainter extends CustomPainter {
  _EscaleraPainter({required this.derecha});
  final bool derecha;

  @override
  void paint(Canvas canvas, Size s) {
    const n = 7;
    final alto = s.height * .9, paso = alto / n, ancho = math.min(s.width * .28, 110.0);
    final mad = Paint()..color = const Color(0xFFA06A3A);
    final borde = Paint()
      ..color = const Color(0xFF5D3A1C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (var i = 0; i < n; i++) {
      final w = ancho * (1 - i / n);
      final x = derecha ? s.width - w : 0.0;
      final r = Rect.fromLTWH(x, s.height - paso * (i + 1), w, paso);
      canvas.drawRect(r, mad);
      canvas.drawRect(r, borde);
    }
  }

  @override
  bool shouldRepaint(covariant _EscaleraPainter old) => old.derecha != derecha;
}

// ------------------------------------------------------------ microscopio

/// Glóbulo rojo visto al microscopio (disco con el centro hundido).
class GloboRojoMicro extends StatelessWidget {
  const GloboRojoMicro({super.key});
  @override
  Widget build(BuildContext context) => Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [Color(0xFFF7B4AE), Color(0xFFE5635D), Color(0xFFC93A35), Color(0xFF9E2420)], stops: [0.0, 0.5, 0.82, 1.0]),
          boxShadow: [BoxShadow(color: Color(0x55000000), offset: Offset(0, 2), blurRadius: 3)],
        ),
      );
}

/// Bacteria en forma de bastoncito con su flagelo.
class BacteriaMicro extends StatelessWidget {
  const BacteriaMicro({super.key});
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _BacteriaPainter());
}

class _BacteriaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width * .72, h = s.height * .3;
    final r = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(s.width * .42, s.height / 2), width: w, height: h), Radius.circular(h / 2));
    canvas.drawRRect(r.shift(const Offset(0, 2)), Paint()..color = Colors.black26);
    canvas.drawRRect(
        r,
        Paint()
          ..shader =
              const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFB9E07A), Color(0xFF6FAE2E), Color(0xFF3F7418)])
                  .createShader(r.outerRect));
    canvas.drawRRect(
        r,
        Paint()
          ..color = const Color(0xFF2F5A10)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2);
    final punto = Paint()..color = const Color(0xFF2F5A10).withValues(alpha: 0.6);
    for (var i = 0; i < 4; i++) {
      canvas.drawCircle(Offset(r.left + w * (0.22 + i * 0.18), s.height / 2 + (i.isOdd ? 2 : -2)), 1.6, punto);
    }
    final flagelo = Path()..moveTo(r.right, s.height / 2);
    var x = r.right;
    for (var i = 0; i < 3; i++) {
      flagelo.quadraticBezierTo(x + s.width * .04, s.height / 2 + (i.isEven ? -6 : 6), x + s.width * .08, s.height / 2);
      x += s.width * .08;
    }
    canvas.drawPath(
        flagelo,
        Paint()
          ..color = const Color(0xFF4D7A22)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
