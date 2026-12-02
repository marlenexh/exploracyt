import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/temas/motor.dart' show Emoji, dibujarEmoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../ciencia/control_dispositivo.dart';

/// Química · Tema 1: pantallas de las misiones sobre los materiales
/// (origen, dureza, flexibilidad, permeabilidad y relevancia).

// ===========================================================================
// Materiales naturales y artificiales (por partes, con animación de origen)
// ===========================================================================

class OrigenMaterial {
  const OrigenMaterial(this.nombre, this.emoji, this.fuente, this.fuenteEmoji, this.proceso, this.usos);
  final String nombre, emoji, fuente, fuenteEmoji, proceso, usos;
}

const materialesNaturales = [
  OrigenMaterial('Madera', '🪵', 'Árbol', '🌳', 'Se corta el tronco y se seca.', 'Muebles, lápices, casas y juguetes.'),
  OrigenMaterial('Algodón', '☁️', 'Planta de algodón', '🌿', 'Se recogen las motas de su fruto y se hilan.', 'Playeras, toallas y sábanas.'),
  OrigenMaterial('Lana', '🧶', 'Oveja', '🐑', 'Se trasquila el pelo de la oveja y se hila.', 'Suéteres, cobijas y sarapes.'),
  OrigenMaterial('Piedra', '🪨', 'Montaña', '⛰️', 'Se extrae de las rocas y se corta.', 'Muros, pisos y molcajetes.'),
  OrigenMaterial('Barro', '🏺', 'Suelo', '🟫', 'La tierra arcillosa se mezcla con agua y se moldea.', 'Ollas, cántaros y tejas.'),
  OrigenMaterial('Henequén', '🌵', 'Planta de henequén', '🌱', 'Se sacan las fibras de sus hojas.', 'Cuerdas, costales y sombreros.'),
];

const materialesArtificiales = [
  OrigenMaterial('Plástico', '🧴', 'Petróleo', '🛢️', 'El petróleo se transforma en fábricas con calor y químicos.', 'Botellas, juguetes y tuberías.'),
  OrigenMaterial('Vidrio', '🫙', 'Arena', '🏖️', 'La arena se funde a más de 1 500 °C y se sopla o moldea.', 'Ventanas, frascos y lentes.'),
  OrigenMaterial('Papel', '📄', 'Madera', '🪵', 'La madera se muele, se mezcla con agua y se prensa en hojas.', 'Cuadernos, libros y cajas.'),
  OrigenMaterial('Acero', '🔩', 'Mineral de hierro', '⛏️', 'El hierro se funde con carbón en hornos muy calientes.', 'Clavos, puentes y herramientas.'),
  OrigenMaterial('Nailon', '🧦', 'Petróleo', '🛢️', 'Se fabrican hilos con sustancias del petróleo.', 'Calcetines, mochilas y cuerdas.'),
  OrigenMaterial('Ladrillo', '🧱', 'Barro', '🏺', 'El barro se moldea en bloques y se cuece en un horno.', 'Paredes y casas.'),
];

class OrigenMateriales extends StatefulWidget {
  const OrigenMateriales({super.key, required this.actividad, required this.naturales, this.color = const Color(0xFF8D6E63)});
  final String actividad;
  final bool naturales;
  final Color color;
  @override
  State<OrigenMateriales> createState() => OrigenMaterialesState();
}

