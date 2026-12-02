import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 4 · Misión 2: desarrollo y nacimiento de los animales.

class AnimalNacimiento {
  const AnimalNacimiento(this.nombre, this.grupo, this.oviparo, this.etapas, this.desarrollo, this.lugar);
  final String nombre, grupo, desarrollo, lugar;
  final bool oviparo;

  /// (emoji, nombre de la etapa)
  final List<(String, String)> etapas;
}

const animalesNacimiento = [
  AnimalNacimiento('Mariposa', 'Insectos', true, [('🥚', 'Huevo'), ('🐛', 'Oruga'), ('🫘', 'Crisálida'), ('🦋', 'Adulta')],
      'Metamorfosis: cambia totalmente de forma.', 'La mamá pega los huevos en las hojas.'),
  AnimalNacimiento('Araña', 'Arácnidos', true, [('🥚', 'Saco de huevos'), ('🕷️', 'Crías pequeñas'), ('🕸️', 'Adulta')],
      'Nacen parecidas a sus papás y crecen mudando su piel.', 'Guarda sus huevos en un saco de seda.'),
  AnimalNacimiento('Caracol', 'Moluscos', true, [('🥚', 'Huevos en la tierra'), ('🐌', 'Caracol pequeño'), ('🐌', 'Adulto')],
      'Sale del huevo con su conchita y crece.', 'Pone huevos en tierra húmeda.'),
  AnimalNacimiento('Gallina', 'Aves', true, [('🥚', 'Huevo'), ('🐣', 'Eclosión'), ('🐥', 'Pollito'), ('🐔', 'Adulta')],
      'El pollito se forma dentro del huevo; la mamá lo empolla para darle calor.', 'Huevo con cáscara dura en el nido.'),
  AnimalNacimiento('Tortuga', 'Reptiles', true, [('🥚', 'Huevos en la arena'), ('🐢', 'Crías al mar'), ('🐢', 'Adulta')],
      'Las crías nacen solas y corren al mar.', 'Huevos de cáscara blanda enterrados en la arena.'),
  AnimalNacimiento('Pez', 'Peces', true, [('🥚', 'Cientos de huevos'), ('🐟', 'Alevín'), ('🐠', 'Adulto')], 'De cada huevo sale un pececito llamado alevín.',
      'Pone muchísimos huevos en el agua.'),
  AnimalNacimiento('Rana', 'Anfibios', true, [('🥚', 'Huevos en el agua'), ('〰️', 'Renacuajo'), ('🐸', 'Rana con cola'), ('🐸', 'Adulta')],
      'Metamorfosis: el renacuajo vive en el agua y respira por branquias; la rana adulta, con pulmones.', 'Huevos gelatinosos en el agua.'),
  AnimalNacimiento('Perro', 'Mamíferos', false, [('🤰', 'Crece en el vientre'), ('🐶', 'Nace el cachorro'), ('🍼', 'Toma leche'), ('🐕', 'Adulto')],
      'La cría se forma dentro de la mamá y al nacer toma su leche.', 'Dentro del vientre de la mamá.'),
];

class SimNacimientos extends StatefulWidget {
  const SimNacimientos({super.key, required this.actividad, this.color = const Color(0xFFF4511E)});
  final String actividad;
  final Color color;
  @override
  State<SimNacimientos> createState() => SimNacimientosState();
}

class SimNacimientosState extends State<SimNacimientos> {
  int sel = 0;
  double avance = 0;
  final vistos = <int>{};

  bool get listo => vistos.length == animalesNacimiento.length;

  void elegir(int i) => setState(() {
        sel = i;
        avance = 0;
      });

  void mover(double v) => setState(() {
        avance = v;
        if (v >= 0.99) vistos.add(sel);
      });

