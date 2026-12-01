import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji, dibujarEmoji;

/// Tema 3 · Misión 3: “Elige tu aventura: cuida a Nutri”.
/// Un día completo con una mascota virtual. En cada momento del día el
/// alumno decide qué hace Nutri; sus barras (energía, hidratación, higiene,
/// descanso y alegría) y su cara cambian según los hábitos elegidos.
/// Además, Nutri reacciona cuando la tocan.

enum Necesidad {
  energia('Energía', Icons.bolt_rounded, Color(0xFFFFA726)),
  agua('Hidratación', Icons.water_drop_rounded, Color(0xFF29B6F6)),
  higiene('Higiene', Icons.clean_hands_rounded, Color(0xFF26A69A)),
  descanso('Descanso', Icons.bedtime_rounded, Color(0xFF7E57C2)),
  alegria('Alegría', Icons.sentiment_very_satisfied_rounded, Color(0xFFEC407A));

  const Necesidad(this.nombre, this.icono, this.color);
  final String nombre;
  final IconData icono;
  final Color color;
}

class OpcionDia {
  const OpcionDia(this.texto, this.emoji, this.saludable, this.consecuencia, this.efectos, this.accion);
  final String texto, emoji, consecuencia;
  final bool saludable;
  final Map<Necesidad, int> efectos;

  /// Animación de Nutri: comer, beber, bañarse, dormir, jugar, pantalla.
  final String accion;
}

class MomentoDia {
  const MomentoDia(this.nombre, this.pregunta, this.cielo, this.opciones);
  final String nombre, pregunta;
  final Color cielo;
  final List<OpcionDia> opciones;
}