class OrigenMaterialesState extends State<OrigenMateriales> with SingleTickerProviderStateMixin {
  int? sel;
  final vistos = <int>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200));

  List<OrigenMaterial> get lista => widget.naturales ? materialesNaturales : materialesArtificiales;
  bool get listo => vistos.length == lista.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void ver(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      vistos.add(i);
    });
    anim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final m = sel == null ? null : lista[sel!];
    final texto = m == null
        ? (widget.naturales
            ? 'Los materiales naturales se obtienen directamente de la naturaleza: de plantas, animales o rocas. Toca cada tarjeta para ver de dónde vienen.'
            : 'Los materiales artificiales los fabrican las personas transformando materiales naturales. Toca cada tarjeta para ver cómo se fabrican.')
        : '${m.nombre}: viene de ${m.fuente.toLowerCase()}. ${m.proceso} Se usa en: ${m.usos}';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4(widget.naturales ? '1. Materiales naturales' : '2. Materiales artificiales', widget.naturales ? '¿De dónde vienen?' : '¿Cómo se fabrican?',
            widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        // Animación de origen → proceso → material
        Positioned(
          left: 240,
          top: 60,
          width: 614,
          height: 160,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AnimatedBuilder(
              animation: anim,
              builder: (_, __) => CustomPaint(painter: _PintorOrigen(m, anim.value, widget.naturales), size: Size.infinite),
            ),
          ),
        ),
        // Tarjetas interactivas
        Positioned(
          left: 240,
          top: 228,
          width: 614,
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < lista.length; i++)
              Parpadeo(
                activo: !vistos.contains(i),
                periodo: const Duration(milliseconds: 1400),
                child: Rebote(
                  onTap: () => ver(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 196,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: sel == i ? aclarar(widget.color, 0.7) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: widget.color, width: sel == i ? 3 : 2),
                    ),
                    child: Row(children: [
                      Emoji(lista[i].emoji, tam: 30),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(lista[i].nombre, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                          Text(vistos.contains(i) ? 'de: ${lista[i].fuente}' : 'Toca para ver', style: const TextStyle(fontSize: 11.5)),
                        ]),
                      ),
                      if (vistos.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 18),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada tarjeta (${vistos.length}/${lista.length}).', color: widget.color, tam: 12.5)),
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
                titulo: widget.naturales ? '¡Materiales naturales!' : '¡Materiales artificiales!',
                mensaje: widget.naturales
                    ? 'Madera, algodón, lana, piedra, barro y fibras vienen directamente de la naturaleza.'
                    : 'Los materiales artificiales se fabrican transformando materiales naturales.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorOrigen extends CustomPainter {
  _PintorOrigen(this.m, this.k, this.naturales);
  final OrigenMaterial? m;
  final double k;
  final bool naturales;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = naturales ? const Color(0xFFF1F8E9) : const Color(0xFFE3F2FD));
    final mat = m;
    if (mat == null) {
      textoEn(c, naturales ? '🌳 → 🪵' : '🛢️ → 🏭 → 🧴', s.center(Offset.zero), tam: 34, color: Colors.black54);
      return;
    }
    final y = s.height * 0.5;
    final izq = Offset(s.width * 0.15, y), centro = Offset(s.width * 0.5, y), der = Offset(s.width * 0.85, y);
    dibujarEmoji(c, mat.fuenteEmoji, izq, 70);
    textoEn(c, mat.fuente, izq + const Offset(0, 52), tam: 12, color: Colors.white, fondo: const Color(0xAA5D4037));
    // Proceso (fábrica para artificiales, manos para naturales)
    final proceso = naturales ? '🤲' : '🏭';
    final escala = 1 + 0.15 * math.sin(k * math.pi * 6);
    dibujarEmoji(c, proceso, centro, 54 * (k > 0.3 && k < 0.7 ? escala : 1));
    if (!naturales && k > 0.3 && k < 0.75) {
      for (var i = 0; i < 3; i++) {
        final kk = ((k - 0.3) * 3 + i / 3) % 1;
        c.drawCircle(centro + Offset(-10 + i * 10.0, -40 - kk * 30), 6 + kk * 6, Paint()..color = Colors.grey.withValues(alpha: 0.6 * (1 - kk)));
      }
    }
    // Una bolita viaja de la fuente al proceso y al material
    final p = k < 0.5 ? Offset.lerp(izq, centro, k * 2)! : Offset.lerp(centro, der, (k - 0.5) * 2)!;
    if (k < 0.95) c.drawCircle(p + const Offset(0, -40), 8, Paint()..color = const Color(0xFFFFB300));
    if (k > 0.7) dibujarEmoji(c, mat.emoji, der, 70 * math.min(1, (k - 0.7) / 0.3));
    textoEn(c, mat.nombre, der + const Offset(0, 52), tam: 13, color: Colors.white, fondo: naturales ? const Color(0xFF43A047) : const Color(0xFF1E88E5));
    for (final x in [0.32, 0.68]) {
      textoEn(c, '➜', Offset(s.width * x, y), tam: 26, color: Colors.black38);
    }
  }

  @override
  bool shouldRepaint(_PintorOrigen old) => true;
}

// ===========================================================================
// Simulación: ¿quién raya a quién? (dureza)
// ===========================================================================

