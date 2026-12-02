import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;
import 't4_plantas.dart' show encabezadoT4;

/// Tema 4 · Reto final: “La enciclopedia digital de los seres vivos”.
/// El explorador recorre escenarios naturales, observa organismos y registra
/// cómo se reproducen y se nutren. Cada registro correcto llena una página.

const opcionesReproduccion = ['Semillas o esporas', 'Huevos (ovíparo)', 'Vientre (vivíparo)'];
const opcionesNutricion = ['Fabrica su alimento', 'Come plantas', 'Come animales', 'Come de todo', 'Descompone restos'];

class Organismo {
  const Organismo(this.emoji, this.nombre, this.escenario, this.pos, this.reproduccion, this.nutricion, this.estado, this.observacion);
  final String emoji, nombre, estado, observacion;
  final int escenario, reproduccion, nutricion;
  final Offset pos; // 0–1 dentro del escenario
}

const escenariosNaturales = [
  ('Bosque', Icons.forest_rounded, Color(0xFF2E7D32)),
  ('Selva', Icons.park_rounded, Color(0xFF00796B)),
  ('Desierto', Icons.wb_sunny_rounded, Color(0xFFEF6C00)),
  ('Mar', Icons.waves_rounded, Color(0xFF0277BD)),
  ('Xochimilco', Icons.water_rounded, Color(0xFF5E35B1)),
];

const organismos = [
  Organismo('🌲', 'Pino', 0, Offset(0.2, 0.55), 0, 0, 'Abundante', 'Tiene conos (piñas) que guardan sus semillas. Sus hojas son como agujas.'),
  Organismo('🦌', 'Venado', 0, Offset(0.55, 0.68), 2, 1, 'Abundante', 'Come hojas y pasto. La cría nace del vientre de su mamá.'),
  Organismo('🍄', 'Hongo', 0, Offset(0.38, 0.84), 0, 4, 'Abundante', 'Crece sobre troncos caídos y suelta esporas.'),
  Organismo('🦋', 'Mariposa monarca', 0, Offset(0.75, 0.3), 1, 1, 'En peligro', 'Viaja desde Canadá hasta Michoacán. Pone huevos en plantas de algodoncillo.'),
  Organismo('🐆', 'Jaguar', 1, Offset(0.25, 0.7), 2, 2, 'En peligro', 'Es el felino más grande de América. Caza de noche.'),
  Organismo('🦜', 'Guacamaya roja', 1, Offset(0.7, 0.25), 1, 1, 'En peligro', 'Come frutos y semillas. Hace su nido en huecos de árboles.'),
  Organismo('🐒', 'Mono araña', 1, Offset(0.5, 0.35), 2, 1, 'En peligro', 'Se columpia con su cola. Come frutos y hojas.'),
  Organismo('🌳', 'Ceiba', 1, Offset(0.85, 0.62), 0, 0, 'Abundante', 'Árbol gigante y sagrado para los mayas. Sus semillas vuelan con algodón.'),
  Organismo('🌵', 'Biznaga', 2, Offset(0.2, 0.68), 0, 0, 'Amenazada', 'Guarda agua en su tallo. Sus flores dan frutos con semillas.'),
  Organismo('🐦', 'Correcaminos', 2, Offset(0.55, 0.72), 1, 2, 'Abundante', 'Corre muy rápido y come lagartijas e insectos.'),
  Organismo('🦂', 'Alacrán', 2, Offset(0.8, 0.82), 2, 2, 'Abundante', '¡Sorpresa! Las crías nacen vivas y viajan en la espalda de su mamá.'),
  Organismo(
      '🦣', 'Fósil de mamut', 2, Offset(0.4, 0.88), 2, 1, 'Extinto', 'Encontraste huesos fosilizados. Vivió en México hace más de 10 000 años y comía pasto.'),
  Organismo('🐬', 'Vaquita marina', 3, Offset(0.3, 0.45), 2, 2, 'En peligro crítico',
      'Vive solo en el Golfo de California. Quedan muy pocas por las redes de pesca.'),
  Organismo('🐢', 'Tortuga marina', 3, Offset(0.7, 0.55), 1, 3, 'En peligro', 'Pone sus huevos en la arena de la playa.'),
  Organismo('🐙', 'Pulpo', 3, Offset(0.5, 0.82), 1, 2, 'Abundante', 'Tiene ocho brazos y come cangrejos y peces.'),
  Organismo('🌿', 'Pasto marino', 3, Offset(0.15, 0.85), 0, 0, 'Amenazado', 'Es una planta del mar: fabrica su alimento con la luz.'),
  Organismo('🦎', 'Ajolote', 4, Offset(0.35, 0.72), 1, 2, 'En peligro crítico', 'Vive solo en Xochimilco. Puede regenerar partes de su cuerpo.'),
  Organismo('🦢', 'Garza', 4, Offset(0.75, 0.4), 1, 2, 'Abundante', 'Pesca peces con su pico largo.'),
  Organismo('🪷', 'Lirio de agua', 4, Offset(0.55, 0.58), 0, 0, 'Abundante', 'Flota en el agua y se reproduce con semillas y con tallos.'),
  Organismo('🐸', 'Rana', 4, Offset(0.15, 0.5), 1, 2, 'Abundante', 'Pone huevos en el agua; de ellos salen renacuajos.'),
];

