import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 5 · Misiones 1 y 2: la biodiversidad, México megadiverso, el medio
/// ambiente y los servicios ambientales.

// ===========================================================================
// Simulación: ¿cuántas especies conoce la ciencia?
// ===========================================================================

/// (grupo, emoji, especies conocidas aprox., color, dato)
const gruposEspecies = [
  ('Insectos', '🐞', 1000000, Color(0xFFFFA726), '¡Casi la mitad de todas las especies conocidas son insectos!'),
  ('Plantas', '🌿', 390000, Color(0xFF43A047), 'Desde musgos pequeñitos hasta árboles enormes.'),
  ('Hongos', '🍄', 150000, Color(0xFF8D6E63), 'Champiñones, levaduras y mohos. Faltan muchísimos por descubrir.'),
  ('Arañas y alacranes', '🕷️', 110000, Color(0xFF6D4C41), 'Los arácnidos viven en casi todos los ambientes.'),
  ('Moluscos', '🐌', 85000, Color(0xFF26A69A), 'Caracoles, almejas y pulpos.'),
  ('Peces', '🐟', 36000, Color(0xFF29B6F6), 'Son los vertebrados con más especies.'),
  ('Aves, reptiles, anfibios y mamíferos', '🐦', 38000, Color(0xFFEC407A), 'Unas 11 000 aves, 12 000 reptiles, 8 700 anfibios y 6 600 mamíferos.'),
  ('Bacterias', '🦠', 15000, Color(0xFF7E57C2), 'Se conocen pocas: ¡podría haber millones sin descubrir!'),
];

String formatoMiles(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(' ');
    b.write(s[i]);
  }
  return b.toString();
}

class SimContadorEspecies extends StatefulWidget {
  const SimContadorEspecies({super.key, required this.actividad, this.color = const Color(0xFF00897B)});
  final String actividad;
  final Color color;
  @override
  State<SimContadorEspecies> createState() => SimContadorEspeciesState();
}

class SimContadorEspeciesState extends State<SimContadorEspecies> {
  final vistos = <int>{};
  int? sel;

  int get total => vistos.fold(0, (a, i) => a + gruposEspecies[i].$3);
  bool get listo => vistos.length == gruposEspecies.length;

  void ver(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      vistos.add(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final g = sel == null ? null : gruposEspecies[sel!];
    final texto = listo
        ? 'La ciencia ha identificado cerca de 2 millones de especies en el mundo… ¡y cada año descubre miles más! A toda esa variedad se le llama biodiversidad.'
        : (g == null
            ? 'Toca cada grupo de seres vivos para sumar cuántas especies conoce la ciencia.'
            : '${g.$1}: unas ${formatoMiles(g.$3)} especies. ${g.$5}');
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', '¿Cuántas especies conocemos?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 356,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(children: [
              Positioned.fill(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorEspecies(vistos, sel, t)))),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: total.toDouble()),
                    duration: const Duration(milliseconds: 700),
                    builder: (_, v, __) =>
                        Text('Especies conocidas: ${formatoMiles(v.round())}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  ),
                ),
              ),
            ]),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 356,
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < gruposEspecies.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Parpadeo(
                    activo: !vistos.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () => ver(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        decoration: BoxDecoration(
                          color: vistos.contains(i) ? aclarar(gruposEspecies[i].$4, 0.75) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: gruposEspecies[i].$4, width: 2),
                        ),
                        child: Row(children: [
                          Emoji(gruposEspecies[i].$2, tam: 22),
                          const SizedBox(width: 4),
                          Expanded(child: Text(gruposEspecies[i].$1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800))),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada grupo (${vistos.length}/8).', color: widget.color, tam: 12.5)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡Cuánta vida!',
                mensaje: 'La biodiversidad es la variedad de ecosistemas y de seres vivos. La ciencia conoce cerca de 2 millones de especies.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorEspecies extends CustomPainter {
  _PintorEspecies(this.vistos, this.sel, this.t);
  final Set<int> vistos;
  final int? sel;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE0F2F1));
    // Cada punto = 10 000 especies; se acomodan en una cuadrícula
    const tam = 9.0;
    final cols = (s.width - 20) ~/ tam;
    var k = 0;
    for (var i = 0; i < gruposEspecies.length; i++) {
      if (!vistos.contains(i)) continue;
      final n = (gruposEspecies[i].$3 / 10000).ceil();
      for (var j = 0; j < n; j++) {
        final x = 10 + (k % cols) * tam, y = 50 + (k ~/ cols) * tam;
        final brillo = sel == i ? 0.25 * math.sin(t * 6 + j) : 0.0;
        c.drawCircle(Offset(x + tam / 2, y + tam / 2), tam * (0.4 + brillo * 0.3), Paint()..color = gruposEspecies[i].$4);
        k++;
      }
    }
    textoEn(c, 'Cada puntito = 10 000 especies', Offset(s.width / 2, s.height - 14), tam: 12, color: Colors.white, fondo: const Color(0xAA004D40));
  }

  @override
  bool shouldRepaint(_PintorEspecies old) => true;
}