/// (material, emoji, dureza)
const materialesDureza = [
  ('Gis', '🖍️', 1.0),
  ('Uña', '💅', 2.5),
  ('Moneda', '🪙', 3.5),
  ('Clavo', '🔩', 5.5),
  ('Cuarzo', '💎', 7.0),
  ('Diamante', '💠', 10.0),
];

class SimDureza extends StatefulWidget {
  const SimDureza({super.key, required this.actividad, this.color = const Color(0xFF8D6E63)});
  final String actividad;
  final Color color;
  @override
  State<SimDureza> createState() => SimDurezaState();
}

class SimDurezaState extends State<SimDureza> with SingleTickerProviderStateMixin {
  int rayador = 3, muestra = 0;
  final pruebas = <String>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  String? resultado;

  bool get listo => pruebas.length >= 6;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void probar() {
    if (rayador == muestra) {
      setState(() => resultado = 'Elige dos materiales distintos.');
      return;
    }
    final raya = materialesDureza[rayador].$3 > materialesDureza[muestra].$3;
    HapticFeedback.mediumImpact();
    setState(() {
      pruebas.add('$rayador-$muestra');
      resultado = raya
          ? '¡${materialesDureza[rayador].$1} raya a ${materialesDureza[muestra].$1.toLowerCase()}! Es más duro.'
          : '${materialesDureza[rayador].$1} NO raya a ${materialesDureza[muestra].$1.toLowerCase()}: la muestra es más dura.';
    });
    anim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final raya = materialesDureza[rayador].$3 > materialesDureza[muestra].$3;
    Widget selector(String titulo, int valor, ValueChanged<int> cambiar) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(titulo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5)),
          Wrap(spacing: 3, runSpacing: 3, children: [
            for (var i = 0; i < materialesDureza.length; i++)
              ChoiceChip(
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                labelPadding: const EdgeInsets.only(right: 2),
                padding: const EdgeInsets.symmetric(horizontal: 2),
                showCheckmark: false,
                avatar: Text(materialesDureza[i].$2),
                label: Text(materialesDureza[i].$1, style: const TextStyle(fontSize: 11)),
                selected: valor == i,
                onSelected: (_) => cambiar(i),
              ),
          ]),
        ]);
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', '¿Quién raya a quién?', widget.color),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(
            texto: resultado ??
                'La dureza es la resistencia de un material a ser rayado. Un material raya a otro si es más duro. Elige quién raya y a quién, y prueba.',
            tamZati: 130,
            anchoGlobo: 228,
            altoGlobo: 186,
            tamLetra: 14,
            globoArriba: true,
          ),
        ),
        Positioned(
          left: 240,
          top: 60,
          width: 340,
          height: 250,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AnimatedBuilder(
              animation: anim,
              builder: (_, __) => CustomPaint(painter: _PintorRayar(rayador, muestra, anim.value, raya, pruebas.isNotEmpty), size: Size.infinite),
            ),
          ),
        ),
        Positioned(
          left: 588,
          top: 60,
          width: 266,
          height: 250,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                selector('Con esto rayo:', rayador, (i) => setState(() => rayador = i)),
                const SizedBox(height: 6),
                selector('Esta es la muestra:', muestra, (i) => setState(() => muestra = i)),
              ]),
            ),
          ),
        ),
        Positioned(
          left: 240,
          top: 318,
          width: 614,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              Parpadeo(activo: pruebas.length < 6, child: BotonJuego(texto: 'Rayar', icono: Icons.gesture_rounded, color: widget.color, onTap: probar)),
              const SizedBox(width: 10),
              Expanded(
                child: Text('Escala de dureza (de blando a duro): ${[for (final m in materialesDureza) m.$2].join(' < ')}',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              ),
              Text('${pruebas.length}/6', style: const TextStyle(fontWeight: FontWeight.w900)),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.tocar, extra: 'dos materiales y “Rayar” (haz 6 pruebas).', color: widget.color, tam: 12.5)),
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
                titulo: '¡Mides la dureza!',
                mensaje: 'Un material más duro raya a uno más blando. El diamante es el más duro: solo otro diamante lo raya.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorRayar extends CustomPainter {
  _PintorRayar(this.rayador, this.muestra, this.k, this.raya, this.probado);
  final int rayador, muestra;
  final double k;
  final bool raya, probado;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFEFEBE9));
    final bloque = Rect.fromCenter(center: Offset(s.width / 2, s.height * 0.62), width: s.width * 0.6, height: s.height * 0.32);
    c.drawRRect(RRect.fromRectAndRadius(bloque, const Radius.circular(12)), Paint()..color = const Color(0xFFD7CCC8));
    dibujarEmoji(c, materialesDureza[muestra].$2, bloque.center, 54);
    textoEn(c, materialesDureza[muestra].$1, Offset(bloque.center.dx, bloque.bottom + 14), tam: 12, color: Colors.white, fondo: const Color(0xAA5D4037));
    final x = bloque.left + bloque.width * (0.2 + 0.6 * k);
    dibujarEmoji(c, materialesDureza[rayador].$2, Offset(x, bloque.top - 26), 44);
    if (probado && raya && k > 0.05) {
      c.drawLine(
          Offset(bloque.left + bloque.width * 0.2, bloque.top + 10),
          Offset(x, bloque.top + 10),
          Paint()
            ..color = Colors.white
            ..strokeWidth = 4);
    }
    if (probado && !raya && k > 0.9) {
      textoEn(c, 'Sin raya', Offset(bloque.center.dx, bloque.top + 12), tam: 13, color: Colors.white, fondo: const Color(0xFF43A047));
    }
  }

  @override
  bool shouldRepaint(_PintorRayar old) => true;
}

