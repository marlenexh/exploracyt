import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/contenido.dart' show PreguntaQuiz;
import '../tema1/escenario.dart';
import '../tema1/pantalla_recorrido.dart' show BotonOpcion, EstadoOpcion;
import '../../ciencia/barajar.dart';
import 'paneles_unipluri.dart' show dibujarAmeba, dibujarBacteriaSimple;

/// Tema 2 · Misión 3, paso 3: laboratorio.
/// 1. Microscopio: elige muestras de seres unicelulares o pluricelulares,
///    observa sus diferencias y responde una pregunta por descubrimiento.
/// 2. Comprueba cómo funcionan una célula animal y una vegetal
///    fotosintética, dejando entrar sustancias y viendo qué hacen sus partes.

class _MuestraLab {
  const _MuestraLab(this.nombre, this.unicelular, this.descubrimiento, this.pregunta);
  final String nombre, descubrimiento;
  final bool unicelular;
  final PreguntaQuiz pregunta;
}

const _muestras = [
  _MuestraLab(
    'Gota de charco',
    true,
    'Cada ser que nada es UNA sola célula: amebas y paramecios. Esa célula hace todo: se mueve, come y se reproduce.',
    PreguntaQuiz(
      pregunta: '¿Cuántas células tiene cada ser que nada en la gota?',
      opciones: ['Una sola', 'Miles', 'Ninguna'],
      correcta: 0,
      explicacion: 'Son unicelulares: una sola célula hace todas las funciones.',
    ),
  ),
  _MuestraLab(
    'Yogur',
    true,
    'Se ven bacterias diminutas. Son unicelulares y estas son útiles: convierten la leche en yogur.',
    PreguntaQuiz(
      pregunta: '¿Todas las bacterias son dañinas?',
      opciones: ['No, algunas son útiles como las del yogur', 'Sí, todas enferman', 'Las bacterias no existen'],
      correcta: 0,
      explicacion: 'Hay bacterias útiles, como las del yogur y las de tu intestino.',
    ),
  ),
  _MuestraLab(
    'Hoja',
    false,
    'Muchas células iguales, unidas como ladrillos, forman un tejido. Cada una tiene su trabajo.',
    PreguntaQuiz(
      pregunta: '¿Qué forman muchas células iguales que trabajan juntas?',
      opciones: ['Un tejido', 'Una bacteria', 'Una sola célula'],
      correcta: 0,
      explicacion: 'Las células iguales que trabajan juntas forman un tejido.',
    ),
  ),
  _MuestraLab(
    'Piel',
    false,
    'Las células de la piel son planas y están muy juntas para protegerte. Solo es una parte de ti: ¡eres pluricelular!',
    PreguntaQuiz(
      pregunta: '¿En qué se diferencia una célula de tu piel de una ameba?',
      opciones: ['La de la piel solo hace un trabajo; la ameba lo hace todo', 'Son iguales', 'La ameba no es una célula'],
      correcta: 0,
      explicacion: 'En un ser pluricelular cada célula se especializa; en un unicelular, una sola célula hace todo.',
    ),
  ),
];

/// Acciones para comprobar cómo funciona cada célula.
enum AccionCelula {
  nutrientes('Permitir el ingreso de nutrientes', Icons.restaurant_rounded, 'Los nutrientes (puntos naranjas) cruzan la membrana y entran a la célula.'),
  oxigeno('Permitir el ingreso de oxígeno', Icons.air_rounded, 'El oxígeno (O₂) entra por la membrana para llegar a las mitocondrias.'),
  energia('Observar la obtención de energía', Icons.bolt_rounded,
      'Las mitocondrias usan los nutrientes y el oxígeno para producir energía que la célula puede usar.'),
  intercambio('Regular el intercambio de sustancias', Icons.swap_horiz_rounded,
      'La membrana decide qué entra y qué sale: deja salir el dióxido de carbono (CO₂) y los desechos.'),
  agua('Proporcionar agua', Icons.water_drop_rounded, 'El agua entra a la célula y llena la vacuola: la célula queda firme.'),
  luz('Proporcionar luz solar', Icons.wb_sunny_rounded, 'La luz llega a los cloroplastos, que se encienden de verde.'),
  co2('Proporcionar dióxido de carbono', Icons.cloud_rounded, 'El dióxido de carbono (CO₂) del aire entra a la célula vegetal.'),
  fotosintesis('Observar la fotosíntesis y la respiración celular', Icons.eco_rounded,
      'Con luz, agua y CO₂ los cloroplastos fabrican alimento (glucosa) y sueltan oxígeno. Las mitocondrias usan esa glucosa para obtener energía: ¡respiración celular!');