// ===========================================================================
// Laboratorio: ¿por qué México es megadiverso?
// ===========================================================================

/// (factor, emoji, explicación)
const factoresMegadiverso = [
  ('Ubicación', '🧭', 'México está donde se juntan las especies del norte (de clima frío) y las del sur (tropicales).'),
  ('Relieve', '⛰️', 'Montañas, valles y mesetas: a cada altura hay un clima y seres vivos distintos.'),
  ('Climas', '🌦️', 'Hay climas secos, templados, cálidos y húmedos: muchos tipos de hogar.'),
  ('Dos océanos', '🌊', 'Tiene costas en el Pacífico, el Golfo de México y el Caribe, con arrecifes y manglares.'),
  ('Islas y cuevas', '🏝️', 'Lugares aislados donde viven especies que no existen en ningún otro sitio (endémicas).'),
];

/// (ecosistema, emoji, posición en el mapa 0–1)
const ecosistemasMexico = [
  ('Desierto', '🌵', Offset(0.25, 0.25)),
  ('Bosque templado', '🌲', Offset(0.45, 0.5)),
  ('Selva', '🌴', Offset(0.82, 0.62)),
  ('Arrecife', '🪸', Offset(0.95, 0.45)),
  ('Manglar', '🌿', Offset(0.6, 0.72)),
  ('Pastizal', '🌾', Offset(0.4, 0.3)),
];

class LabMegadiverso extends StatefulWidget {
  const LabMegadiverso({super.key, required this.actividad, this.color = const Color(0xFF00897B)});
  final String actividad;
  final Color color;
  @override
  State<LabMegadiverso> createState() => LabMegadiversoState();
}

class LabMegadiversoState extends State<LabMegadiverso> {
  int? hipotesis;
  final factores = <int>{};
  int? ultimo;
  int? respuesta;

  static const _hipotesis = ['Por su tamaño', 'Por su ubicación, relieve, climas y mares', 'Por tener muchas ciudades'];

  bool get completo => factores.length == factoresMegadiverso.length;

  void activar(int i) {
    HapticFeedback.lightImpact();
    setState(() {
      factores.add(i);
      ultimo = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    final texto = hipotesis == null
        ? 'México es uno de los 17 países megadiversos, que juntos tienen casi el 70 % de las especies del planeta. Solo México tiene cerca del 10 %, y muchas son endémicas, como el ajolote. ¿Por qué crees que tiene tanta vida?'
        : (!completo
            ? (ultimo == null ? 'Activa cada factor en el mapa y observa qué ecosistemas aparecen.' : factoresMegadiverso[ultimo!].$3)
            : (respuesta == 1
                ? '¡Exacto! Su ubicación, relieve, variedad de climas y mares hacen que México tenga muchísimos ecosistemas y especies.'
                : '¿Qué factores hacen a México megadiverso? Responde abajo.'));
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', '¿Por qué México es megadiverso?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 420,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMapa(factores, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 668,
          top: 60,
          width: 186,
          height: 300,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: hipotesis == null
                ? ListView(children: [
                    const Text('Mi hipótesis:', style: TextStyle(fontWeight: FontWeight.w900)),
                    for (var k = 0; k < 3; k++)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Parpadeo(
                          periodo: const Duration(milliseconds: 1400),
                          child: OutlinedButton(onPressed: () => setState(() => hipotesis = k), child: Text(_hipotesis[k], textAlign: TextAlign.center)),
                        ),
                      ),
                  ])
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Text('Factores', style: TextStyle(fontWeight: FontWeight.w900)),
                    for (var i = 0; i < factoresMegadiverso.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Parpadeo(
                          activo: !factores.contains(i),
                          periodo: const Duration(milliseconds: 1300),
                          child: Rebote(
                            onTap: () => activar(i),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: factores.contains(i) ? aclarar(widget.color, 0.75) : const Color(0xFFE0F2F1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(children: [
                                Emoji(factoresMegadiverso[i].$2, tam: 20),
                                const SizedBox(width: 4),
                                Expanded(child: Text(factoresMegadiverso[i].$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5))),
                              ]),
                            ),
                          ),
                        ),
                      ),
                  ]),
          ),
        ),
        Positioned(
          left: 240,
          top: 366,
          width: 614,
          child: completo
              ? Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                  child: Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    const Text('Conclusión: México es megadiverso…', style: TextStyle(fontWeight: FontWeight.w900)),
                    for (var k = 0; k < 3; k++)
                      ChoiceChip(
                        label: Text(_hipotesis[k]),
                        selected: respuesta == k,
                        onSelected: respuesta == 1 ? null : (_) => setState(() => respuesta = k),
                      ),
                  ]),
                )
              : const SizedBox.shrink(),
        ),
        if (respuesta == 1)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: hipotesis == 1 ? 3 : 2,
                titulo: '¡México megadiverso!',
                mensaje: 'Su ubicación, relieve, climas, mares e islas dan muchos ecosistemas y especies, varias que solo viven aquí.',
              ),
            ),
          ),
      ],
    );
  }
}