const momentosDia = [
  MomentoDia('7:00 · Despertar', 'Nutri acaba de despertar. ¿Qué hace primero?', Color(0xFFFFE0B2), [
    OpcionDia('Lavarse la cara y los dientes', '🪥', true, '¡Fresco y limpio para empezar el día!', {Necesidad.higiene: 30, Necesidad.alegria: 5}, 'banar'),
    OpcionDia('Quedarse en la cama con el celular', '📱', false, 'Se le hizo tarde y salió corriendo sin arreglarse.',
        {Necesidad.higiene: -15, Necesidad.descanso: -5}, 'pantalla'),
    OpcionDia('Tomar un vaso de agua', '💧', true, 'El agua despierta a su cuerpo después de dormir.', {Necesidad.agua: 25}, 'beber'),
  ]),
  MomentoDia('8:00 · Desayuno', '¿Qué desayuna Nutri?', Color(0xFFFFF59D), [
    OpcionDia('Huevo con frijoles, tortilla y fruta', '🍳', true, '¡Desayuno completo! Tiene energía para toda la mañana.',
        {Necesidad.energia: 35, Necesidad.alegria: 5}, 'comer'),
    OpcionDia('Nada, no tiene hambre', '🚫', false, 'A media mañana se siente débil y no pone atención.', {Necesidad.energia: -25}, 'triste'),
    OpcionDia('Pan dulce con refresco', '🥤', false, 'Mucha azúcar: energía que se acaba rapidísimo.', {Necesidad.energia: 5, Necesidad.agua: -5}, 'comer'),
  ]),
  MomentoDia('11:00 · Recreo', '¡Es hora del recreo! ¿Qué hace Nutri?', Color(0xFFB3E5FC), [
    OpcionDia('Jugar fútbol con sus amigos', '⚽', true, '¡Se mueve, se divierte y su corazón se fortalece!',
        {Necesidad.alegria: 25, Necesidad.energia: -10, Necesidad.agua: -10}, 'jugar'),
    OpcionDia('Comer papitas sentado', '🍟', false, 'Mucha sal y grasa, y nada de movimiento.', {Necesidad.alegria: 5, Necesidad.agua: -10}, 'comer'),
    OpcionDia('Comer fruta y tomar agua', '🍎', true, 'Un refrigerio nutritivo que lo hidrata.', {Necesidad.energia: 15, Necesidad.agua: 20}, 'comer'),
  ]),
  MomentoDia('14:00 · Comida', 'Antes de comer, Nutri llega de la calle. ¿Qué hace?', Color(0xFFFFCCBC), [
    OpcionDia('Lavarse las manos y comer sopa, arroz y frijoles', '🧼', true, '¡Manos limpias y plato equilibrado!',
        {Necesidad.higiene: 20, Necesidad.energia: 25}, 'banar'),
    OpcionDia('Comer sin lavarse las manos', '🦠', false, 'Los microbios de sus manos llegaron a su comida.', {Necesidad.higiene: -25, Necesidad.energia: 15},
        'comer'),
    OpcionDia('Comer frente a la tele muy rápido', '📺', false, 'Comió de más sin darse cuenta.', {Necesidad.energia: 10, Necesidad.alegria: -5}, 'pantalla'),
  ]),
  MomentoDia('17:00 · Tarde', 'Terminó la tarea. ¿Qué hace Nutri?', Color(0xFFC5E1A5), [
    OpcionDia('Salir a andar en bici', '🚲', true, '¡Una hora de ejercicio al día lo mantiene fuerte!',
        {Necesidad.alegria: 25, Necesidad.agua: -10, Necesidad.energia: -10}, 'jugar'),
    OpcionDia('Videojuegos toda la tarde', '🎮', false, 'Muchas horas sentado: sus músculos se aburren.', {Necesidad.alegria: 5, Necesidad.descanso: -10},
        'pantalla'),
    OpcionDia('Tomar agua de jamaica sin azúcar', '🥤', true, 'Se hidrata después de la tarea.', {Necesidad.agua: 20}, 'beber'),
  ]),
  MomentoDia('21:00 · Noche', 'Ya es de noche. ¿Qué hace Nutri?', Color(0xFF9FA8DA), [
    OpcionDia('Bañarse, cenar ligero y dormir temprano', '🛌', true, '¡Dormirá de 9 a 11 horas y crecerá sano!',
        {Necesidad.descanso: 40, Necesidad.higiene: 15}, 'dormir'),
    OpcionDia(
        'Ver videos hasta la medianoche', '📱', false, 'Mañana estará cansado y de mal humor.', {Necesidad.descanso: -30, Necesidad.alegria: -5}, 'pantalla'),
    OpcionDia(
        'Cenar galletas y refresco', '🍪', false, 'El azúcar en la noche no lo deja dormir bien.', {Necesidad.descanso: -15, Necesidad.energia: 5}, 'comer'),
  ]),
];

class AventuraCuidado extends StatefulWidget {
  const AventuraCuidado({super.key, required this.actividad, this.color = const Color(0xFF1E88E5)});
  final String actividad;
  final Color color;
  @override
  State<AventuraCuidado> createState() => AventuraCuidadoState();
}

class AventuraCuidadoState extends State<AventuraCuidado> with SingleTickerProviderStateMixin {
  int momento = 0;
  int? elegida;
  int saludables = 0;
  final necesidades = {for (final n in Necesidad.values) n: 50};
  late final AnimationController _reaccion = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
  String _accion = 'quieto';
  String? _dicho;

  bool get terminado => momento >= momentosDia.length;
  int get promedio => (necesidades.values.reduce((a, b) => a + b) / necesidades.length).round();

  @override
  void dispose() {
    _reaccion.dispose();
    super.dispose();
  }

  void elegir(int i) {
    if (elegida != null || terminado) return;
    final o = momentosDia[momento].opciones[i];
    HapticFeedback.lightImpact();
    setState(() {
      elegida = i;
      if (o.saludable) saludables++;
      for (final e in o.efectos.entries) {
        necesidades[e.key] = (necesidades[e.key]! + e.value).clamp(0, 100);
      }
      _accion = o.accion;
      _dicho = o.saludable ? '¡Gracias!' : 'Mmm…';
    });
    _reaccion.forward(from: 0);
  }