// ===========================================================================
// Simulación: doblar y estirar (flexibilidad)
// ===========================================================================

/// (material, emoji, comportamiento 0 rígido-frágil · 1 rígido · 2 flexible · 3 elástico, color)
const materialesDoblar = [
  ('Vara de vidrio', '🥢', 0, Color(0xFF80DEEA)),
  ('Regla de madera', '📏', 1, Color(0xFFD7A86E)),
  ('Manguera', '🪢', 2, Color(0xFF66BB6A)),
  ('Liga de hule', '🎗️', 3, Color(0xFFFF8A65)),
  ('Alambre de cobre', '〰️', 2, Color(0xFFFF7043)),
  ('Galleta', '🍪', 0, Color(0xFFBCAAA4)),
];

class SimFlexibilidad extends StatefulWidget {
  const SimFlexibilidad({super.key, required this.actividad, this.color = const Color(0xFF5E35B1)});
  final String actividad;
  final Color color;
  @override
  State<SimFlexibilidad> createState() => SimFlexibilidadState();
}

class SimFlexibilidadState extends State<SimFlexibilidad> {
  int sel = 0;
  double fuerza = 0;
  final probados = <int>{};

  bool get roto => materialesDoblar[sel].$3 == 0 && fuerza > 0.35;
  bool get listo => probados.length == materialesDoblar.length;

  void empujar(double v) => setState(() {
        fuerza = v;
        if (v > 0.8) probados.add(sel);
      });

  void soltar() => setState(() {
        if (materialesDoblar[sel].$3 >= 2 || !roto) fuerza = materialesDoblar[sel].$3 == 2 ? fuerza : 0;
      });