class EnciclopediaDigital extends StatefulWidget {
  const EnciclopediaDigital({super.key, required this.actividad, this.color = const Color(0xFF5E35B1)});
  final String actividad;
  final Color color;
  @override
  State<EnciclopediaDigital> createState() => EnciclopediaDigitalState();
}

class EnciclopediaDigitalState extends State<EnciclopediaDigital> {
  static const minimo = 15, minimoPorEscenario = 2;
  int escenario = 0;
  int? observado;
  int? rep, nut;
  final registrados = <int>{};
  int errores = 0;
  String? aviso;
  bool verLibro = false;
  int? pagina;

  bool get completa =>
      registrados.length >= minimo &&
      [for (var e = 0; e < escenariosNaturales.length; e++) registrados.where((i) => organismos[i].escenario == e).length >= minimoPorEscenario]
          .every((x) => x);

  void irA(int e) => setState(() {
        escenario = e;
        observado = null;
        aviso = null;
      });

  void observar(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      observado = i;
      rep = null;
      nut = null;
      aviso = null;
    });
  }

  void registrar() {
    final i = observado;
    if (i == null || rep == null || nut == null) return;
    final o = organismos[i];
    final bienR = rep == o.reproduccion, bienN = nut == o.nutricion;
    setState(() {
      if (bienR && bienN) {
        HapticFeedback.mediumImpact();
        registrados.add(i);
        aviso = '📖 ¡Página agregada! ${o.nombre}: ${o.estado.toLowerCase()}.';
        observado = null;
      } else {
        HapticFeedback.heavyImpact();
        errores++;
        aviso = '🔎 Revisa ${!bienR ? 'cómo se reproduce' : 'cómo se nutre'}. Lee otra vez la observación.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final esc = escenariosNaturales[escenario];
    return Escenario(
      velo: 0.04,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Reto final', 'Enciclopedia digital de los seres vivos', widget.color),
        // Pestañas de escenarios
        Positioned(
          left: 8,
          top: 56,
          width: 596,
          child: Row(children: [
            for (var e = 0; e < escenariosNaturales.length; e++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Rebote(
                    onTap: () => irA(e),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                        color: e == escenario ? escenariosNaturales[e].$3 : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: escenariosNaturales[e].$3, width: 2),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(escenariosNaturales[e].$2, size: 16, color: e == escenario ? Colors.white : escenariosNaturales[e].$3),
                        const SizedBox(width: 3),
                        Text('${escenariosNaturales[e].$1} ${registrados.where((i) => organismos[i].escenario == e).length}/4',
                            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w900, color: e == escenario ? Colors.white : ColoresJuego.texto)),
                      ]),
                    ),
                  ),
                ),
              ),
          ]),
        ),
        // Escenario natural con sus organismos
        Positioned(
          left: 8,
          top: 92,
          width: 596,
          height: 324,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LayoutBuilder(
              builder: (_, cons) => Stack(children: [
                Positioned.fill(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorEscenario(escenario, t)))),
                for (var i = 0; i < organismos.length; i++)
                  if (organismos[i].escenario == escenario)
                    Positioned(
                      left: organismos[i].pos.dx * cons.maxWidth - 32,
                      top: organismos[i].pos.dy * cons.maxHeight - 32,
                      child: Semantics(
                        button: true,
                        label: 'Observar ${organismos[i].nombre}',
                        child: Rebote(
                          onTap: () => observar(i),
                          child: Parpadeo(
                            activo: !registrados.contains(i),
                            periodo: const Duration(milliseconds: 1600),
                            child: SizedBox(
                              width: 64,
                              height: 64,
                              child: Stack(alignment: Alignment.center, children: [
                                if (observado == i) Container(decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x66FFEB3B))),
                                Emoji(organismos[i].emoji, tam: 38),
                                if (registrados.contains(i))
                                  const Positioned(right: 0, bottom: 0, child: Icon(Icons.menu_book_rounded, color: Colors.white, size: 18)),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    ),
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xAA000000), borderRadius: BorderRadius.circular(10)),
                    child: Text(esc.$1, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                  ),
                ),
              ]),
            ),
          ),
        ),
        // Panel derecho: observación y registro
        Positioned(left: 612, top: 56, width: 242, height: 360, child: _panel()),
        Positioned(
          left: 8,
          top: 424,
          child: Row(children: [
            BotonJuego(
                texto: 'Mi enciclopedia (${registrados.length}/20)',
                icono: Icons.menu_book_rounded,
                color: widget.color,
                onTap: () => setState(() => verLibro = true)),
            const SizedBox(width: 8),
            if (!completa) IndicacionControl(accion: AccionControl.tocar, extra: 'un ser vivo para observarlo.', color: widget.color, tam: 12),
          ]),
        ),
        if (completa)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 4 ? 2 : 1),
                titulo: '¡Completaste tu enciclopedia!',
                mensaje:
                    'Registraste ${registrados.length} seres vivos: todos se nutren, se relacionan y se reproducen. ¡Algunos están en peligro y necesitan nuestro cuidado!',
              ),
            ),
          ),
        if (verLibro) Positioned.fill(child: _libro()),
      ],
    );
  }

  Widget _opciones(List<String> textos, int? elegida, ValueChanged<int> alElegir) => Wrap(spacing: 4, runSpacing: 4, children: [
        for (var k = 0; k < textos.length; k++)
          ChoiceChip(
            label: Text(textos[k], style: const TextStyle(fontSize: 11.5)),
            selected: elegida == k,
            visualDensity: VisualDensity.compact,
            onSelected: (_) => alElegir(k),
          ),
      ]);

  Widget _panel() {
    final i = observado;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: const Color(0xFFFFFDF5), borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3)),
      child: i == null
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('🔎 Explorador', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              const SizedBox(height: 4),
              Text(aviso ?? 'Recorre los escenarios, observa a cada ser vivo y registra cómo se reproduce y cómo se nutre.',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const Spacer(),
              Text('Para terminar: $minimo registros y al menos $minimoPorEscenario en cada escenario.', style: const TextStyle(fontSize: 11.5)),
            ])
          : SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  Emoji(organismos[i].emoji, tam: 30),
                  const SizedBox(width: 6),
                  Expanded(child: Text(organismos[i].nombre, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15))),
                ]),
                Text(organismos[i].observacion, style: const TextStyle(fontSize: 12.5)),
                const Divider(height: 10),
                const Text('¿Cómo se reproduce?', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5)),
                _opciones(opcionesReproduccion, rep, (k) => setState(() => rep = k)),
                const SizedBox(height: 4),
                const Text('¿Cómo se nutre?', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12.5)),
                _opciones(opcionesNutricion, nut, (k) => setState(() => nut = k)),
                if (aviso != null) Text(aviso!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: ColoresJuego.incorrecto)),
                const SizedBox(height: 4),
                if (registrados.contains(i))
                  const Text('✅ Ya está en tu enciclopedia', style: TextStyle(fontWeight: FontWeight.w900, color: ColoresJuego.correcto))
                else
                  BotonJuego(texto: 'Registrar', icono: Icons.edit_note_rounded, color: widget.color, onTap: rep != null && nut != null ? registrar : null),
              ]),
            ),
    );
  }

  Widget _libro() {
    final p = pagina;
    return Container(
      color: const Color(0xCC000000),
      padding: const EdgeInsets.fromLTRB(40, 20, 40, 20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFF8D6E63), width: 6)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Icon(Icons.menu_book_rounded, color: Color(0xFF6D4C41)),
            const SizedBox(width: 6),
            Text('Enciclopedia de los seres vivos · ${registrados.length}/20 páginas', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
            const Spacer(),
            IconButton(tooltip: 'Cerrar enciclopedia', onPressed: () => setState(() => verLibro = false), icon: const Icon(Icons.close_rounded)),
          ]),
          Expanded(
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 3,
                child: GridView.count(
                  crossAxisCount: 5,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  childAspectRatio: 1.25,
                  children: [
                    for (var i = 0; i < organismos.length; i++)
                      Rebote(
                        onTap: registrados.contains(i) ? () => setState(() => pagina = i) : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: registrados.contains(i) ? Colors.white : const Color(0xFFD7CCC8),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: pagina == i ? widget.color : const Color(0xFFBCAAA4), width: 2),
                          ),
                          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            registrados.contains(i) ? Emoji(organismos[i].emoji, tam: 26) : const Icon(Icons.question_mark_rounded, color: Colors.white),
                            Text(registrados.contains(i) ? organismos[i].nombre : '???',
                                textAlign: TextAlign.center, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800)),
                          ]),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: p == null
                    ? const Text('Toca una página registrada para leerla.', style: TextStyle(fontWeight: FontWeight.w700))
                    : SingleChildScrollView(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Emoji(organismos[p].emoji, tam: 46),
                          Text(organismos[p].nombre, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                          Text('Hábitat: ${escenariosNaturales[organismos[p].escenario].$1}', style: const TextStyle(fontWeight: FontWeight.w700)),
                          Text('Reproducción: ${opcionesReproduccion[organismos[p].reproduccion]}'),
                          Text('Nutrición: ${opcionesNutricion[organismos[p].nutricion]}'),
                          Text('Estado: ${organismos[p].estado}',
                              style: TextStyle(
                                  fontWeight: FontWeight.w900, color: organismos[p].estado == 'Abundante' ? ColoresJuego.correcto : const Color(0xFFE53935))),
                          const SizedBox(height: 4),
                          Text(organismos[p].observacion, style: const TextStyle(fontSize: 13)),
                        ]),
                      ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _PintorEscenario extends CustomPainter {
  _PintorEscenario(this.e, this.t);
  final int e;
  final double t;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    final (cielo, suelo) = switch (e) {
      0 => (const Color(0xFFB3E5FC), const Color(0xFF558B2F)),
      1 => (const Color(0xFF80CBC4), const Color(0xFF2E7D32)),
      2 => (const Color(0xFFFFE0B2), const Color(0xFFFFCC80)),
      3 => (const Color(0xFF4FC3F7), const Color(0xFFFFE082)),
      _ => (const Color(0xFFB3E5FC), const Color(0xFF7CB342)),
    };
    c.drawRect(Offset.zero & s, Paint()..color = cielo);
    if (e == 3) {
      // Mar: agua profunda con burbujas y arena
      c.drawRect(Rect.fromLTWH(0, h * 0.15, w, h), Paint()..color = const Color(0xFF0277BD));
      c.drawRect(Rect.fromLTWH(0, h * 0.9, w, h * 0.1), Paint()..color = suelo);
      for (var i = 0; i < 10; i++) {
        final k = (t * 0.2 + i / 10) % 1;
        c.drawCircle(Offset(w * (i / 10) + 20, h * (0.9 - k * 0.75)), 4, Paint()..color = Colors.white54);
      }
      return;
    }
    if (e == 4) {
      c.drawRect(Rect.fromLTWH(0, h * 0.45, w, h * 0.55), Paint()..color = const Color(0xFF4DB6AC));
      c.drawRect(Rect.fromLTWH(0, h * 0.45, w * 0.12, h * 0.55), Paint()..color = suelo);
      c.drawRect(Rect.fromLTWH(w * 0.88, h * 0.45, w * 0.12, h * 0.55), Paint()..color = suelo);
      dibujarEmoji(c, '🛶', Offset(w * 0.5 + math.sin(t * 0.5) * 80, h * 0.47), 40);
      return;
    }
    c.drawRect(Rect.fromLTWH(0, h * 0.78, w, h * 0.22), Paint()..color = suelo);
    if (e == 2) {
      c.drawCircle(Offset(w * 0.88, h * 0.15), 30, Paint()..color = const Color(0xFFFFB300));
      for (var i = 0; i < 3; i++) {
        c.drawPath(
            Path()
              ..moveTo(w * (0.1 + i * 0.35), h * 0.78)
              ..lineTo(w * (0.25 + i * 0.35), h * 0.45)
              ..lineTo(w * (0.4 + i * 0.35), h * 0.78)
              ..close(),
            Paint()..color = const Color(0xFFFFB74D));
      }
    } else {
      for (var i = 0; i < 8; i++) {
        dibujarEmoji(c, e == 0 ? '🌲' : '🌴', Offset(w * (0.05 + i * 0.13), h * (0.4 + (i % 2) * 0.08)), 60);
      }
    }
  }

  @override
  bool shouldRepaint(_PintorEscenario old) => true;
}