  void siguiente() => setState(() {
        momento++;
        elegida = null;
        _accion = 'quieto';
        _dicho = null;
      });

  void _cosquillas() {
    HapticFeedback.selectionClick();
    setState(() => _dicho = ['¡Jiji!', '¡Hola!', '¡Me encanta jugar!', '¿Qué hacemos ahora?'][math.Random().nextInt(4)]);
    _reaccion.forward(from: 0);
  }

  void reiniciar() => setState(() {
        momento = 0;
        elegida = null;
        saludables = 0;
        for (final n in Necesidad.values) {
          necesidades[n] = 50;
        }
        _accion = 'quieto';
        _dicho = null;
      });

  @override
  Widget build(BuildContext context) {
    final m = terminado ? null : momentosDia[momento];
    final animo = promedio;
    final texto = terminado
        ? (saludables >= 5
            ? '¡Nutri tuvo un día muy saludable! Elegiste $saludables hábitos buenos de ${momentosDia.length}.'
            : 'Nutri eligió $saludables hábitos saludables de ${momentosDia.length}. ¡Prueba otra vez para que tenga un mejor día!')
        : (elegida == null ? m!.pregunta : m!.opciones[elegida!].consecuencia);
    return Escenario(
      velo: 0.05,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        Positioned(
          left: 64,
          top: 10,
          right: 8,
          child: Row(children: [
            const EtiquetaSeccion('Elige tu aventura'),
            const SizedBox(width: 10),
            Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo('Un día con Nutri', tam: 22, color: oscurecer(widget.color, 0.05)))),
          ]),
        ),
        // Cuarto de Nutri
        Positioned(
          left: 8,
          top: 58,
          width: 420,
          height: 414,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Reloj(
              builder: (_, t) => GestureDetector(
                onTap: _cosquillas,
                child: CustomPaint(
                  painter: _PintorNutri(
                      t, m?.cielo ?? const Color(0xFFFFF9C4), _accion, _reaccion.value, animo, elegida == null ? null : m?.opciones[elegida!].emoji),
                  child: Stack(children: [
                    Positioned(
                      left: 10,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(12)),
                        child: Text(m?.nombre ?? '¡Fin del día!', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                      ),
                    ),
                    if (_dicho != null)
                      Positioned(
                        right: 40,
                        top: 90,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration:
                              BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: widget.color, width: 2)),
                          child: Text(_dicho!, style: const TextStyle(fontWeight: FontWeight.w900)),
                        ),
                      ),
                    Positioned(
                      left: 8,
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.92), borderRadius: BorderRadius.circular(14)),
                        child: Wrap(spacing: 6, runSpacing: 2, children: [for (final n in Necesidad.values) _barra(n)]),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
        // Decisiones
        Positioned(
          left: 438,
          top: 58,
          width: 416,
          height: 414,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: widget.color, width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(texto, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, height: 1.25)),
              const SizedBox(height: 8),
              if (!terminado)
                for (var i = 0; i < m!.opciones.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Parpadeo(
                      activo: elegida == null,
                      periodo: const Duration(milliseconds: 1500),
                      child: Rebote(
                        onTap: elegida == null ? () => elegir(i) : null,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: elegida == i
                                ? (m.opciones[i].saludable ? const Color(0xFFC8E6C9) : const Color(0xFFFFCDD2))
                                : (elegida == null ? const Color(0xFFE3F2FD) : const Color(0xFFF5F5F5)),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: elegida == i ? (m.opciones[i].saludable ? ColoresJuego.correcto : ColoresJuego.incorrecto) : widget.color, width: 2),
                          ),
                          child: Row(children: [
                            Emoji(m.opciones[i].emoji, tam: 30),
                            const SizedBox(width: 8),
                            Expanded(child: Text(m.opciones[i].texto, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800))),
                            if (elegida == i)
                              Icon(m.opciones[i].saludable ? Icons.thumb_up_rounded : Icons.thumb_down_rounded,
                                  color: m.opciones[i].saludable ? ColoresJuego.correcto : ColoresJuego.incorrecto),
                          ]),
                        ),
                      ),
                    ),
                  ),
              if (terminado) ...[
                Text('Hábitos saludables: $saludables de ${momentosDia.length}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                TextButton.icon(onPressed: reiniciar, icon: const Icon(Icons.replay_rounded), label: const Text('Vivir otro día con Nutri')),
              ],
              const Spacer(),
              if (!terminado && elegida == null)
                IndicacionControl(accion: AccionControl.tocar, extra: 'lo que hará Nutri. También puedes tocar a Nutri.', color: widget.color, tam: 12),
              if (!terminado && elegida != null)
                Align(
                    alignment: Alignment.centerRight,
                    child: BotonJuego(texto: 'Siguiente momento', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: siguiente)),
            ]),
          ),
        ),
        if (terminado && saludables >= 4)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: saludables >= 6 ? 3 : (saludables >= 5 ? 2 : 1),
                titulo: '¡Cuidaste a Nutri!',
                mensaje: 'Desayunar, tomar agua, moverse, lavarse las manos y dormir bien son hábitos que te mantienen sano.',
              ),
            ),
          ),
      ],
    );
  }

  Widget _barra(Necesidad n) {
    final v = necesidades[n]!;
    return SizedBox(
      width: 186,
      child: Row(children: [
        Icon(n.icono, size: 15, color: n.color),
        const SizedBox(width: 3),
        SizedBox(width: 68, child: Text(n.nombre, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
                value: v / 100, minHeight: 9, color: v < 30 ? const Color(0xFFE53935) : n.color, backgroundColor: const Color(0xFFEEEEEE)),
          ),
        ),
      ]),
    );
  }
}