  const AccionCelula(this.texto, this.icono, this.explicacion);
  final String texto, explicacion;
  final IconData icono;

  static const animal = [nutrientes, oxigeno, energia, intercambio];
  static const vegetal = [agua, luz, co2, fotosintesis];
}

class LabUniPluri extends StatefulWidget {
  const LabUniPluri({super.key, required this.actividad, this.color = const Color(0xFF7E57C2)});
  final String actividad;
  final Color color;
  @override
  State<LabUniPluri> createState() => LabUniPluriState();
}

class LabUniPluriState extends State<LabUniPluri> {
  int fase = 0; // 0 microscopio · 1 funciones
  bool _uni = true;
  int? _muestra;
  final respondidas = <int>{};
  int _errores = 0;
  bool _intento = false;
  int? _elegida;

  bool vegetal = false;
  final hechas = <AccionCelula>{};
  AccionCelula? _ultima;
  String? _aviso;

  bool get microscopioListo => respondidas.length == _muestras.length;
  bool get funcionesListas => hechas.length == AccionCelula.values.length;

  /// Hace una acción (también la usan las pruebas).
  void hacer(AccionCelula a) {
    if (a == AccionCelula.energia && !(hechas.contains(AccionCelula.nutrientes) && hechas.contains(AccionCelula.oxigeno))) {
      setState(() => _aviso = 'Primero deja entrar nutrientes y oxígeno: sin ellos las mitocondrias no pueden producir energía.');
      HapticFeedback.heavyImpact();
      return;
    }
    if (a == AccionCelula.fotosintesis && !(hechas.containsAll(const [AccionCelula.agua, AccionCelula.luz, AccionCelula.co2]))) {
      setState(() => _aviso = 'Para la fotosíntesis la célula necesita agua, luz solar y dióxido de carbono. ¡Dáselos primero!');
      HapticFeedback.heavyImpact();
      return;
    }
    HapticFeedback.lightImpact();
    setState(() {
      hechas.add(a);
      _ultima = a;
      _aviso = null;
    });
  }

  void _elegirMuestra(int i) => setState(() {
        _muestra = i;
        _elegida = null;
        _intento = false;
      });

  void responder(int k) {
    final m = _muestra!;
    final ok = k == _muestras[m].pregunta.correcta;
    setState(() {
      _elegida = k;
      if (!ok) _errores++;
      if (ok) respondidas.add(m);
      _intento = true;
    });
  }

  /// Para las pruebas: abre una muestra.
  void abrirMuestra(int i) => _elegirMuestra(i);