  @override
  Widget build(BuildContext context) {
    final m = materialesDoblar[sel];
    final texto = fuerza < 0.3
        ? 'La flexibilidad es la capacidad de un material para doblarse sin romperse. Elige un material y aplica fuerza para doblarlo.'
        : switch (m.$3) {
            0 => '¡Crac! ${m.$1} es rígido y frágil: no se dobla, se rompe.',
            1 => '${m.$1} es rígida: casi no se dobla.',
            2 => '${m.$1} es flexible: se dobla sin romperse y se queda doblado.',
            _ => '${m.$1} es elástica: se estira y regresa a su forma al soltarla.',
          };
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Dobla los materiales', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 290,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CustomPaint(painter: _PintorDoblar(m, fuerza, roto), size: Size.infinite),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 290,
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < materialesDoblar.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Parpadeo(
                    activo: !probados.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () => setState(() {
                        sel = i;
                        fuerza = 0;
                      }),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: sel == i ? aclarar(widget.color, 0.75) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: widget.color, width: 2),
                        ),
                        child: Row(children: [
                          Emoji(materialesDoblar[i].$2, tam: 22),
                          const SizedBox(width: 4),
                          Expanded(child: Text(materialesDoblar[i].$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5))),
                          if (probados.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 16),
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
          top: 356,
          width: 614,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              const Text('💪 Fuerza', style: TextStyle(fontWeight: FontWeight.w900)),
              Expanded(
                  child: Parpadeo(
                      activo: !probados.contains(sel),
                      child: Slider(value: fuerza, onChanged: empujar, onChangeEnd: (_) => soltar(), activeColor: widget.color))),
              Text('${probados.length}/${materialesDoblar.length}', style: const TextStyle(fontWeight: FontWeight.w900)),
            ]),
          ),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.arrastrar, extra: 'la fuerza hasta el final con cada material.', color: widget.color, tam: 12.5)),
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
                titulo: '¡Flexibles y rígidos!',
                mensaje:
                    'Los materiales flexibles se doblan sin romperse; los rígidos no se doblan, y los frágiles se rompen. Los elásticos regresan a su forma.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorDoblar extends CustomPainter {
  _PintorDoblar(this.m, this.fuerza, this.roto);
  final (String, String, int, Color) m;
  final double fuerza;
  final bool roto;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFF3E5F5));
    // Soportes
    for (final x in [0.15, 0.85]) {
      c.drawRect(Rect.fromCenter(center: Offset(s.width * x, s.height * 0.62), width: 26, height: 80), Paint()..color = const Color(0xFF8D6E63));
    }
    final tipo = m.$3;
    final doblez = switch (tipo) { 0 => roto ? 0.0 : fuerza * 0.05, 1 => fuerza * 0.12, 2 => fuerza, _ => fuerza * 1.2 };
    final grosor = tipo == 3 ? 8.0 : 14.0;
    final paint = Paint()
      ..color = m.$4
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor
      ..strokeCap = StrokeCap.round;
    final a = Offset(s.width * 0.12, s.height * 0.4), b = Offset(s.width * 0.88, s.height * 0.4);
    final medio = Offset(s.width / 2, s.height * (0.4 + 0.35 * doblez));
    if (roto) {
      c.drawLine(a, Offset(s.width * 0.48, s.height * 0.55), paint);
      c.drawLine(Offset(s.width * 0.52, s.height * 0.6), b, paint);
      textoEn(c, '¡CRAC!', Offset(s.width / 2, s.height * 0.25), tam: 22, color: Colors.white, fondo: const Color(0xFFE53935));
    } else {
      c.drawPath(
          Path()
            ..moveTo(a.dx, a.dy)
            ..quadraticBezierTo(medio.dx, medio.dy * 1.0 + (medio.dy - a.dy), b.dx, b.dy),
          paint);
    }
    // Mano que empuja
    dibujarEmoji(c, '✋', Offset(s.width / 2, s.height * (0.22 + 0.35 * doblez)), 40);
    textoEn(c, m.$1, Offset(s.width / 2, s.height * 0.92), tam: 13, color: Colors.white, fondo: const Color(0xAA4A148C));
  }

  @override
  bool shouldRepaint(_PintorDoblar old) => true;
}

// ===========================================================================
// Simulación: el agua y los materiales (permeabilidad)
// ===========================================================================

/// (material, emoji, comportamiento 0 impermeable · 1 permeable (pasa) · 2 absorbe, color)
const materialesAgua = [
  ('Plástico', '🧴', 0, Color(0xFF42A5F5)),
  ('Tela de algodón', '👕', 1, Color(0xFFFFCC80)),
  ('Esponja', '🧽', 2, Color(0xFFFFEB3B)),
  ('Papel aluminio', '🥈', 0, Color(0xFFB0BEC5)),
  ('Papel filtro', '☕', 1, Color(0xFFFFF8E1)),
  ('Hule', '🧤', 0, Color(0xFFFF8A65)),
];

class SimPermeabilidad extends StatefulWidget {
  const SimPermeabilidad({super.key, required this.actividad, this.color = const Color(0xFF00897B)});
  final String actividad;
  final Color color;
  @override
  State<SimPermeabilidad> createState() => SimPermeabilidadState();
}