/// Nutri: una criatura redonda y original con antenas.
class _PintorNutri extends CustomPainter {
  _PintorNutri(this.t, this.cielo, this.accion, this.reaccion, this.animo, this.objeto);
  final double t, reaccion;
  final Color cielo;
  final String accion;
  final int animo;
  final String? objeto;

  @override
  void paint(Canvas c, Size s) {
    // Cuarto: pared, ventana y piso
    c.drawRect(Offset.zero & s, Paint()..color = cielo);
    c.drawRect(Rect.fromLTWH(0, s.height * 0.62, s.width, s.height * 0.38), Paint()..color = const Color(0xFFD7CCC8));
    final ventana = Rect.fromLTWH(s.width * 0.62, s.height * 0.08, s.width * 0.3, s.height * 0.22);
    c.drawRRect(RRect.fromRectAndRadius(ventana, const Radius.circular(8)),
        Paint()..color = cielo == const Color(0xFF9FA8DA) ? const Color(0xFF1A237E) : const Color(0xFF81D4FA));
    c.drawLine(
        ventana.topCenter,
        ventana.bottomCenter,
        Paint()
          ..color = Colors.white
          ..strokeWidth = 4);
    final dormir = accion == 'dormir';
    // Nutri
    final saltar = accion == 'jugar' ? (math.sin(t * 8)).abs() * 30 : 0.0;
    final rebote = math.sin(reaccion * math.pi) * 12;
    final centro = Offset(s.width * 0.45, s.height * 0.5 - saltar - rebote);
    final r = s.width * 0.18 * (1 + 0.02 * math.sin(t * 2));
    final feliz = animo >= 50;
    final color = feliz ? const Color(0xFF7CB342) : const Color(0xFFAED581);
    // Sombra
    c.drawOval(Rect.fromCenter(center: Offset(centro.dx, s.height * 0.68), width: r * 1.6, height: r * 0.3), Paint()..color = const Color(0x33000000));
    // Antenas
    for (final lado in [-1.0, 1.0]) {
      final base = centro + Offset(lado * r * 0.4, -r * 0.85);
      final punta = base + Offset(lado * r * 0.3, -r * 0.5 + math.sin(t * 4 + lado) * 4);
      c.drawLine(
          base,
          punta,
          Paint()
            ..color = color
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round);
      c.drawCircle(punta, 7, Paint()..color = const Color(0xFFFFEB3B));
    }
    c.drawCircle(centro, r, Paint()..color = color);
    c.drawCircle(centro + Offset(-r * 0.3, -r * 0.35), r * 0.2, Paint()..color = Colors.white.withValues(alpha: 0.3));
    // Cara
    final ojos = Paint()..color = const Color(0xFF263238);
    if (dormir) {
      for (final dx in [-0.35, 0.35]) {
        c.drawArc(
            Rect.fromCenter(center: centro + Offset(r * dx, -r * 0.1), width: r * 0.3, height: r * 0.2),
            0,
            math.pi,
            false,
            Paint()
              ..color = const Color(0xFF263238)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3);
      }
      textoEn(c, 'z z z', centro + Offset(r * 1.1, -r * 1.0 - (t * 10) % 12), tam: 16, color: const Color(0xFF5C6BC0));
    } else {
      final parpadeo = (t % 4) < 0.15;
      for (final dx in [-0.35, 0.35]) {
        if (parpadeo) {
          c.drawLine(
              centro + Offset(r * dx - 6, -r * 0.1),
              centro + Offset(r * dx + 6, -r * 0.1),
              Paint()
                ..color = const Color(0xFF263238)
                ..strokeWidth = 3);
        } else {
          c.drawCircle(centro + Offset(r * dx, -r * 0.1), r * 0.12, ojos);
          c.drawCircle(centro + Offset(r * dx + 2, -r * 0.14), r * 0.04, Paint()..color = Colors.white);
        }
      }
    }
    final boca = Rect.fromCenter(center: centro + Offset(0, r * 0.3), width: r * 0.6, height: r * 0.35);
    if (accion == 'comer' || accion == 'beber') {
      c.drawOval(Rect.fromCenter(center: boca.center, width: r * 0.3, height: r * (0.15 + 0.15 * (math.sin(t * 12)).abs())), ojos);
    } else if (feliz) {
      c.drawArc(
          boca,
          0.2,
          math.pi - 0.4,
          false,
          Paint()
            ..color = const Color(0xFF263238)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round);
    } else {
      c.drawArc(
          boca.shift(Offset(0, r * 0.15)),
          math.pi + 0.3,
          math.pi - 0.6,
          false,
          Paint()
            ..color = const Color(0xFF263238)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..strokeCap = StrokeCap.round);
    }
    // Cachetes
    for (final dx in [-0.6, 0.6]) {
      c.drawCircle(centro + Offset(r * dx, r * 0.2), r * 0.1, Paint()..color = const Color(0x66FF8A80));
    }
    // Efectos de la acción
    switch (accion) {
      case 'banar':
        for (var i = 0; i < 8; i++) {
          final k = (t * 0.5 + i / 8) % 1;
          c.drawCircle(centro + Offset(math.cos(i * 0.8) * r * 1.2, r * 0.8 - k * r * 2), 6 + (i % 3) * 2.0, Paint()..color = const Color(0x8881D4FA));
        }
      case 'pantalla':
        c.drawRRect(
            RRect.fromRectAndRadius(Rect.fromCenter(center: centro + Offset(r * 1.1, r * 0.3), width: r * 0.5, height: r * 0.8), const Radius.circular(6)),
            Paint()..color = const Color(0xFF37474F));
        c.drawRect(Rect.fromCenter(center: centro + Offset(r * 1.1, r * 0.3), width: r * 0.4, height: r * 0.6),
            Paint()..color = Color.lerp(const Color(0xFF4FC3F7), const Color(0xFFE040FB), (math.sin(t * 6) + 1) / 2)!);
      case 'triste':
        c.drawCircle(centro + Offset(r * 0.45, r * 0.05 + (t * 30) % 20), 4, Paint()..color = const Color(0xFF4FC3F7));
      default:
        break;
    }
    if (objeto != null && accion != 'dormir') dibujarEmoji(c, objeto!, centro + Offset(-r * 1.25, r * 0.4), r * 0.6);
  }