  @override
  Widget build(BuildContext context) {
    final a = animalesNacimiento[sel];
    final etapa = (avance * (a.etapas.length - 1)).round();
    final texto = avance < 0.99
        ? '${a.nombre} (${a.grupo}). Mueve la línea del tiempo para ver cómo nace y crece.'
        : '${a.nombre}: ${a.oviparo ? 'OVÍPARO, nace de un huevo' : 'VIVÍPARO, se desarrolla en el vientre de su mamá'}. ${a.desarrollo}';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', '¿Cómo nacen y crecen?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 410,
          height: 300,
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), border: Border.all(color: widget.color, width: 3)),
            clipBehavior: Clip.antiAlias,
            child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorNacimiento(a, avance, t), size: Size.infinite)),
          ),
        ),
        Positioned(
          left: 240,
          top: 364,
          width: 410,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                for (var k = 0; k < a.etapas.length; k++)
                  Expanded(
                    child: Text(a.etapas[k].$2,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 11, fontWeight: k == etapa ? FontWeight.w900 : FontWeight.w600, color: k == etapa ? widget.color : Colors.black54)),
                  ),
              ]),
              Parpadeo(activo: avance < 0.99, child: Slider(value: avance, onChanged: mover, activeColor: widget.color)),
            ]),
          ),
        ),
        Positioned(
          left: 658,
          top: 60,
          width: 196,
          height: 358,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Animales vistos: ${vistos.length}/8', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5)),
                for (var i = 0; i < animalesNacimiento.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Rebote(
                      onTap: () => elegir(i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: i == sel ? aclarar(widget.color, 0.75) : const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(children: [
                          Emoji(animalesNacimiento[i].etapas.last.$1, tam: 20),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text('${animalesNacimiento[i].nombre} · ${animalesNacimiento[i].grupo}',
                                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                          ),
                          if (vistos.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 16),
                        ]),
                      ),
                    ),
                  ),
              ]),
            ),
          ),
        ),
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
                titulo: '¡Viste cómo nacen 8 animales!',
                mensaje: 'Insectos, arácnidos, moluscos, aves, reptiles, peces y anfibios son oviparos; los mamíferos son vivíparos.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorNacimiento extends CustomPainter {
  _PintorNacimiento(this.a, this.avance, this.t);
  final AnimalNacimiento a;
  final double avance, t;
  @override
  void paint(Canvas c, Size s) {
    final agua = a.grupo == 'Peces' || a.grupo == 'Anfibios';
    c.drawRect(Offset.zero & s, Paint()..color = agua ? const Color(0xFFB3E5FC) : const Color(0xFFFFF8E1));
    if (!agua) c.drawRect(Rect.fromLTWH(0, s.height * 0.78, s.width, s.height * 0.22), Paint()..color = const Color(0xFFA5D6A7));
    final n = a.etapas.length;
    final pos = avance * (n - 1);
    final i = pos.floor().clamp(0, n - 1);
    final f = pos - i;
    final centro = Offset(s.width / 2, s.height * 0.5);
    if (!a.oviparo) {
      // Vientre de la mamá: la cría crece adentro
      if (pos < 1) {
        c.drawOval(Rect.fromCenter(center: centro, width: s.width * 0.5, height: s.height * 0.6), Paint()..color = const Color(0xFFFFCCBC));
        dibujarEmoji(c, '🐶', centro, 20 + 50 * pos);
        textoEn(c, 'Dentro de la mamá', Offset(centro.dx, s.height * 0.9), tam: 13, color: const Color(0xFFBF360C));
        return;
      }
    } else if (pos < 1) {
      // Huevo que se mueve antes de abrir
      final temblor = f > 0.6 ? math.sin(t * 30) * 4 * (f - 0.6) * 2.5 : 0.0;
      c.save();
      c.translate(centro.dx + temblor, centro.dy);
      final grande = a.grupo == 'Aves' || a.grupo == 'Reptiles';
      c.drawOval(Rect.fromCenter(center: Offset.zero, width: grande ? 80 : 50, height: grande ? 100 : 50),
          Paint()..color = a.grupo == 'Anfibios' || a.grupo == 'Peces' ? const Color(0xAAE1F5FE) : const Color(0xFFFFF3E0));
      c.drawOval(
          Rect.fromCenter(center: Offset.zero, width: grande ? 80 : 50, height: grande ? 100 : 50),
          Paint()
            ..color = const Color(0xFFBCAAA4)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3);
      if (f > 0.6) c.drawLine(const Offset(-15, -10), const Offset(10, 5), Paint()..color = const Color(0xFF6D4C41));
      if (a.grupo == 'Peces' || a.grupo == 'Anfibios') dibujarEmoji(c, '•', Offset.zero, 30 * f + 6);
      c.restore();
      textoEn(c, a.lugar, Offset(centro.dx, s.height * 0.9), tam: 12, color: const Color(0xFF5D4037));
      return;
    }
    final etapa = a.etapas[(pos.round()).clamp(0, n - 1)];
    final escala = 50 + 60 * (pos / (n - 1));
    if (etapa.$1 == '〰️') {
      // Renacuajo
      final p = centro + Offset(math.sin(t * 2) * 30, 0);
      c.drawCircle(p, 16, Paint()..color = const Color(0xFF4E342E));
      final cola = Path()..moveTo(p.dx + 14, p.dy);
      for (var k = 1; k <= 8; k++) {
        cola.lineTo(p.dx + 14 + k * 5, p.dy + math.sin(t * 12 + k) * 4);
      }
      c.drawPath(
          cola,
          Paint()
            ..color = const Color(0xFF4E342E)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5);
    } else {
      dibujarEmoji(c, etapa.$1, centro + Offset(0, math.sin(t * 3) * 4), escala);
    }
    textoEn(c, etapa.$2, Offset(centro.dx, s.height * 0.9), tam: 14, color: const Color(0xFF5D4037));
  }

  @override
  bool shouldRepaint(_PintorNacimiento old) => true;
}