class SimPermeabilidadState extends State<SimPermeabilidad> with SingleTickerProviderStateMixin {
  int sel = 0;
  final probados = <int>{};
  late final AnimationController anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 2500));

  bool get listo => probados.length == materialesAgua.length;

  @override
  void dispose() {
    anim.dispose();
    super.dispose();
  }

  void echarAgua() {
    HapticFeedback.lightImpact();
    setState(() => probados.add(sel));
    anim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final m = materialesAgua[sel];
    final texto = !probados.contains(sel)
        ? 'Un material permeable deja pasar el agua; uno impermeable no la deja pasar. Elige un material y échale agua.'
        : switch (m.$3) {
            0 => '${m.$1} es impermeable: el agua resbala y no pasa al vaso.',
            1 => '${m.$1} es permeable: el agua lo atraviesa y cae al vaso.',
            _ => '${m.$1} es permeable y absorbe el agua: la guarda dentro.',
          };
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', '¿Deja pasar el agua?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 290,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AnimatedBuilder(
              animation: anim,
              builder: (_, __) => CustomPaint(painter: _PintorAgua(m, anim.value, probados.contains(sel)), size: Size.infinite),
            ),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 290,
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < materialesAgua.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Parpadeo(
                    activo: !probados.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () {
                        setState(() => sel = i);
                        anim.value = 0;
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: sel == i ? aclarar(widget.color, 0.75) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: widget.color, width: 2),
                        ),
                        child: Row(children: [
                          Emoji(materialesAgua[i].$2, tam: 22),
                          const SizedBox(width: 4),
                          Expanded(child: Text(materialesAgua[i].$1, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5))),
                          if (probados.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 16),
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
          top: 356,
          child: Parpadeo(
              activo: !probados.contains(sel),
              child: BotonJuego(texto: 'Echar agua', icono: Icons.water_drop_rounded, color: const Color(0xFF29B6F6), onTap: echarAgua)),
        ),
        if (!listo)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(
                  accion: AccionControl.tocar, extra: 'cada material y “Echar agua” (${probados.length}/6).', color: widget.color, tam: 12.5)),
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
                titulo: '¡Permeables e impermeables!',
                mensaje: 'La tela y el papel dejan pasar el agua; la esponja la absorbe; el plástico, el aluminio y el hule son impermeables.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorAgua extends CustomPainter {
  _PintorAgua(this.m, this.k, this.probado);
  final (String, String, int, Color) m;
  final double k;
  final bool probado;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE0F2F1));
    final w = s.width, h = s.height;
    // Vaso
    final vaso = Rect.fromLTWH(w * 0.35, h * 0.55, w * 0.3, h * 0.4);
    c.drawRect(
        vaso,
        Paint()
          ..color = const Color(0xFF90A4AE)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3);
    // Material como tapa del vaso
    final tapa = Rect.fromLTWH(w * 0.28, h * 0.5, w * 0.44, 14);
    final absorbe = m.$3 == 2 && probado ? k : 0.0;
    c.drawRRect(RRect.fromRectAndRadius(tapa.inflate(absorbe * 4), const Radius.circular(6)),
        Paint()..color = Color.lerp(m.$4, const Color(0xFF4FC3F7), absorbe * 0.6)!);
    dibujarEmoji(c, m.$2, Offset(w * 0.15, h * 0.5), 34);
    // Jarra que vierte
    dibujarEmoji(c, '🫗', Offset(w * 0.5, h * 0.12), 40);
    if (!probado) return;
    for (var i = 0; i < 8; i++) {
      final kk = (k * 3 + i / 8) % 1;
      if (k > 0.85) break;
      final y = h * 0.2 + kk * h * 0.28;
      c.drawCircle(Offset(w * 0.5 + (i - 4) * 4, y), 4, Paint()..color = const Color(0xFF29B6F6));
    }
    switch (m.$3) {
      case 0:
        // El agua resbala por los lados
        for (var i = 0; i < 6; i++) {
          final kk = (k * 2 + i / 6) % 1;
          c.drawCircle(Offset(w * 0.28 - kk * 30, h * 0.5 + kk * h * 0.4), 4, Paint()..color = const Color(0xFF29B6F6));
        }
      case 1:
        final nivel = math.min(1.0, k * 1.1);
        c.drawRect(
            Rect.fromLTWH(vaso.left, vaso.bottom - vaso.height * 0.7 * nivel, vaso.width, vaso.height * 0.7 * nivel), Paint()..color = const Color(0xAA29B6F6));
      default:
        final nivel = math.min(0.15, k * 0.2);
        c.drawRect(Rect.fromLTWH(vaso.left, vaso.bottom - vaso.height * nivel, vaso.width, vaso.height * nivel), Paint()..color = const Color(0xAA29B6F6));
    }
  }

  @override
  bool shouldRepaint(_PintorAgua old) => true;
}