  @override
  Widget build(BuildContext context) {
    final textoZati = fase == 0
        ? (_muestra == null
            ? 'Elige qué tipo de seres quieres observar: unicelulares o pluricelulares. Luego toca una muestra.'
            : _muestras[_muestra!].descubrimiento)
        : (_aviso ??
            (_ultima?.explicacion ??
                (vegetal
                    ? 'Célula vegetal fotosintética: dale agua, luz y dióxido de carbono, y observa la fotosíntesis.'
                    : 'Célula animal: deja entrar nutrientes y oxígeno, observa cómo obtiene energía y cómo regula lo que entra y sale.')));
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
            const EtiquetaSeccion('Laboratorio'),
            const SizedBox(width: 10),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: BannerTitulo(fase == 0 ? '1. Al microscopio' : '2. Comprueba cómo funcionan', tam: 22, color: oscurecer(widget.color, 0.05)),
              ),
            ),
          ]),
        ),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(texto: textoZati, tamZati: 140, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true),
        ),
        if (fase == 0) ..._microscopio() else ..._funciones(),
      ],
    );
  }

  // ------------------------------------------------------------------ fase 0
  List<Widget> _microscopio() {
    final m = _muestra == null ? null : _muestras[_muestra!];
    return [
      Positioned(
        left: 240,
        top: 60,
        width: 290,
        height: 290,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF37474F), width: 10),
            boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 14)],
          ),
          child: ClipOval(
            child: m == null
                ? const ColoredBox(color: Color(0xFF263238), child: Center(child: Icon(Icons.biotech_rounded, size: 80, color: Colors.white38)))
                : TweenAnimationBuilder<double>(
                    key: ValueKey(_muestra),
                    tween: Tween(begin: 0.3, end: 1),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutBack,
                    builder: (_, z, __) => Reloj(builder: (_, t) => CustomPaint(painter: _PintorMuestraLab(_muestra!, t, z), size: Size.infinite)),
                  ),
          ),
        ),
      ),
      if (m != null)
        Positioned(
          left: 240,
          top: 356,
          width: 290,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: m.unicelular ? const Color(0xFF8E24AA) : const Color(0xFF43A047), borderRadius: BorderRadius.circular(12)),
              child: Text('${m.nombre}: ${m.unicelular ? 'unicelular' : 'pluricelular'}',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
            ),
          ),
        ),
      Positioned(
        left: 540,
        top: 60,
        width: 314,
        height: 356,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                for (final (uni, texto, ic) in const [(true, 'Unicelulares', Icons.blur_circular_rounded), (false, 'Pluricelulares', Icons.grid_on_rounded)])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: ChoiceChip(
                        avatar: Icon(ic, size: 18),
                        label: Text(texto, style: const TextStyle(fontSize: 12.5)),
                        selected: _uni == uni,
                        onSelected: (_) => setState(() {
                          _uni = uni;
                          _muestra = null;
                        }),
                      ),
                    ),
                  ),
              ]),
              const SizedBox(height: 4),
              for (var i = 0; i < _muestras.length; i++)
                if (_muestras[i].unicelular == _uni)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Parpadeo(
                      activo: _muestra == null && !respondidas.contains(i),
                      periodo: const Duration(milliseconds: 1300),
                      child: Rebote(
                        onTap: () => _elegirMuestra(i),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _muestra == i ? aclarar(widget.color, 0.8) : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: _muestra == i ? widget.color : Colors.black12, width: 2),
                          ),
                          child: Row(children: [
                            const Icon(Icons.science_rounded, color: Color(0xFF5E35B1)),
                            const SizedBox(width: 6),
                            Expanded(child: Text(_muestras[i].nombre, style: const TextStyle(fontWeight: FontWeight.w800))),
                            if (respondidas.contains(i)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto),
                          ]),
                        ),
                      ),
                    ),
                  ),
              if (m != null) ...[
                const Divider(),
                Text(m.pregunta.pregunta, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(height: 4),
                for (final (pos, k) in ordenOpciones(m.pregunta.pregunta, 3).indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: BotonOpcion(
                      letra: 'ABC'[pos],
                      texto: m.pregunta.opciones[k],
                      estado: _elegida == k ? (k == m.pregunta.correcta ? EstadoOpcion.correcta : EstadoOpcion.incorrecta) : EstadoOpcion.normal,
                      onTap: respondidas.contains(_muestra) ? null : () => responder(k),
                    ),
                  ),
                if (_intento)
                  Text(respondidas.contains(_muestra) ? '✅ ${m.pregunta.explicacion}' : '🤔 Observa otra vez e inténtalo.',
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
              ],
            ]),
          ),
        ),
      ),
      if (_muestra == null)
        Positioned(
          left: 250,
          top: 426,
          child: IndicacionControl(accion: AccionControl.tocar, extra: 'una muestra para verla al microscopio.', color: widget.color, tam: 12.5),
        ),
      Positioned(
        left: 250,
        top: microscopioListo ? 400 : 392,
        child: _texto('Descubrimientos: ${respondidas.length}/${_muestras.length}'),
      ),
      if (microscopioListo) Positioned(left: 640, top: 424, child: BotonSiguiente(texto: 'Comprobar funciones', onTap: () => setState(() => fase = 1))),
    ];
  }

  // ------------------------------------------------------------------ fase 1
  List<Widget> _funciones() {
    final acciones = vegetal ? AccionCelula.vegetal : AccionCelula.animal;
    return [
      Positioned(
        left: 240,
        top: 60,
        width: 380,
        height: 356,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Reloj(builder: (_, t) => CustomPaint(painter: PintorFuncionesCelula(vegetal, hechas, t), size: Size.infinite)),
        ),
      ),
      Positioned(
        left: 628,
        top: 60,
        width: 226,
        height: 356,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              for (final (v, texto) in const [(false, 'Animal'), (true, 'Vegetal')])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: ChoiceChip(
                      label: Text(texto),
                      selected: vegetal == v,
                      onSelected: (_) => setState(() {
                        vegetal = v;
                        _ultima = null;
                        _aviso = null;
                      }),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 4),
            for (final a in acciones)
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Parpadeo(
                  activo: !hechas.contains(a),
                  periodo: const Duration(milliseconds: 1400),
                  child: Rebote(
                    onTap: () => hacer(a),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                      decoration: BoxDecoration(
                        color: hechas.contains(a) ? aclarar(widget.color, 0.82) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: widget.color, width: 2),
                      ),
                      child: Row(children: [
                        Icon(a.icono, color: widget.color, size: 22),
                        const SizedBox(width: 6),
                        Expanded(child: Text(a.texto, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, height: 1.15))),
                        if (hechas.contains(a)) const Icon(Icons.check_circle_rounded, color: ColoresJuego.correcto, size: 18),
                      ]),
                    ),
                  ),
                ),
              ),
            const Spacer(),
            Text('Comprobadas: ${hechas.length}/${AccionCelula.values.length}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
            if (hechas.length >= 4 && !funcionesListas)
              Text('Ahora prueba la célula ${vegetal ? 'animal' : 'vegetal'}.',
                  style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF5E35B1))),
          ]),
        ),
      ),
      Positioned(
        left: 250,
        top: 426,
        child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada acción y mira qué pasa en la célula.', color: widget.color, tam: 12.5),
      ),
      if (funcionesListas)
        Positioned(
          left: 680,
          top: 424,
          child: BotonSiguiente(
            texto: 'Terminar',
            onTap: () => terminarPaso(
              context,
              actividad: widget.actividad,
              estrellas: _errores == 0 ? 3 : (_errores <= 2 ? 2 : 1),
              titulo: '¡Laboratorio completado!',
              mensaje: 'Viste la diferencia entre seres de una y muchas células, y comprobaste cómo una célula animal y una vegetal obtienen lo que necesitan.',
            ),
          ),
        ),
    ];
  }

  Widget _texto(String t) => Text(t, style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white, shadows: [Shadow(blurRadius: 4)]));
}

