import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/temas/motor.dart' show Emoji, dibujarEmoji;
import '../biology/temas/t4_plantas.dart' show encabezadoT4;
import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../ciencia/control_dispositivo.dart';
import '../ciencia/visor_3d.dart';

/// Química · Tema 1 · Misión 4: los materiales como aporte de la ciencia y la
/// tecnología, los efectos de su mal uso y el reto final de la casa 3D.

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

// ===========================================================================
// Reto final: construye tu casa 3D
// ===========================================================================

const propDureza = 'Dureza';
const propFlexible = 'Flexibilidad';
const propPermeable = 'Permeabilidad';
const propImpermeable = 'Impermeabilidad';
const propiedadesCasa = [propDureza, propFlexible, propPermeable, propImpermeable];

class MaterialCasa {
  const MaterialCasa(this.nombre, this.emoji, this.color, this.propiedad, this.eco, this.nota);
  final String nombre, emoji;
  final Color color;
  final String propiedad;

  /// 1 = cuida el ambiente · 0 = neutral · -1 = contamina o es poco ético.
  final int eco;
  final String nota;
}

class ParteCasa {
  const ParteCasa(this.id, this.nombre, this.emoji, this.necesita, this.opciones);
  final String id, nombre, emoji, necesita;
  final List<MaterialCasa> opciones;
}

const partesCasa = [
  ParteCasa('paredes', 'Paredes', '🧱', 'deben ser resistentes y no rayarse ni romperse', [
    MaterialCasa('Adobe', '🟫', Color(0xFFBF8B5E), propDureza, 1, 'Barro y paja secados al sol: no necesita hornos ni combustible.'),
    MaterialCasa('Ladrillo', '🧱', Color(0xFFC0583A), propDureza, 0, 'Muy duradero, pero se cuece en hornos que sueltan humo.'),
    MaterialCasa('Bloque de concreto', '⬜', Color(0xFF9E9E9E), propDureza, -1, 'Fabricar cemento libera mucho dióxido de carbono.'),
  ]),
  ParteCasa('techo', 'Techo', '🏠', 'no debe dejar pasar la lluvia', [
    MaterialCasa('Teja de barro', '🟧', Color(0xFFD84315), propImpermeable, 1, 'Material natural que dura muchos años y se reutiliza.'),
    MaterialCasa('Lámina reciclada', '🔲', Color(0xFF78909C), propImpermeable, 1, 'Hecha con plástico y aluminio reciclados.'),
    MaterialCasa('Lámina de asbesto', '⚠️', Color(0xFFBDBDBD), propImpermeable, -1, 'Su polvo daña los pulmones: usarlo es poco ético.'),
  ]),
  ParteCasa('ventanas', 'Ventanas', '🪟', 'deben dejar pasar la luz pero no el agua ni el aire', [
    MaterialCasa('Vidrio reciclado', '♻️', Color(0xFF80DEEA), propImpermeable, 1, 'Reciclar vidrio ahorra arena y energía.'),
    MaterialCasa('Vidrio nuevo', '🪟', Color(0xFFB2EBF2), propImpermeable, 0, 'Se funde arena a más de 1 500 °C.'),
    MaterialCasa('Plástico desechable', '🛍️', Color(0xFFE1F5FE), propImpermeable, -1, 'Se rompe pronto y termina como basura.'),
  ]),
  ParteCasa('puerta', 'Puerta', '🚪', 'debe ser resistente a los golpes', [
    MaterialCasa('Madera certificada', '🪵', Color(0xFF8D6E63), propDureza, 1, 'Viene de bosques que se reforestan.'),
    MaterialCasa('Metal reciclado', '🔩', Color(0xFF607D8B), propDureza, 1, 'El acero se puede reciclar muchas veces.'),
    MaterialCasa('Madera de tala ilegal', '🪓', Color(0xFF5D4037), propDureza, -1, 'Uso poco ético: destruye bosques y hábitats.'),
  ]),
  ParteCasa('tuberia', 'Tubería', '🚰', 'debe llevar el agua sin que se salga', [
    MaterialCasa('Cobre reciclado', '🟠', Color(0xFFE67E22), propImpermeable, 1, 'Dura décadas y se recicla.'),
    MaterialCasa('Tubo de PVC', '⚪', Color(0xFFECEFF1), propImpermeable, 0, 'Durable, pero es un plástico difícil de reciclar.'),
    MaterialCasa('Barro sin cocer', '🏺', Color(0xFFA1887F), propPermeable, -1, '¡Es permeable! El agua se fuga y se desperdicia.'),
  ]),
  ParteCasa('cortinas', 'Cortinas y hamaca', '🧺', 'deben doblarse y moverse sin romperse', [
    MaterialCasa('Algodón orgánico', '☁️', Color(0xFFFFF59D), propFlexible, 1, 'Fibra natural cultivada sin pesticidas.'),
    MaterialCasa('Henequén', '🌵', Color(0xFFD4C08A), propFlexible, 1, 'Fibra natural mexicana que se degrada pronto.'),
    MaterialCasa('Tela sintética', '🧵', Color(0xFFCE93D8), propFlexible, -1, 'Al lavarse suelta microplásticos al agua.'),
  ]),
  ParteCasa('patio', 'Piso del patio', '🌿', 'debe dejar que la lluvia se filtre al suelo', [
    MaterialCasa('Adoquín permeable', '🔳', Color(0xFFA1887F), propPermeable, 1, 'El agua de lluvia se filtra y recarga el suelo.'),
    MaterialCasa('Pasto y grava', '🌱', Color(0xFF66BB6A), propPermeable, 1, 'Deja pasar el agua y refresca la casa.'),
    MaterialCasa('Concreto liso', '⬛', Color(0xFF757575), propImpermeable, -1, 'El agua no se filtra: hay encharcamientos e inundaciones.'),
  ]),
];