  @override
  bool shouldRepaint(_PintorNutri old) => true;
}

// ===========================================================================
// Fase de mini misión: verdadero o falso con imagen
// ===========================================================================

class AfirmacionVF {
  const AfirmacionVF(this.texto, this.verdadero, this.explicacion, this.emojis);
  final String texto, explicacion;
  final bool verdadero;

  /// Imagen de la pregunta (uno o varios emojis grandes que se animan).
  final String emojis;
}

class FaseVerdaderoFalso extends StatefulWidget {
  const FaseVerdaderoFalso({super.key, required this.afirmaciones, required this.onCompleto, required this.color});
  final List<AfirmacionVF> afirmaciones;
  final ValueChanged<int> onCompleto;
  final Color color;
  @override
  State<FaseVerdaderoFalso> createState() => FaseVerdaderoFalsoState();
}

class FaseVerdaderoFalsoState extends State<FaseVerdaderoFalso> {
  int i = 0, errores = 0;
  bool? respuesta;

  void responder(bool v) {
    if (respuesta != null) return;
    final ok = v == widget.afirmaciones[i].verdadero;
    HapticFeedback.selectionClick();
    setState(() {
      respuesta = v;
      if (!ok) errores++;
    });
  }

  void siguiente() {
    if (i == widget.afirmaciones.length - 1) {
      widget.onCompleto(errores);
      return;
    }
    setState(() {
      i++;
      respuesta = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.afirmaciones[i];
    final ok = respuesta != null && respuesta == a.verdadero;
    Widget boton(bool v) {
      final elegido = respuesta == v;
      final color = v ? const Color(0xFF43A047) : const Color(0xFFE53935);
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Parpadeo(
            activo: respuesta == null,
            periodo: const Duration(milliseconds: 1400),
            child: Rebote(
              onTap: respuesta == null ? () => responder(v) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: elegido ? color : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: color, width: 3),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(v ? Icons.check_circle_rounded : Icons.cancel_rounded, color: elegido ? Colors.white : color, size: 30),
                  const SizedBox(width: 8),
                  Text(v ? 'Verdadero' : 'Falso', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: elegido ? Colors.white : color)),
                ]),
              ),
            ),
          ),
        ),
      );
    }

    return Positioned(
      left: 244,
      top: 60,
      width: 610,
      height: 410,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: widget.color, width: 4)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('${i + 1} de ${widget.afirmaciones.length}', style: TextStyle(fontWeight: FontWeight.w800, color: oscurecer(widget.color, 0.2))),
          Text(a.texto, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, height: 1.2)),
          const SizedBox(height: 6),
          // Imagen de la pregunta
          Expanded(
            child: Container(
              decoration: BoxDecoration(color: aclarar(widget.color, 0.88), borderRadius: BorderRadius.circular(18)),
              child: Center(
                child: Movimiento(
                  tipo: TipoMovimiento.flotar,
                  child: Text(a.emojis, style: const TextStyle(fontSize: 70)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(children: [boton(true), boton(false)]),
          const SizedBox(height: 6),
          if (respuesta != null)
            Row(children: [
              Expanded(
                child: Text('${ok ? '✅ ¡Correcto!' : '❌ No.'} ${a.explicacion}',
                    style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: ok ? ColoresJuego.correcto : ColoresJuego.incorrecto)),
              ),
              BotonJuego(
                texto: i == widget.afirmaciones.length - 1 ? 'Terminar' : 'Siguiente',
                icono: Icons.arrow_forward_rounded,
                color: const Color(0xFF2DB84C),
                onTap: siguiente,
              ),
            ]),
        ]),
      ),
    );
  }
}
