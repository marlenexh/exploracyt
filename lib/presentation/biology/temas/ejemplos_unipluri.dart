import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'paneles_unipluri.dart' show dibujarAmeba, dibujarBacteriaSimple;

/// Ejemplo animado de ser unicelular o pluricelular.
class EjemploSer {
  const EjemploSer(this.nombre, this.unicelular, this.texto, {this.dibujo, this.icono, this.color = const Color(0xFF43A047)});
  final String nombre, texto;
  final bool unicelular;

  /// Para los unicelulares: 0 ameba · 1 paramecio · 2 bacteria · 3 levadura.
  final int? dibujo;
  final IconData? icono;
  final Color color;
}

const ejemplosUniPluri = [
  EjemploSer('Ameba', true, 'Vive en el agua. Cambia de forma para moverse y atrapar su comida.', dibujo: 0),
  EjemploSer('Paramecio', true, 'Nada moviendo miles de pelitos llamados cilios.', dibujo: 1),
  EjemploSer('Bacteria', true, 'Es diminuta. Unas son útiles (yogur) y otras causan enfermedades.', dibujo: 2),
  EjemploSer('Levadura', true, 'Un hongo de una sola célula que hace que el pan se esponje.', dibujo: 3),
  EjemploSer('Árbol', false, 'Tiene billones de células: en la raíz, el tronco y las hojas.', icono: Icons.park_rounded, color: Color(0xFF2E7D32)),
  EjemploSer('Perro', false, 'Sus células forman músculos, huesos, piel y órganos.', icono: Icons.pets_rounded, color: Color(0xFF8D6E63)),
  EjemploSer('Hongo de sombrero', false, 'Sus muchas células forman el sombrero, el pie y sus hilos.', icono: Icons.umbrella_rounded, color: Color(0xFFD84315)),
  EjemploSer('Persona', false, 'Tú tienes unos 30 billones de células trabajando en equipo.', icono: Icons.accessibility_new_rounded, color: Color(0xFF1E88E5)),
];

class _PintorEjemplo extends CustomPainter {
  _PintorEjemplo(this.dibujo, this.t);
  final int dibujo;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final centro = s.center(Offset.zero);
    final r = s.shortestSide * 0.3;
    switch (dibujo) {
      case 0:
        dibujarAmeba(c, centro, r, t, estirar: 0.4 + 0.4 * math.sin(t * 2));
      case 1:
        c.save();
        c.translate(centro.dx + math.sin(t) * 4, centro.dy);
        c.rotate(0.3);
        c.drawOval(Rect.fromCenter(center: Offset.zero, width: r * 2.4, height: r), Paint()..color = const Color(0xFFA5D6A7));
        for (var k = 0; k < 18; k++) {
          final a = k / 18 * 2 * math.pi;
          final p = Offset(math.cos(a) * r * 1.2, math.sin(a) * r * 0.5);
          c.drawLine(
              p,
              p * (1.18 + 0.06 * math.sin(t * 12 + k)),
              Paint()
                ..color = const Color(0xFF43A047)
                ..strokeWidth = 1.2);
        }
        c.drawCircle(Offset(r * 0.2, 0), r * 0.22, Paint()..color = const Color(0xFF2E7D32));
        c.restore();
      case 2:
        dibujarBacteriaSimple(c, centro, r * 0.55, t);
      default:
        for (var i = 0; i < 3; i++) {
          final p = centro + Offset((i - 1) * r * 0.7, (i == 1 ? -1 : 1) * r * 0.25);
          c.drawOval(Rect.fromCenter(center: p, width: r * 0.8, height: r * 0.65), Paint()..color = const Color(0xFFFFE082));
          c.drawOval(
              Rect.fromCenter(center: p, width: r * 0.8, height: r * 0.65),
              Paint()
                ..color = const Color(0xFFFFA000)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 1.5);
        }
        // Una yema que brota
        final brote = 0.5 + 0.5 * math.sin(t);
        c.drawCircle(centro + Offset(r * 0.7, -r * 0.55), r * 0.18 * brote, Paint()..color = const Color(0xFFFFE082));
    }
  }

  @override
  bool shouldRepaint(_PintorEjemplo old) => true;
}