class _PintorMuestraLab extends CustomPainter {
  _PintorMuestraLab(this.m, this.t, this.zoom);
  final int m;
  final double t, zoom;
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFF8E1));
    c.save();
    c.translate(s.width / 2, s.height / 2);
    c.scale(zoom);
    c.translate(-s.width / 2, -s.height / 2);
    final rnd = math.Random(m + 3);
    switch (m) {
      case 0:
        c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE0F2F1));
        for (var i = 0; i < 4; i++) {
          final p = Offset((rnd.nextDouble() * s.width + t * (10 + i * 6)) % s.width, rnd.nextDouble() * s.height);
          if (i.isEven) {
            dibujarAmeba(c, p, 24, t + i, estirar: 0.5 + 0.5 * math.sin(t + i));
          } else {
            c.save();
            c.translate(p.dx, p.dy);
            c.rotate(rnd.nextDouble() * 3);
            c.drawOval(const Rect.fromLTWH(-26, -10, 52, 20), Paint()..color = const Color(0xFFA5D6A7));
            for (var k = 0; k < 16; k++) {
              final a = k / 16 * 2 * math.pi;
              c.drawLine(Offset(math.cos(a) * 26, math.sin(a) * 10), Offset(math.cos(a) * 31, math.sin(a) * 13 + math.sin(t * 10 + k) * 1.5),
                  Paint()..color = const Color(0xFF43A047));
            }
            c.drawCircle(const Offset(5, 0), 4, Paint()..color = const Color(0xFF2E7D32));
            c.restore();
          }
        }
      case 1:
        c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFFFFDE7));
        for (var i = 0; i < 26; i++) {
          final p = Offset(rnd.nextDouble() * s.width + math.sin(t + i) * 3, rnd.nextDouble() * s.height);
          dibujarBacteriaSimple(c, p, 7, t + i);
        }
      case 2:
        const w = 52.0, h = 30.0;
        for (var y = -1; y < s.height / h + 1; y++) {
          for (var x = -1; x < s.width / w + 1; x++) {
            final r = Rect.fromLTWH(x * w + (y.isOdd ? w / 2 : 0), y * h, w, h);
            c.drawRect(r, Paint()..color = const Color(0xFFDCEDC8));
            c.drawRect(
                r,
                Paint()
                  ..color = const Color(0xFF7CB342)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 2);
            for (var k = 0; k < 5; k++) {
              c.drawOval(Rect.fromCenter(center: r.topLeft + Offset(6 + rnd.nextDouble() * (w - 12), 6 + rnd.nextDouble() * (h - 12)), width: 7, height: 4),
                  Paint()..color = const Color(0xFF2E7D32));
            }
          }
        }
      default:
        for (var y = -1; y < s.height / 34 + 1; y++) {
          for (var x = -1; x < s.width / 40 + 1; x++) {
            final centro = Offset(x * 40.0 + (y.isOdd ? 20 : 0), y * 34.0);
            final p = Path();
            for (var k = 0; k < 6; k++) {
              final a = k / 6 * 2 * math.pi + 0.5;
              final q = centro + Offset(math.cos(a) * 22, math.sin(a) * 19);
              k == 0 ? p.moveTo(q.dx, q.dy) : p.lineTo(q.dx, q.dy);
            }
            p.close();
            c.drawPath(p, Paint()..color = const Color(0xFFFFCCBC));
            c.drawPath(
                p,
                Paint()
                  ..color = const Color(0xFFD84315)
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 1.5);
            c.drawCircle(centro, 4, Paint()..color = const Color(0xFF7E57C2));
          }
        }
    }
    c.restore();
  }

  @override
  bool shouldRepaint(_PintorMuestraLab old) => true;
}