class CasaMateriales3D extends StatefulWidget {
  const CasaMateriales3D({super.key, required this.actividad, this.color = const Color(0xFF6D4C41)});
  final String actividad;
  final Color color;
  @override
  State<CasaMateriales3D> createState() => CasaMateriales3DState();
}

class CasaMateriales3DState extends State<CasaMateriales3D> {
  int parte = 0;

  /// Material elegido para cada parte.
  final elegidos = <String, MaterialCasa>{};

  /// Material elegido que espera la pregunta de su propiedad.
  MaterialCasa? pendiente;
  int aciertos = 0;
  String? retro;
  bool verAnalisis = false;

  bool get terminado => elegidos.length == partesCasa.length;
  int get cuida => elegidos.values.where((m) => m.eco > 0).length;
  int get contamina => elegidos.values.where((m) => m.eco < 0).length;

  void elegir(int i) {
    if (terminado || pendiente != null) return;
    HapticFeedback.selectionClick();
    setState(() {
      pendiente = partesCasa[parte].opciones[i];
      retro = null;
    });
  }

  void responder(String propiedad) {
    final m = pendiente;
    if (m == null) return;
    final bien = propiedad == m.propiedad;
    HapticFeedback.mediumImpact();
    setState(() {
      if (bien) aciertos++;
      retro = bien ? '¡Correcto! ${m.nombre}: ${m.propiedad.toLowerCase()}.' : 'Casi: ${m.nombre} tiene ${m.propiedad.toLowerCase()}.';
      elegidos[partesCasa[parte].id] = m;
      pendiente = null;
      if (parte < partesCasa.length - 1) parte++;
    });
  }

