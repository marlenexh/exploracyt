import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/temas/motor.dart' show Emoji, dibujarEmoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../ciencia/control_dispositivo.dart';

/// Química · Tema 1 · Misión 4: los materiales como aporte de la ciencia y la
/// tecnología y los efectos de su mal uso.

// ===========================================================================
// Simulación: necesidades, materiales y su uso (responsable o inadecuado)
// ===========================================================================

class NecesidadMaterial {
  const NecesidadMaterial(this.necesidad, this.emoji, this.material, this.materialEmoji, this.aporte, this.malUso, this.efecto);
  final String necesidad, emoji, material, materialEmoji, aporte, malUso, efecto;
}

const necesidadesMateriales = [
  NecesidadMaterial('Vivienda', '🏡', 'Concreto y acero', '🧱', 'Casas y puentes resistentes a sismos y lluvias.',
      'Construir sin control sobre bosques y ríos.', 'Se pierden árboles y hábitats; el suelo ya no absorbe la lluvia.'),
  NecesidadMaterial('Salud', '🏥', 'Plásticos médicos', '💉', 'Jeringas, guantes y sueros estériles que salvan vidas.',
      'Tirar residuos médicos a la basura común.', 'Contaminan el suelo y pueden transmitir enfermedades.'),
  NecesidadMaterial('Alimentación', '🥫', 'Envases (lata, vidrio, PET)', '🫙', 'Conservan los alimentos por más tiempo.',
      'Usar envases una sola vez y tirarlos.', 'Montañas de basura y plástico en los mares.'),
  NecesidadMaterial('Comunicación', '📱', 'Silicio y metales', '💾', 'Celulares y computadoras que nos conectan.', 'Cambiar de celular cada año y tirarlo.',
      'La basura electrónica libera metales tóxicos como plomo y mercurio.'),
  NecesidadMaterial('Vestido', '👕', 'Fibras sintéticas', '🧵', 'Ropa ligera, barata y que seca rápido.', 'Comprar ropa de más y desecharla pronto.',
      'Al lavarla suelta microplásticos que llegan a ríos y mares.'),
  NecesidadMaterial(
      'Transporte', '🚲', 'Aluminio y caucho', '🛞', 'Bicicletas, autos y aviones ligeros.', 'Quemar llantas viejas.', 'Humo tóxico que contamina el aire.'),
];

class SimNecesidades extends StatefulWidget {
  const SimNecesidades({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<SimNecesidades> createState() => SimNecesidadesState();
}

class SimNecesidadesState extends State<SimNecesidades> {
  int? sel;
  bool malUso = false;
  final vistos = <int>{};
  final malVistos = <int>{};

  bool get listo => vistos.length == necesidadesMateriales.length && malVistos.length >= 3;

  void ver(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      sel = i;
      malUso = false;
      vistos.add(i);
    });
  }