/// Una célula animal o vegetal con partículas que entran y salen según las
/// acciones hechas.
class PintorFuncionesCelula extends CustomPainter {
  PintorFuncionesCelula(this.vegetal, this.hechas, this.t);
  final bool vegetal;
  final Set<AccionCelula> hechas;
  final double t;

  bool _h(AccionCelula a) => hechas.contains(a);

  void _particulas(Canvas c, Rect celula, {required bool entrando, required Color color, String? etiqueta, int n = 6, double vel = 0.35, double fase = 0}) {
    for (var i = 0; i < n; i++) {
      final k = (t * vel + i / n + fase) % 1;
      final ang = i / n * 2 * math.pi + fase * 3;
      final afuera = celula.center + Offset(math.cos(ang) * celula.width * 0.7, math.sin(ang) * celula.height * 0.7);
      final adentro = celula.center + Offset(math.cos(ang) * celula.width * 0.22, math.sin(ang) * celula.height * 0.22);
      final p = entrando ? Offset.lerp(afuera, adentro, k)! : Offset.lerp(adentro, afuera, k)!;
      final alfa = (math.sin(k * math.pi)).clamp(0.0, 1.0);
      if (etiqueta != null) {
        c.drawCircle(p, 10, Paint()..color = color.withValues(alpha: alfa));
        textoEn(c, etiqueta, p, tam: 7.5, color: Colors.white.withValues(alpha: alfa));
      } else {
        c.drawCircle(p, 5, Paint()..color = color.withValues(alpha: alfa));
      }
    }
  }