  Escena3D escena() {
    Color col(String id, Color base) => elegidos[id]?.color ?? base;
    final caja = mallaCaja(), cil = mallaCilindro();
    return Escena3D(
      distancia: 7,
      fondo: const [Color(0xFF81D4FA), Color(0xFFE1F5FE)],
      objetos: [
        Objeto3D(
            id: 'suelo', malla: caja, color: const Color(0xFF8BC34A), posicion: const V3(0, -1.05, 0), escala: const V3(2.6, 0.05, 1.9), seleccionable: false),
        Objeto3D(id: 'patio', malla: caja, color: col('patio', const Color(0xFFCFD8DC)), posicion: const V3(0, -0.98, 1.35), escala: const V3(1.6, 0.03, 0.45)),
        Objeto3D(
            id: 'paredes', malla: caja, color: col('paredes', const Color(0xFFE0E0E0)), posicion: const V3(0, -0.35, 0), escala: const V3(1.4, 0.65, 0.85)),
        Objeto3D(
            id: 'techo_a',
            malla: caja,
            color: col('techo', const Color(0xFFE0E0E0)),
            posicion: const V3(-0.72, 0.62, 0),
            rotacion: const V3(0, 0, 0.6),
            escala: const V3(0.88, 0.06, 1.0)),
        Objeto3D(
            id: 'techo_b',
            malla: caja,
            color: col('techo', const Color(0xFFE0E0E0)),
            posicion: const V3(0.72, 0.62, 0),
            rotacion: const V3(0, 0, -0.6),
            escala: const V3(0.88, 0.06, 1.0)),
        Objeto3D(
            id: 'puerta', malla: caja, color: col('puerta', const Color(0xFFBDBDBD)), posicion: const V3(0, -0.55, 0.87), escala: const V3(0.25, 0.45, 0.03)),
        Objeto3D(
            id: 'ventana_a',
            malla: caja,
            color: col('ventanas', const Color(0xFFEEEEEE)),
            posicion: const V3(-0.8, -0.2, 0.87),
            escala: const V3(0.25, 0.2, 0.03)),
        Objeto3D(
            id: 'ventana_b',
            malla: caja,
            color: col('ventanas', const Color(0xFFEEEEEE)),
            posicion: const V3(0.8, -0.2, 0.87),
            escala: const V3(0.25, 0.2, 0.03)),
        Objeto3D(
            id: 'cortina_a',
            malla: caja,
            color: col('cortinas', const Color(0xFFEEEEEE)),
            posicion: const V3(-0.95, -0.2, 0.9),
            escala: const V3(0.07, 0.22, 0.02)),
        Objeto3D(
            id: 'cortina_b',
            malla: caja,
            color: col('cortinas', const Color(0xFFEEEEEE)),
            posicion: const V3(0.65, -0.2, 0.9),
            escala: const V3(0.07, 0.22, 0.02)),
        Objeto3D(
            id: 'tuberia', malla: cil, color: col('tuberia', const Color(0xFFBDBDBD)), posicion: const V3(1.5, -0.4, 0.4), escala: const V3(0.07, 0.62, 0.07)),
      ],
    );
  }

  Map<String, double> opacidades() {
    double o(String parteId) => elegidos.containsKey(parteId) ? 1 : 0.25;
    return {
      'patio': o('patio'),
      'paredes': o('paredes'),
      'techo_a': o('techo'),
      'techo_b': o('techo'),
      'puerta': o('puerta'),
      'ventana_a': o('ventanas'),
      'ventana_b': o('ventanas'),
      'cortina_a': o('cortinas'),
      'cortina_b': o('cortinas'),
      'tuberia': o('tuberia'),
    };
  }