  void cambiarUso(bool mal) {
    if (sel == null) return;
    setState(() {
      malUso = mal;
      if (mal) malVistos.add(sel!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final n = sel == null ? null : necesidadesMateriales[sel!];
    final texto = n == null
        ? 'La ciencia y la tecnología crean materiales para satisfacer nuestras necesidades. Pero si los usamos mal, dañamos el ambiente. Toca una necesidad.'
        : malUso
            ? 'Uso inadecuado: ${n.malUso} Efecto: ${n.efecto}'
            : '${n.necesidad}: ${n.material}. ${n.aporte} Ahora mira qué pasa con un uso inadecuado.';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Simulación', 'Materiales para nuestras necesidades', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 400,
          height: 250,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: malUso ? 1 : 0),
              duration: const Duration(milliseconds: 900),
              builder: (_, k, __) => CustomPaint(painter: _PintorPaisaje(n, k), size: Size.infinite),
            ),
          ),
        ),
        Positioned(
          left: 648,
          top: 60,
          width: 206,
          height: 250,
          child: SingleChildScrollView(
            child: Column(children: [
              for (var i = 0; i < necesidadesMateriales.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Parpadeo(
                    activo: !vistos.contains(i),
                    periodo: const Duration(milliseconds: 1400),
                    child: Rebote(
                      onTap: () => ver(i),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: sel == i ? aclarar(widget.color, 0.75) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: widget.color, width: 2),
                        ),
                        child: Row(children: [
                          Emoji(necesidadesMateriales[i].emoji, tam: 22),
                          const SizedBox(width: 4),
                          Expanded(child: Text(necesidadesMateriales[i].necesidad, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13))),
                          if (malVistos.contains(i))
                            const Text('⚠️', style: TextStyle(fontSize: 13))
                          else if (vistos.contains(i))
                            const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 16),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        if (n != null)
          Positioned(
            left: 240,
            top: 318,
            width: 614,
            child: Row(children: [
              Expanded(
                child: BotonJuego(
                  texto: '🌱 Uso responsable',
                  color: malUso ? Colors.grey : ColoresJuego.correcto,
                  onTap: () => cambiarUso(false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Parpadeo(
                  activo: !malVistos.contains(sel),
                  child: BotonJuego(texto: '⚠️ Uso inadecuado', color: malUso ? const Color(0xFFE53935) : Colors.grey, onTap: () => cambiarUso(true)),
                ),
              ),
            ]),
          ),
        if (!listo)
          Positioned(
            left: 250,
            top: 428,
            child: IndicacionControl(
              accion: AccionControl.tocar,
              extra: 'cada necesidad (${vistos.length}/6) y mira el uso inadecuado de 3 (${math.min(3, malVistos.length)}/3).',
              color: widget.color,
              tam: 12.5,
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
                titulo: '¡Ciencia que ayuda!',
                mensaje: 'Los materiales satisfacen nuestras necesidades, pero usarlos de forma inadecuada o poco ética contamina el aire, el agua y el suelo.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorPaisaje extends CustomPainter {
  _PintorPaisaje(this.n, this.k);
  final NecesidadMaterial? n;

  /// 0 = uso responsable · 1 = uso inadecuado.
  final double k;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Rect.fromLTWH(0, 0, w, h * 0.6), Paint()..color = Color.lerp(const Color(0xFF81D4FA), const Color(0xFF9E9E9E), k)!);
    c.drawRect(Rect.fromLTWH(0, h * 0.6, w, h * 0.4), Paint()..color = Color.lerp(const Color(0xFF66BB6A), const Color(0xFF8D6E63), k)!);
    // Río
    c.drawPath(
        Path()
          ..moveTo(0, h * 0.82)
          ..quadraticBezierTo(w * 0.5, h * 0.7, w, h * 0.86)
          ..lineTo(w, h * 0.94)
          ..quadraticBezierTo(w * 0.5, h * 0.8, 0, h * 0.9)
          ..close(),
        Paint()..color = Color.lerp(const Color(0xFF29B6F6), const Color(0xFF6D7B4B), k)!);
    dibujarEmoji(c, k < 0.5 ? '☀️' : '🌫️', Offset(w * 0.88, h * 0.14), 36);
    for (var i = 0; i < 4; i++) {
      final arbol = Offset(w * (0.08 + i * 0.1), h * 0.55);
      if (k < 0.5 || i.isEven) dibujarEmoji(c, k < 0.5 ? '🌳' : '🪵', arbol, k < 0.5 ? 40 : 24);
    }
    if (k > 0.3) {
      final paint = Paint()..color = Colors.black.withValues(alpha: 0.25 * k);
      for (var i = 0; i < 4; i++) {
        c.drawCircle(Offset(w * (0.55 + i * 0.06), h * (0.3 - i * 0.05)), 14 + i * 4.0, paint);
      }
      for (final (e, x, y) in [('🗑️', 0.5, 0.78), ('🧴', 0.7, 0.84), ('🛍️', 0.85, 0.72)]) {
        dibujarEmoji(c, e, Offset(w * x, h * y), 22 * k);
      }
    }
    final nn = n;
    if (nn == null) {
      textoEn(c, '🔬 Ciencia + 🛠️ Tecnología = materiales', Offset(w / 2, h * 0.35), tam: 15, color: Colors.white, fondo: const Color(0xAA4E342E));
      return;
    }
    dibujarEmoji(c, nn.emoji, Offset(w * 0.5, h * 0.42), 56);
    dibujarEmoji(c, nn.materialEmoji, Offset(w * 0.66, h * 0.5), 34);
    textoEn(c, nn.material, Offset(w / 2, h * 0.12), tam: 14, color: Colors.white, fondo: k < 0.5 ? const Color(0xFF2E7D32) : const Color(0xFFC62828));
  }

  @override
  bool shouldRepaint(_PintorPaisaje old) => old.k != k || old.n != n;
}

// ===========================================================================
// Laboratorio: ¿cuánto tarda en degradarse?
// ===========================================================================

/// (material, emoji, años para degradarse)
const tiemposDegradacion = [
  ('Cáscara de plátano', '🍌', 0.1),
  ('Papel', '📄', 1.0),
  ('Ropa de algodón', '👕', 5.0),
  ('Lata de aluminio', '🥫', 200.0),
  ('Bolsa de plástico', '🛍️', 150.0),
  ('Botella PET', '🧴', 500.0),
  ('Botella de vidrio', '🍾', 4000.0),
];

const opcionesHipotesisDegradacion = ['La cáscara de plátano', 'La lata de aluminio', 'La botella de vidrio'];

class LabDegradacion extends StatefulWidget {
  const LabDegradacion({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<LabDegradacion> createState() => LabDegradacionState();
}

class LabDegradacionState extends State<LabDegradacion> {
  String? hipotesis;

  /// Posición del deslizador (escala logarítmica de 0.1 a 5 000 años).
  double t = 0;

  double get anios => 0.1 * math.pow(50000, t).toDouble();
  bool get listo => hipotesis != null && t >= 0.99;

  String formatoAnios(double a) => a < 1 ? '${(a * 12).round()} meses' : '${a.round()} años';

  @override
  Widget build(BuildContext context) {
    final texto = hipotesis == null
        ? 'Vamos a enterrar materiales en la tierra y adelantar el tiempo. Antes, escribe tu hipótesis: ¿cuál crees que tarda MÁS en degradarse?'
        : t < 0.99
            ? 'Tu hipótesis: “$hipotesis”. Mueve el tiempo hasta el final y observa qué materiales desaparecen.'
            : hipotesis == opcionesHipotesisDegradacion[2]
                ? '¡Tu hipótesis era correcta! El vidrio tarda unos 4 000 años. Por eso hay que reciclarlo y reutilizarlo.'
                : 'Tu hipótesis no se cumplió: el vidrio tarda unos 4 000 años. ¡Los resultados del experimento nos corrigen!';
    return Escenario(
      velo: 0.1,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Laboratorio', '¿Cuánto tarda en degradarse?', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 130, anchoGlobo: 228, altoGlobo: 186, tamLetra: 13.5, globoArriba: true)),
        if (hipotesis == null)
          Positioned(
            left: 250,
            top: 90,
            width: 520,
            child: Column(children: [
              const Text('🧪 Hipótesis: ¿cuál tarda más en degradarse?', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
              const SizedBox(height: 10),
              for (final o in opcionesHipotesisDegradacion)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: BotonJuego(texto: o, color: widget.color, onTap: () => setState(() => hipotesis = o)),
                ),
            ]),
          )
        else ...[
          Positioned(
            left: 240,
            top: 60,
            width: 614,
            height: 250,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CustomPaint(painter: _PintorEntierro(anios), size: Size.infinite),
            ),
          ),
          Positioned(
            left: 240,
            top: 318,
            width: 614,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Row(children: [
                const Text('⏳', style: TextStyle(fontSize: 20)),
                Expanded(child: Parpadeo(activo: t < 0.99, child: Slider(value: t, onChanged: (v) => setState(() => t = v), activeColor: widget.color))),
                SizedBox(width: 92, child: Text(formatoAnios(anios), style: const TextStyle(fontWeight: FontWeight.w900))),
              ]),
            ),
          ),
        ],
        if (!listo && hipotesis != null)
          Positioned(
              left: 250,
              top: 428,
              child: IndicacionControl(accion: AccionControl.arrastrar, extra: 'el tiempo hasta el final.', color: widget.color, tam: 12.5)),
        if (listo)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: hipotesis == opcionesHipotesisDegradacion[2] ? 3 : 2,
                titulo: '¡Experimento terminado!',
                mensaje:
                    'Los materiales naturales se degradan pronto; el plástico, el aluminio y el vidrio duran cientos o miles de años. ¡Reduce, reutiliza y recicla!',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorEntierro extends CustomPainter {
  _PintorEntierro(this.anios);
  final double anios;
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    c.drawRect(Rect.fromLTWH(0, 0, w, h * 0.25), Paint()..color = const Color(0xFF81D4FA));
    c.drawRect(Rect.fromLTWH(0, h * 0.25, w, h * 0.75), Paint()..color = const Color(0xFF795548));
    for (var i = 0; i < 40; i++) {
      c.drawCircle(Offset((i * 73) % w, h * 0.3 + (i * 37) % (h * 0.65)), 2.5, Paint()..color = const Color(0xFF5D4037));
    }
    final paso = w / tiemposDegradacion.length;
    for (var i = 0; i < tiemposDegradacion.length; i++) {
      final (nombre, emoji, total) = tiemposDegradacion[i];
      final x = paso * (i + 0.5);
      final resta = (1 - anios / total).clamp(0.0, 1.0);
      if (resta > 0) {
        c.saveLayer(Rect.fromLTWH(x - 40, h * 0.3, 80, h * 0.4), Paint()..color = Colors.white.withValues(alpha: 0.25 + 0.75 * resta));
        dibujarEmoji(c, emoji, Offset(x, h * 0.5), 26 + 18 * resta);
        c.restore();
      } else {
        textoEn(c, '✓', Offset(x, h * 0.5), tam: 22, color: Colors.white);
      }
      textoEn(c, nombre, Offset(x, h * 0.78), tam: 10, color: Colors.white);
      textoEn(c, total < 1 ? '~1 mes' : '~${total.round()} a', Offset(x, h * 0.9),
          tam: 10.5, color: Colors.white, fondo: resta > 0 ? const Color(0xAAC62828) : const Color(0xAA2E7D32));
    }
    dibujarEmoji(c, '🌱', Offset(w * 0.05, h * 0.2), 22);
  }

  @override
  bool shouldRepaint(_PintorEntierro old) => old.anios != anios;
}