  @override
  void paint(Canvas c, Size s) {
    // Fondo: más claro con luz solar (célula vegetal)
    final luz = vegetal && _h(AccionCelula.luz);
    c.drawRect(Offset.zero & s, Paint()..color = luz ? const Color(0xFFFFF8E1) : const Color(0xFF263D52));
    if (luz) {
      c.drawCircle(Offset(s.width * 0.88, s.height * 0.1), 26, Paint()..color = const Color(0xFFFFD54F));
      for (var i = 0; i < 5; i++) {
        final k = (t * 0.5 + i / 5) % 1;
        final a = Offset(s.width * 0.84, s.height * 0.14);
        c.drawLine(
            a + Offset(-k * s.width * 0.4, k * s.height * 0.35),
            a + Offset(-k * s.width * 0.4 - 14, k * s.height * 0.35 + 10),
            Paint()
              ..color = const Color(0xFFFFC107)
              ..strokeWidth = 3);
      }
    }
    final celula = Rect.fromCenter(center: Offset(s.width * 0.46, s.height * 0.52), width: s.width * 0.6, height: s.height * 0.62);
    final abierta = _h(AccionCelula.intercambio) || _h(AccionCelula.nutrientes) || _h(AccionCelula.oxigeno) || _h(AccionCelula.agua) || _h(AccionCelula.co2);
    if (vegetal) {
      final rr = RRect.fromRectAndRadius(celula, const Radius.circular(18));
      c.drawRRect(rr, Paint()..color = const Color(0xFFF1F8E9));
      c.drawRRect(
          rr,
          Paint()
            ..color = const Color(0xFF689F38)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 8);
      final agua = _h(AccionCelula.agua) ? 1.0 : 0.45;
      c.drawRRect(
          RRect.fromRectAndRadius(Rect.fromCenter(center: celula.center, width: celula.width * 0.5 * agua + 20, height: celula.height * 0.5 * agua + 16),
              const Radius.circular(30)),
          Paint()..color = const Color(0xFF81D4FA));
      textoEn(c, 'Vacuola', celula.center, tam: 10, color: const Color(0xFF01579B));
      // Cloroplastos
      final foto = _h(AccionCelula.fotosintesis);
      for (var i = 0; i < 6; i++) {
        final p = Offset(celula.left + celula.width * (i.isEven ? 0.13 : 0.87), celula.top + celula.height * (0.2 + (i ~/ 2) * 0.3));
        final brillo = luz ? 0.6 + 0.4 * math.sin(t * 4 + i) : 0.0;
        c.drawOval(Rect.fromCenter(center: p, width: 26, height: 14), Paint()..color = Color.lerp(const Color(0xFF2E7D32), const Color(0xFF76FF03), brillo)!);
        if (foto) {
          // Glucosa que viaja a las mitocondrias
          final k = (t * 0.5 + i / 6) % 1;
          final mito = Offset(celula.left + celula.width * 0.5, celula.bottom - celula.height * 0.14);
          final g = Offset.lerp(p, mito, k)!;
          c.drawRect(Rect.fromCenter(center: g, width: 7, height: 7), Paint()..color = const Color(0xFFFFD600));
        }
      }
      textoEn(c, 'Cloroplastos', Offset(celula.left + celula.width * 0.13, celula.top - 10), tam: 10, color: luz ? const Color(0xFF2E7D32) : Colors.white);
      // Mitocondria
      final mito = Offset(celula.left + celula.width * 0.5, celula.bottom - celula.height * 0.14);
      c.drawOval(Rect.fromCenter(center: mito, width: 40, height: 18), Paint()..color = foto ? const Color(0xFFFF3D00) : const Color(0xFFFFAB91));
      if (foto) textoEn(c, '⚡ energía', mito + Offset(0, -16 - 3 * math.sin(t * 6)), tam: 10, color: const Color(0xFFFF6F00));
      if (_h(AccionCelula.agua)) _particulas(c, celula, entrando: true, color: const Color(0xFF29B6F6), n: 5, vel: 0.3);
      if (_h(AccionCelula.co2)) _particulas(c, celula, entrando: true, color: const Color(0xFF78909C), etiqueta: 'CO₂', n: 4, vel: 0.25, fase: 0.3);
      if (foto) _particulas(c, celula, entrando: false, color: const Color(0xFF4FC3F7), etiqueta: 'O₂', n: 4, vel: 0.3, fase: 0.6);
    } else {
      final forma = Path();
      for (var k = 0; k <= 48; k++) {
        final a = k / 48 * 2 * math.pi;
        final rr = 1 + 0.05 * math.sin(a * 4 + t);
        final q = celula.center + Offset(math.cos(a) * celula.width / 2 * rr, math.sin(a) * celula.height / 2 * rr);
        k == 0 ? forma.moveTo(q.dx, q.dy) : forma.lineTo(q.dx, q.dy);
      }
      forma.close();
      c.drawPath(forma, Paint()..color = const Color(0xFFFFE0B2));
      c.drawPath(
          forma,
          Paint()
            ..color = abierta ? const Color(0xFFE0608B) : const Color(0xFFAD1457)
            ..style = PaintingStyle.stroke
            ..strokeWidth = abierta ? 4 + math.sin(t * 4) : 5);
      c.drawCircle(celula.center + Offset(-celula.width * 0.12, -celula.height * 0.05), celula.height * 0.13, Paint()..color = const Color(0xFF7E57C2));
      textoEn(c, 'Núcleo', celula.center + Offset(-celula.width * 0.12, -celula.height * 0.05), tam: 9, color: Colors.white);
      final energia = _h(AccionCelula.energia);
      for (final p in [celula.center + Offset(celula.width * 0.2, celula.height * 0.15), celula.center + Offset(celula.width * 0.05, celula.height * 0.3)]) {
        c.drawOval(Rect.fromCenter(center: p, width: 40, height: 18), Paint()..color = energia ? const Color(0xFFFF3D00) : const Color(0xFFFFAB91));
        if (energia) textoEn(c, '⚡', p + Offset(0, -16 - 3 * math.sin(t * 7 + p.dx)), tam: 14, color: const Color(0xFFFFC107));
      }
      textoEn(c, 'Mitocondrias', celula.center + Offset(celula.width * 0.2, celula.height * 0.45), tam: 10, color: const Color(0xFFBF360C));
      if (_h(AccionCelula.nutrientes)) _particulas(c, celula, entrando: true, color: const Color(0xFFFF9800), n: 6, vel: 0.3);
      if (_h(AccionCelula.oxigeno)) _particulas(c, celula, entrando: true, color: const Color(0xFF4FC3F7), etiqueta: 'O₂', n: 4, vel: 0.25, fase: 0.4);
      if (_h(AccionCelula.intercambio)) {
        _particulas(c, celula, entrando: false, color: const Color(0xFF78909C), etiqueta: 'CO₂', n: 3, vel: 0.25, fase: 0.15);
        _particulas(c, celula, entrando: false, color: const Color(0xFF8D6E63), n: 4, vel: 0.3, fase: 0.7);
      }
    }
    textoEn(c, vegetal ? 'Célula vegetal fotosintética' : 'Célula animal', Offset(s.width * 0.3, s.height * 0.06),
        tam: 13, color: Colors.white, fondo: vegetal ? const Color(0xFF43A047) : const Color(0xFFE0608B));
  }

  @override
  bool shouldRepaint(PintorFuncionesCelula old) => true;
}