/// Silueta muy simplificada de México (fracciones del rectángulo).
const _contornoMexico = [
  Offset(0.02, 0.05),
  Offset(0.3, 0.08),
  Offset(0.42, 0.2),
  Offset(0.55, 0.22),
  Offset(0.62, 0.35),
  Offset(0.66, 0.5),
  Offset(0.72, 0.58),
  Offset(0.85, 0.5),
  Offset(0.98, 0.42),
  Offset(0.95, 0.6),
  Offset(0.88, 0.7),
  Offset(0.78, 0.72),
  Offset(0.7, 0.9),
  Offset(0.6, 0.86),
  Offset(0.48, 0.74),
  Offset(0.36, 0.6),
  Offset(0.26, 0.42),
  Offset(0.16, 0.3),
  Offset(0.1, 0.18),
];

class _PintorMapa extends CustomPainter {
  _PintorMapa(this.factores, this.t);
  final Set<int> factores;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final mar = factores.contains(3);
    c.drawRect(Offset.zero & s, Paint()..color = mar ? const Color(0xFF4FC3F7) : const Color(0xFF90CAF9));
    Offset p(Offset f) => Offset(f.dx * s.width, f.dy * s.height);
    final mexico = Path()..moveTo(p(_contornoMexico.first).dx, p(_contornoMexico.first).dy);
    for (final f in _contornoMexico.skip(1)) {
      mexico.lineTo(p(f).dx, p(f).dy);
    }
    mexico.close();
    // Península de Baja California
    final baja = Path()
      ..moveTo(p(const Offset(0.04, 0.1)).dx, p(const Offset(0.04, 0.1)).dy)
      ..lineTo(p(const Offset(0.1, 0.12)).dx, p(const Offset(0.1, 0.12)).dy)
      ..lineTo(p(const Offset(0.2, 0.5)).dx, p(const Offset(0.2, 0.5)).dy)
      ..lineTo(p(const Offset(0.15, 0.5)).dx, p(const Offset(0.15, 0.5)).dy)
      ..close();
    final tierra = Paint()..color = factores.contains(2) ? const Color(0xFFA5D6A7) : const Color(0xFFD7CCC8);
    c.drawPath(mexico, tierra);
    c.drawPath(baja, tierra);
    c.drawPath(
        mexico,
        Paint()
          ..color = const Color(0xFF5D4037)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    if (factores.contains(0)) {
      // Flechas de especies del norte y del sur
      textoEn(c, '⬇ Especies del norte', p(const Offset(0.35, 0.04)), tam: 11, color: Colors.white, fondo: const Color(0xFF1565C0));
      textoEn(c, 'Especies del sur ⬆', p(const Offset(0.8, 0.92)), tam: 11, color: Colors.white, fondo: const Color(0xFF2E7D32));
    }
    if (factores.contains(1)) {
      for (final f in const [Offset(0.3, 0.35), Offset(0.42, 0.45), Offset(0.5, 0.62), Offset(0.62, 0.7)]) {
        final q = p(f);
        c.drawPath(
            Path()
              ..moveTo(q.dx - 14, q.dy + 8)
              ..lineTo(q.dx, q.dy - 12)
              ..lineTo(q.dx + 14, q.dy + 8)
              ..close(),
            Paint()..color = const Color(0xFF8D6E63));
      }
    }
    if (factores.contains(4)) {
      for (final f in const [Offset(0.3, 0.72), Offset(0.92, 0.3)]) {
        c.drawOval(Rect.fromCenter(center: p(f), width: 18, height: 10), Paint()..color = const Color(0xFFFFE082));
      }
    }
    final n = factores.length;
    for (var i = 0; i < ecosistemasMexico.length && i < n + 1 && n > 0; i++) {
      final e = ecosistemasMexico[i];
      dibujarEmoji(c, e.$2, p(e.$3) + Offset(0, math.sin(t * 2 + i) * 2), 26);
    }
    textoEn(c, 'Ecosistemas: ${n == 0 ? 0 : math.min(ecosistemasMexico.length, n + 1)}', p(const Offset(0.18, 0.92)),
        tam: 12, color: Colors.white, fondo: const Color(0xAA004D40));
  }