// ===========================================================================
// Laboratorio de indagación: detective de nacimientos
// ===========================================================================

class CasoIndagacion {
  const CasoIndagacion(this.emoji, this.nombre, this.grupo, this.oviparo, this.pistas);
  final String emoji, nombre, grupo;
  final bool oviparo;
  final List<String> pistas;
}

const casosIndagacion = [
  CasoIndagacion(
      '🐦', 'Colibrí', 'Ave', true, ['Hace un nido del tamaño de una nuez.', 'Ahí deja dos objetos blancos muy pequeños.', 'Los empolla unos 15 días.']),
  CasoIndagacion(
      '🐋', 'Ballena', 'Mamífero', false, ['Su cría crece dentro de ella casi un año.', 'Al nacer, la cría ya nada.', 'La mamá la alimenta con leche.']),
  CasoIndagacion(
      '🐙', 'Pulpo', 'Molusco', true, ['La mamá cuelga racimos en una cueva.', 'Los cuida y les echa agua limpia.', 'De cada uno sale un pulpito diminuto.']),
  CasoIndagacion('🐊', 'Cocodrilo', 'Reptil', true,
      ['Hace un montículo de tierra y hojas.', 'Entierra ahí unos objetos duros.', 'La temperatura del nido es muy importante.']),
  CasoIndagacion(
      '🦇', 'Murciélago', 'Mamífero', false, ['Tiene pelo y vuela.', 'Su cría se forma dentro de la mamá.', 'La cría se cuelga de ella para tomar leche.']),
  CasoIndagacion('🦎', 'Ajolote', 'Anfibio', true,
      ['Vive en los canales de Xochimilco.', 'Pega bolitas gelatinosas en las plantas del agua.', 'De ellas salen larvas que nadan.']),
  CasoIndagacion('🐝', 'Abeja', 'Insecto', true,
      ['La reina deja algo en cada celda del panal.', 'De ahí sale una larva.', 'La larva se convierte en pupa y luego en abeja.']),
  CasoIndagacion('🐇', 'Conejo', 'Mamífero', false,
      ['La mamá prepara una madriguera con su pelo.', 'Nacen crías sin pelo y con los ojos cerrados.', 'Toman leche de su mamá.']),
];

class LabDetectiveNacimientos extends StatefulWidget {
  const LabDetectiveNacimientos({super.key, required this.actividad, this.color = const Color(0xFFF4511E)});
  final String actividad;
  final Color color;
  @override
  State<LabDetectiveNacimientos> createState() => LabDetectiveNacimientosState();
}