/// Dibujo animado de un ejemplo (para tarjetas).
class DibujoEjemploSer extends StatelessWidget {
  const DibujoEjemploSer(this.e, {super.key, this.tam = 60});
  final EjemploSer e;
  final double tam;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: tam,
        height: tam,
        child: e.dibujo != null
            ? Reloj(builder: (_, t) => CustomPaint(painter: _PintorEjemplo(e.dibujo!, t)))
            : Movimiento(tipo: TipoMovimiento.flotar, child: Icon(e.icono, size: tam * 0.8, color: e.color)),
      );
}

/// Paso 2 de la Misión 3: primero los ejemplos (se tocan uno por uno) y
/// después el juego de clasificación con otros ejemplos.
class EjemplosUniPluri extends StatefulWidget {
  const EjemplosUniPluri({super.key, required this.color, required this.juego});
  final Color color;

  /// Pantalla del juego de clasificación que sigue a los ejemplos.
  final Widget juego;
  @override
  State<EjemplosUniPluri> createState() => _EjemplosUniPluriState();
}

class _EjemplosUniPluriState extends State<EjemplosUniPluri> {
  final _vistos = <int>{};
  int? _abierto;
  bool _jugar = false;

  @override
  Widget build(BuildContext context) {
    if (_jugar) return widget.juego;
    final e = _abierto == null ? null : ejemplosUniPluri[_abierto!];
    Widget columna(bool uni) => Expanded(
          child: Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: uni ? const Color(0xFF8E24AA) : const Color(0xFF43A047), width: 3),
            ),
            child: Column(children: [
              Text(uni ? 'Unicelulares (1 célula)' : 'Pluricelulares (muchas células)',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14.5, color: uni ? const Color(0xFF6A1B9A) : const Color(0xFF2E7D32))),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, alignment: WrapAlignment.center, children: [
                for (var i = 0; i < ejemplosUniPluri.length; i++)
                  if (ejemplosUniPluri[i].unicelular == uni)
                    Parpadeo(
                      activo: !_vistos.contains(i),
                      periodo: const Duration(milliseconds: 1300),
                      child: Rebote(
                        onTap: () => setState(() {
                          _abierto = i;
                          _vistos.add(i);
                        }),
                        child: Container(
                          width: 128,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: _abierto == i ? aclarar(widget.color, 0.8) : const Color(0xFFF8F5FF),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: _vistos.contains(i) ? widget.color : Colors.black12, width: 2),
                          ),
                          child: Column(children: [
                            DibujoEjemploSer(ejemplosUniPluri[i], tam: 52),
                            Text(ejemplosUniPluri[i].nombre, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                          ]),
                        ),
                      ),
                    ),
              ]),
            ]),
          ),
        );
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        Positioned(
          left: 64,
          top: 10,
          right: 8,
          child: Row(children: [
            const EtiquetaSeccion('2. Ejemplos'),
            const SizedBox(width: 10),
            Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo('¿Una o muchas células?', tam: 22, color: oscurecer(widget.color, 0.05)))),
          ]),
        ),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: e == null
                ? 'Mira estos ejemplos de seres vivos. Toca cada uno para saber cuántas células tiene y qué hace.'
                : '${e.nombre}: ${e.unicelular ? 'es unicelular' : 'es pluricelular'}. ${e.texto}',
            tamZati: 150,
            anchoGlobo: 228,
            altoGlobo: 170,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 356,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [columna(true), columna(false)]),
        ),
        if (_vistos.length < ejemplosUniPluri.length)
          Positioned(
            left: 250,
            top: 426,
            child: IndicacionControl(
                accion: AccionControl.tocar, extra: 'cada ejemplo (${_vistos.length}/${ejemplosUniPluri.length}).', color: widget.color, tam: 13),
          )
        else
          Positioned(left: 640, top: 424, child: BotonSiguiente(texto: '¡A clasificar!', onTap: () => setState(() => _jugar = true))),
      ],
    );
  }
}