  @override
  bool shouldRepaint(_PintorMapa old) => true;
}

// ===========================================================================
// Simulación: un bosque que trabaja (servicios ambientales)
// ===========================================================================

/// (servicio, emoji, explicación, qué pasa si se tala)
const serviciosAmbientales = [
  ('Producción de oxígeno', '🫧', 'Las plantas liberan el oxígeno que respiramos.', 'Hay menos oxígeno y más dióxido de carbono.'),
  ('Regulación del clima', '🌡️', 'Los árboles dan sombra y humedad: refrescan el ambiente.', 'Hace más calor y llueve menos.'),
  ('Abastecimiento de agua', '💧', 'El bosque atrapa la lluvia y la guarda en el suelo y los ríos.', 'El agua se escurre y los pozos se secan.'),
  ('Protección ante fenómenos naturales', '🌀', 'Raíces y manglares frenan inundaciones, deslaves y huracanes.', 'Hay más inundaciones y deslaves.'),
  ('Control de plagas', '🐦', 'Aves, murciélagos y arañas se comen a los insectos que dañan cultivos.', 'Las plagas atacan los cultivos.'),
  ('Materias primas', '🪵', 'Madera, frutos, fibras y plantas medicinales.', 'Se acaban los recursos.'),
  ('Espacio vital', '🦌', 'Es el hogar de plantas y animales.', 'Los animales pierden su hogar.'),
  ('Recreación y cultura', '🚶', 'Lugares para pasear, aprender y descansar.', 'Perdemos lugares para convivir con la naturaleza.'),
];

class SimServiciosAmbientales extends StatefulWidget {
  const SimServiciosAmbientales({super.key, required this.actividad, this.color = const Color(0xFFF57C00)});
  final String actividad;
  final Color color;
  @override
  State<SimServiciosAmbientales> createState() => SimServiciosAmbientalesState();
}

class SimServiciosAmbientalesState extends State<SimServiciosAmbientales> {
  int? sel;
  final vistos = <int>{};
  bool talado = false;
  bool probaTala = false;

  bool get listo => vistos.length == serviciosAmbientales.length && probaTala;

  void ver(int i) => setState(() {
        sel = i;
        vistos.add(i);
      });

  void talar(bool v) => setState(() {
        talado = v;
        if (v) probaTala = true;
      });