class LabDetectiveNacimientosState extends State<LabDetectiveNacimientos> {
  int caso = 0, pistas = 0, errores = 0;
  bool? respuesta;
  final registro = <int, bool>{};

  bool get terminado => caso >= casosIndagacion.length;

  void verPista() {
    if (pistas < 3) setState(() => pistas++);
  }

  void responder(bool oviparo) {
    if (respuesta != null) return;
    final c = casosIndagacion[caso];
    HapticFeedback.selectionClick();
    setState(() {
      respuesta = oviparo;
      if (oviparo != c.oviparo) errores++;
      registro[caso] = c.oviparo;
    });
  }

  void siguiente() => setState(() {
        caso++;
        pistas = 0;
        respuesta = null;
      });

  @override
  Widget build(BuildContext context) {
    final c = terminado ? null : casosIndagacion[caso];
    final texto = terminado
        ? '¡Investigaste 8 animales! Todos se reproducen: unos nacen de huevos (oviparos) y otros del vientre de su mamá (vivíparos).'
        : (respuesta == null
            ? (pistas == 0 ? 'Usa la lupa para ver las pistas. Después decide: ¿nace de un huevo o del vientre de su mamá?' : 'Lee las pistas con atención.')
            : '${respuesta == c!.oviparo ? '¡Bien investigado!' : 'Revisa las pistas.'} El ${c.nombre.toLowerCase()} es ${c.oviparo ? 'ovíparo' : 'vivíparo'}.');
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', 'Detective de nacimientos', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 180, tamLetra: 13.5, globoArriba: true)),
        if (c != null)
          Positioned(
            left: 240,
            top: 60,
            width: 370,
            height: 360,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF8D6E63), width: 3)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  Emoji(c.emoji, tam: 44),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Caso ${caso + 1}: ${c.nombre}\nGrupo: ${c.grupo}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                  ),
                ]),
                const Divider(),
                for (var k = 0; k < pistas; k++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text('🔎 ${c.pistas[k]}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  ),
                if (pistas < 3)
                  Parpadeo(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: BotonJuego(texto: 'Ver pista ${pistas + 1}', icono: Icons.search_rounded, color: const Color(0xFF8D6E63), onTap: verPista),
                    ),
                  ),
                const Spacer(),
                if (pistas >= 2)
                  Row(children: [
                    for (final (ov, texto, emoji) in const [(true, 'Ovíparo', '🥚'), (false, 'Vivíparo', '🤰')])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Rebote(
                            onTap: respuesta == null ? () => responder(ov) : null,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: respuesta == ov ? (ov == c.oviparo ? ColoresJuego.correcto : ColoresJuego.incorrecto) : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: widget.color, width: 2),
                              ),
                              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                Emoji(emoji, tam: 22),
                                const SizedBox(width: 4),
                                Text(texto, style: TextStyle(fontWeight: FontWeight.w900, color: respuesta == ov ? Colors.white : ColoresJuego.texto)),
                              ]),
                            ),
                          ),
                        ),
                      ),
                  ]),
                if (respuesta != null)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: BotonJuego(texto: 'Siguiente caso', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: siguiente),
                    ),
                  ),
              ]),
            ),
          ),
        // Tabla de registro
        Positioned(
          left: terminado ? 240 : 618,
          top: 60,
          width: terminado ? 614 : 236,
          height: 360,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('📋 Mi registro', style: TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              for (final e in registro.entries)
                Text(
                    '${casosIndagacion[e.key].emoji} ${casosIndagacion[e.key].nombre} (${casosIndagacion[e.key].grupo}): ${e.value ? 'ovíparo 🥚' : 'vivíparo 🤰'}',
                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
        if (terminado)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 2 ? 2 : 1),
                titulo: '¡Gran detective!',
                mensaje: 'La reproducción es una función de todos los seres vivos: los animales nacen de huevos o del vientre de su mamá.',
              ),
            ),
          ),
      ],
    );
  }
}