  @override
  Widget build(BuildContext context) {
    final p = partesCasa[parte];
    final texto = verAnalisis
        ? (contamina == 0
            ? '¡Tu casa cuida el medio ambiente! Elegiste materiales con las propiedades correctas y de origen responsable.'
            : 'Tu casa funciona, pero $contamina material${contamina == 1 ? '' : 'es'} puede${contamina == 1 ? '' : 'n'} contaminar o dañar la salud. Mira el análisis.')
        : terminado
            ? '¡Casa terminada! Gira el modelo 3D y luego mira el análisis ambiental.'
            : pendiente != null
                ? '¿Qué propiedad tiene ${pendiente!.nombre.toLowerCase()} que lo hace útil para ${p.nombre.toLowerCase()}?'
                : '${retro == null ? '' : '$retro '}Ahora: ${p.nombre}. Recuerda que ${p.necesita}. Elige un material.';
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        encabezadoT4('Reto final', 'Construye tu casa 3D', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 120, anchoGlobo: 228, altoGlobo: 176, tamLetra: 13.5, globoArriba: true)),
        Positioned(
          left: 240,
          top: 60,
          width: 360,
          height: 330,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Visor3D(
              escena: escena(),
              opacidad: opacidades(),
              yaw: 0.6,
              pitch: -0.35,
              etiquetas: {
                for (final pc in partesCasa)
                  if (elegidos[pc.id] != null)
                    (pc.id == 'techo'
                        ? 'techo_a'
                        : pc.id == 'ventanas'
                            ? 'ventana_a'
                            : pc.id == 'cortinas'
                                ? 'cortina_a'
                                : pc.id): elegidos[pc.id]!.nombre
              },
              ayuda: 'Arrastra para girar tu casa',
            ),
          ),
        ),
        Positioned(left: 608, top: 60, width: 246, height: 330, child: _panel()),
        Positioned(
          left: 240,
          top: 398,
          width: 360,
          child: Row(children: [
            for (var i = 0; i < partesCasa.length; i++)
              Expanded(
                child: Tooltip(
                  message: partesCasa[i].nombre,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: elegidos.containsKey(partesCasa[i].id) ? ColoresJuego.correcto : (i == parte && !terminado ? Colors.amber : Colors.white70),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(child: Text(partesCasa[i].emoji, style: const TextStyle(fontSize: 16))),
                  ),
                ),
              ),
          ]),
        ),
        if (!terminado)
          Positioned(
            left: 250,
            top: 440,
            child: IndicacionControl(
                accion: AccionControl.tocar,
                extra: pendiente == null ? 'un material para ${p.nombre.toLowerCase()}.' : 'la propiedad correcta.',
                color: widget.color,
                tam: 12.5),
          ),
        if (terminado && verAnalisis)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: (aciertos >= 6 && contamina == 0)
                    ? 3
                    : aciertos >= 4
                        ? 2
                        : 1,
                titulo: contamina == 0 ? '¡Casa sustentable!' : '¡Casa construida!',
                mensaje: 'Acertaste $aciertos de ${partesCasa.length} propiedades. $cuida materiales cuidan el ambiente y $contamina pueden contaminar.',
              ),
            ),
          ),
      ],
    );
  }

  Widget _panel() {
    final deco = BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: widget.color, width: 3));
    if (terminado) {
      if (!verAnalisis) {
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: deco,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('🏡', style: TextStyle(fontSize: 54)),
            Text('Propiedades correctas: $aciertos/${partesCasa.length}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
            const SizedBox(height: 12),
            Parpadeo(
                activo: true,
                child: BotonJuego(
                    texto: 'Análisis ambiental', icono: Icons.eco_rounded, color: ColoresJuego.correcto, onTap: () => setState(() => verAnalisis = true))),
          ]),
        );
      }
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: deco,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('🌎 Análisis ambiental', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: widget.color)),
          Text('🌱 Cuida: $cuida   ⚠️ Contamina: $contamina', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
          const Divider(height: 8),
          Expanded(
            child: ListView(padding: EdgeInsets.zero, children: [
              for (final pc in partesCasa)
                if (elegidos[pc.id] case final m?)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text.rich(
                      TextSpan(children: [
                        TextSpan(
                            text: '${m.eco > 0 ? '🌱' : m.eco < 0 ? '⚠️' : '➖'} ${pc.nombre}: ${m.nombre}. ',
                            style: const TextStyle(fontWeight: FontWeight.w900)),
                        TextSpan(text: m.nota),
                      ]),
                      style: const TextStyle(fontSize: 11.5),
                    ),
                  ),
            ]),
          ),
        ]),
      );
    }
    final p = partesCasa[parte];
    final m = pendiente;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: deco,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('${p.emoji} ${p.nombre}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: widget.color)),
        Text('Necesita: ${p.necesita}.', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
        const Divider(height: 10),
        if (m == null)
          for (var i = 0; i < p.opciones.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Rebote(
                onTap: () => elegir(i),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: aclarar(p.opciones[i].color, 0.6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: p.opciones[i].color, width: 2)),
                  child: Row(children: [
                    Emoji(p.opciones[i].emoji, tam: 22),
                    const SizedBox(width: 6),
                    Expanded(child: Text(p.opciones[i].nombre, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13))),
                  ]),
                ),
              ),
            )
        else ...[
          Text('Elegiste: ${m.emoji} ${m.nombre}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
          const SizedBox(height: 4),
          const Text('¿Qué propiedad tiene?', style: TextStyle(fontSize: 12.5)),
          const SizedBox(height: 4),
          for (final prop in propiedadesCasa)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: BotonJuego(texto: prop, color: widget.color, onTap: () => responder(prop)),
            ),
        ],
      ]),
    );
  }
}