  @override
  Widget build(BuildContext context) {
    final s = sel == null ? null : serviciosAmbientales[sel!];
    final texto = s == null
        ? 'La biodiversidad nos da servicios ambientales: cosas que la naturaleza hace por nosotros gratis. Toca cada servicio.'
        : '${s.$1}: ${talado ? 'sin bosque… ${s.$4}' : s.$3}';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Un bosque que trabaja', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 420,
          height: 300,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorBosqueServicios(sel, talado, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 668,
          top: 60,
          width: 186,
          height: 356,
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < serviciosAmbientales.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Parpadeo(
                    activo: !vistos.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () => ver(i),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: sel == i ? aclarar(widget.color, 0.7) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: widget.color, width: 2),
                        ),
                        child: Row(children: [
                          Emoji(serviciosAmbientales[i].$2, tam: 20),
                          const SizedBox(width: 4),
                          Expanded(child: Text(serviciosAmbientales[i].$1, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800))),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        Positioned(
          left: 240,
          top: 366,
          width: 420,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Text('🪓 ¿Y si talamos el bosque?', style: TextStyle(fontWeight: FontWeight.w900)),
              const Spacer(),
              Parpadeo(activo: !probaTala && vistos.length >= 3, child: Switch(value: talado, onChanged: talar)),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(
                  accion: AccionControl.tocar, extra: 'cada servicio (${vistos.length}/8) y prueba talar el bosque.', color: widget.color, tam: 12)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: 3,
                titulo: '¡La naturaleza trabaja para todos!',
                mensaje: 'Oxígeno, clima, agua, protección, control de plagas, materias primas, hogar y recreación: servicios ambientales de la biodiversidad.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorBosqueServicios extends CustomPainter {
  _PintorBosqueServicios(this.sel, this.talado, this.t);
  final int? sel;
  final bool talado;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Offset.zero & s, Paint()..color = talado ? const Color(0xFFFFCC80) : const Color(0xFFB3E5FC));
    c.drawCircle(Offset(w * 0.9, h * 0.12), 22, Paint()..color = const Color(0xFFFFD54F));
    c.drawRect(Rect.fromLTWH(0, h * 0.7, w, h * 0.3), Paint()..color = talado ? const Color(0xFFBCAAA4) : const Color(0xFF7CB342));
    // Río
    c.drawPath(
        Path()
          ..moveTo(w * 0.55, h * 0.7)
          ..quadraticBezierTo(w * 0.7, h * 0.85, w * 0.6, h),
        Paint()
          ..color = talado ? const Color(0xFF8D6E63) : const Color(0xFF29B6F6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = talado ? 6 : 16);
    for (var i = 0; i < 7; i++) {
      final p = Offset(w * (0.06 + i * 0.075), h * (0.58 + (i % 2) * 0.06));
      dibujarEmoji(c, talado ? '🪵' : '🌳', p, talado ? 26 : 54);
    }
    // Pueblo
    dibujarEmoji(c, '🏘️', Offset(w * 0.85, h * 0.66), 50);
    final i = sel;
    if (i == null) return;
    final k = (t * 0.5) % 1;
    switch (i) {
      case 0:
        for (var j = 0; j < 6; j++) {
          final kk = (k + j / 6) % 1;
          if (!talado) textoEn(c, 'O₂', Offset(w * (0.1 + j * 0.08) + kk * w * 0.4, h * (0.5 - kk * 0.3)), tam: 11, color: const Color(0xFF0277BD));
        }
      case 1:
        textoEn(c, talado ? '🌡️ 38 °C' : '🌡️ 24 °C', Offset(w * 0.85, h * 0.4),
            tam: 16, color: Colors.white, fondo: talado ? const Color(0xFFE53935) : const Color(0xFF43A047));
      case 2:
        for (var j = 0; j < 12; j++) {
          final kk = (k + j / 12) % 1;
          c.drawLine(
              Offset(w * (0.05 + j * 0.04), h * kk * 0.6),
              Offset(w * (0.05 + j * 0.04) - 3, h * kk * 0.6 + 8),
              Paint()
                ..color = const Color(0xFF1E88E5)
                ..strokeWidth = 2);
        }
      case 3:
        dibujarEmoji(c, talado ? '🌊' : '🛡️', Offset(w * 0.75, h * 0.5), 46);
      case 4:
        dibujarEmoji(c, talado ? '🐛' : '🐦', Offset(w * (0.2 + k * 0.5), h * 0.3), 30);
      case 5:
        dibujarEmoji(c, talado ? '❌' : '🍊', Offset(w * 0.4, h * 0.4), 36);
      case 6:
        if (!talado) dibujarEmoji(c, '🦌', Offset(w * 0.45, h * 0.78), 36);
        if (!talado) dibujarEmoji(c, '🦉', Offset(w * 0.2, h * 0.42), 26);
      default:
        dibujarEmoji(c, talado ? '😞' : '🚶', Offset(w * 0.3 + k * 60, h * 0.82), 32);
    }
  }

  @override
  bool shouldRepaint(_PintorBosqueServicios old) => true;
}

// ===========================================================================
// Laboratorio: lluvia sobre suelo con plantas y sin plantas
// ===========================================================================

class LabLluviaSuelo extends StatefulWidget {
  const LabLluviaSuelo({super.key, required this.actividad, this.color = const Color(0xFFF57C00)});
  final String actividad;
  final Color color;
  @override
  State<LabLluviaSuelo> createState() => LabLluviaSueloState();
}

class LabLluviaSueloState extends State<LabLluviaSuelo> {
  int? hipotesis;
  double lluvia = 0;
  int? respuesta;

  static const _opciones = ['En el suelo con plantas', 'En el suelo sin plantas', 'Igual en los dos'];

  @override
  Widget build(BuildContext context) {
    final llovio = lluvia >= 1;
    final texto = hipotesis == null
        ? 'Tenemos dos cajas con tierra en pendiente: una con plantas y otra sin plantas. Si llueve, ¿en cuál escurrirá más agua lodosa?'
        : (!llovio
            ? 'Haz que llueva y observa los vasos de abajo: ahí cae el agua que escurre.'
            : (respuesta == 1
                ? '¡Correcto! Sin plantas, el agua se lleva el suelo (erosión) y no se queda en la tierra. Las raíces guardan agua y protegen el suelo.'
                : 'Compara los dos vasos: ¿dónde salió más agua con lodo?'));
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', '¿Qué hace la vegetación con la lluvia?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 280,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorLluvia(lluvia, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 346,
          width: 614,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: widget.color, width: 3)),
            child: hipotesis == null
                ? Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    const Text('Mi hipótesis:', style: TextStyle(fontWeight: FontWeight.w900)),
                    for (var k = 0; k < 3; k++) ActionChip(label: Text(_opciones[k]), onPressed: () => setState(() => hipotesis = k)),
                  ])
                : !llovio
                    ? Row(children: [
                        const Text('🌧️ Lluvia', style: TextStyle(fontWeight: FontWeight.w900)),
                        Expanded(
                            child: Parpadeo(child: Slider(value: lluvia, onChanged: (v) => setState(() => lluvia = v), activeColor: const Color(0xFF1E88E5)))),
                      ])
                    : Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                        const Text('¿Dónde escurrió más agua lodosa?', style: TextStyle(fontWeight: FontWeight.w900)),
                        for (var k = 0; k < 3; k++)
                          ChoiceChip(
                              label: Text(_opciones[k]), selected: respuesta == k, onSelected: respuesta == 1 ? null : (_) => setState(() => respuesta = k)),
                      ]),
          ),
        ),
        if (respuesta == 1)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: hipotesis == 1 ? 3 : 2,
                titulo: '¡Experimento completado!',
                mensaje: 'La vegetación guarda el agua de lluvia y protege el suelo: es un servicio ambiental de la biodiversidad.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorLluvia extends CustomPainter {
  _PintorLluvia(this.lluvia, this.t);
  final double lluvia, t;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFECEFF1));
    for (var lado = 0; lado < 2; lado++) {
      final x0 = s.width * (0.05 + lado * 0.5);
      final caja = Path()
        ..moveTo(x0, s.height * 0.35)
        ..lineTo(x0 + s.width * 0.38, s.height * 0.55)
        ..lineTo(x0 + s.width * 0.38, s.height * 0.65)
        ..lineTo(x0, s.height * 0.65)
        ..close();
      c.drawPath(caja, Paint()..color = const Color(0xFF8D6E63));
      if (lado == 0) {
        for (var i = 0; i < 6; i++) {
          final x = x0 + 15 + i * s.width * 0.06;
          final y = s.height * (0.36 + i * 0.03);
          dibujarEmoji(c, '🌱', Offset(x, y - 8), 24);
        }
      }
      textoEn(c, lado == 0 ? 'Con plantas' : 'Sin plantas', Offset(x0 + s.width * 0.19, s.height * 0.08),
          tam: 13, color: Colors.white, fondo: lado == 0 ? const Color(0xFF43A047) : const Color(0xFF8D6E63));
      // Lluvia
      if (lluvia > 0 && lluvia < 1) {
        for (var i = 0; i < 10; i++) {
          final k = (t * 1.5 + i / 10) % 1;
          c.drawLine(
              Offset(x0 + i * s.width * 0.035, s.height * (0.15 + k * 0.2)),
              Offset(x0 + i * s.width * 0.035 - 2, s.height * (0.15 + k * 0.2) + 8),
              Paint()
                ..color = const Color(0xFF1E88E5)
                ..strokeWidth = 2);
        }
      }
      // Vaso recolector
      final vaso = Rect.fromLTWH(x0 + s.width * 0.3, s.height * 0.7, s.width * 0.1, s.height * 0.26);
      final nivel = lluvia * (lado == 0 ? 0.25 : 0.85);
      c.drawRect(Rect.fromLTWH(vaso.left, vaso.bottom - vaso.height * nivel, vaso.width, vaso.height * nivel),
          Paint()..color = lado == 0 ? const Color(0xFF81D4FA) : const Color(0xFF8D6E63));
      c.drawRect(
          vaso,
          Paint()
            ..color = const Color(0xFF607D8B)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
    }
  }

  @override
  bool shouldRepaint(_PintorLluvia old) => true;
}
