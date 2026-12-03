import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../biology/tema1/comunes.dart' show textoEn;
import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';
import 'q3_comun.dart';

/// Química · Tema 3 · Integradora: la aldea que necesita a la ciencia (reto de
/// aventura) y el laboratorio de mezclas.

// ===========================================================================
// Reto: La aldea de los materiales
// ===========================================================================

class PasoAldea {
  const PasoAldea(this.pregunta, this.opciones, this.explicacion, this.pista);
  final String pregunta, explicacion, pista;

  /// La primera opción es la correcta (se muestran revueltas).
  final List<String> opciones;
}

class LugarAldea {
  const LugarAldea(this.nombre, this.emoji, this.habitante, this.saludo, this.pos, this.pasos, this.aprendizaje, this.color);
  final String nombre, emoji, habitante, saludo, aprendizaje;
  final Offset pos;
  final List<PasoAldea> pasos;
  final Color color;
}

const lugaresAldea = [
  LugarAldea(
      'Panadería',
      '🥖',
      '👩‍🍳',
      'Doña Rosa: ¡Hola! Hoy hay fiesta y necesito pan para toda la comunidad.',
      Offset(90, 90),
      [
        PasoAldea('¿Qué hacemos con la masa?', ['Hornearla 🔥', 'Congelarla ❄️', 'Mojarla 💧'], 'El horno la transforma en pan.',
            'Para que la masa se vuelva pan, necesita calor.'),
        PasoAldea('¿Qué cambios ves al hornear?', ['Color, olor y se infla', 'No cambia nada', 'Se vuelve líquida'],
            'Se dora, huele rico y se esponja: ¡señales de un cambio permanente!', 'Mira el pan: ¿cambió su color? ¿huele distinto?'),
        PasoAldea('Si enfriamos el pan, ¿vuelve a ser masa?', ['No: es permanente', 'Sí: es temporal'], 'El pan nunca vuelve a ser masa cruda.',
            'Piensa: ¿has visto que un pan vuelva a ser masa?'),
      ],
      'Hornear pan es un cambio permanente.',
      Color(0xFFFF8F00)),
  LugarAldea(
      'Taller de cerámica',
      '🏺',
      '🧑‍🎨',
      'Don Beto: Quiero hacer una maceta para las plantas de la plaza.',
      Offset(300, 70),
      [
        PasoAldea('Damos forma al barro húmedo. Moldearlo es un cambio…', ['Temporal: se puede remoldear', 'Permanente'],
            'El barro húmedo se puede volver a moldear.', 'Mientras está húmedo, ¿puedes volver a darle otra forma?'),
        PasoAldea('Para que la maceta quede dura, la…', ['Cocemos en un horno', 'Mojamos', 'Guardamos en el refri'], '¡El calor del horno la endurece!',
            'El barro se vuelve cerámica con mucho calor.'),
        PasoAldea('Ya cocida, ¿se puede volver a moldear?', ['No: es permanente', 'Sí, como plastilina'], 'La cerámica cocida no vuelve a ser barro.',
            'Si la mojas, ¿vuelve a ser barro blando? No…'),
      ],
      'Moldear barro es temporal; cocerlo es permanente.',
      Color(0xFFBF5B2C)),
  LugarAldea(
      'Casa del artesano',
      '🕯️',
      '🧔',
      'Don Luis: Necesito velas nuevas con forma de estrella.',
      Offset(510, 90),
      [
        PasoAldea('Para moldear la cera primero hay que…', ['Derretirla con calor', 'Congelarla', 'Cortarla'], 'Con calor la cera se vuelve líquida.',
            'La cera sólida no entra en el molde: hay que volverla líquida.'),
        PasoAldea('Ya está en el molde. ¿Cómo se endurece?', ['Dejándola enfriar', 'Calentándola más', 'Soplándole fuerte'],
            'Al enfriarse se solidifica con forma de estrella.', 'Lo contrario del calor…'),
        PasoAldea('Derretir y endurecer la cera es un cambio…', ['Temporal', 'Permanente'], 'Sigue siendo cera: solo cambió su forma.', '¿Sigue siendo cera?'),
      ],
      'Moldear cera es un cambio temporal.',
      Color(0xFFF9A825)),
  LugarAldea(
      'Cocina comunitaria',
      '🍫',
      '👵',
      'Doña Lupe: ¡Hagamos figuras de chocolate para los niños!',
      Offset(90, 265),
      [
        PasoAldea('¿Cómo derretimos el chocolate sin quemarlo?', ['Con calor suave', 'Con fuego muy fuerte', 'En el congelador'],
            'A baño María el chocolate se funde sin quemarse.', 'Con demasiado calor el chocolate se quema y eso ya no tiene remedio.'),
        PasoAldea('Ya está en los moldes. ¿Qué hacemos?', ['Refrigerarlo', 'Hervirlo', 'Agitarlo'], 'En el frío el chocolate se solidifica.',
            'Para solidificar algo necesitas enfriarlo.'),
        PasoAldea('El chocolate solidificado…', ['Sigue siendo chocolate', 'Es otro material'], 'Cambió su forma, pero no su composición: ¡cambio temporal!',
            '¿Sabe igual? ¿Sigue siendo chocolate?'),
      ],
      'Derretir y solidificar chocolate es temporal.',
      Color(0xFF6D4C41)),
  LugarAldea(
      'Estación científica',
      '🔬',
      '👩‍🔬',
      'Dra. Sofía: Necesitamos sal, pero solo tenemos agua salada del mar.',
      Offset(300, 280),
      [
        PasoAldea('¿Cómo recuperamos la sal del agua?', ['Evaporar el agua', 'Filtrar con papel', 'Dejar reposar'],
            'Al evaporarse el agua, la sal se queda en el recipiente.', 'La sal está disuelta: pasa por el filtro y no se va al fondo. Prueba con calor.'),
        PasoAldea('¿A qué temperatura hierve el agua al nivel del mar?', ['100 °C', '0 °C', '50 °C'], '°C son grados Celsius: el agua hierve a 100 °C.',
            'A 0 °C el agua se congela…'),
        PasoAldea('Disolver sal en agua es un cambio…', ['Temporal: la sal se recupera', 'Permanente'], 'La sal sigue siendo sal: ¡la recuperamos!',
            '¿Pudimos recuperar la sal?'),
      ],
      'La sal disuelta se recupera evaporando el agua.',
      Color(0xFF00897B)),
  LugarAldea(
      'Taller de reparación',
      '🔧',
      '👨‍🔧',
      'Don Toño: Tengo muchas cosas descompuestas. ¿Cuáles pueden recuperar su forma?',
      Offset(510, 265),
      [
        PasoAldea('¿Cuál recupera su forma solito?', ['Liga estirada ⭕', 'Vaso roto 🥛', 'Papel cortado 📄'], 'La liga regresa a su forma al soltarla.',
            'El vidrio roto y el papel cortado ya no se unen solos.'),
        PasoAldea('¿Cuál se puede volver a moldear?', ['Plastilina 🟢', 'Huevo cocido 🍳', 'Pan tostado 🍞'], 'La plastilina se moldea una y otra vez.',
            'El huevo y el pan tuvieron cambios permanentes.'),
        PasoAldea('El vaso roto ya no recupera su forma. Ese cambio es…', ['Permanente en su forma', 'Temporal'],
            'Sigue siendo vidrio, pero su forma no regresa.', '¿Los pedazos vuelven a ser vaso solos?'),
      ],
      'Algunos objetos recuperan su forma y otros no.',
      Color(0xFF546E7A)),
];

class ModeloAldea extends ModeloJuego {
  Offset jugador = const Offset(304, 180), destino = const Offset(304, 180);
  final hechos = <int>{};
  int? lugar;
  int pasoLugar = 0;
  double tiempo = 0, anim = 0, salir = 0;
  String? aviso;
  List<int> orden = const [];

  LugarAldea? get actual => lugar == null ? null : lugaresAldea[lugar!];
  PasoAldea? get pasoActual => actual == null || pasoLugar >= actual!.pasos.length ? null : actual!.pasos[pasoLugar];
  static Offset puerta(int k) => lugaresAldea[k].pos.translate(0, 38);

  @override
  void reiniciar() {
    jugador = destino = const Offset(304, 180);
    hechos.clear();
    lugar = null;
    pasoLugar = 0;
    tiempo = anim = salir = 0;
    aviso = null;
  }

  void irA(Offset p) {
    if (!jugando || lugar != null) return;
    destino = Offset(p.dx.clamp(20, anchoJuego - 20), p.dy.clamp(30, altoJuego - 20));
  }

  /// Entra a un lugar (lo llama el juego al llegar a la puerta).
  void entrar(int k) {
    lugar = k;
    pasoLugar = 0;
    anim = 0;
    aviso = null;
    _barajar();
    notifyListeners();
  }

  void _barajar() {
    final p = pasoActual;
    if (p != null) orden = [for (var i = 0; i < p.opciones.length; i++) i]..shuffle(azar);
  }

  void salirDelLugar() {
    if (lugar == null) return;
    final k = lugar!;
    lugar = null;
    aviso = null;
    destino = jugador = puerta(k).translate(0, 30);
    notifyListeners();
  }

  void responder(int opcion) {
    final p = pasoActual;
    if (p == null || salir > 0) return;
    if (opcion == 0) {
      puntos++;
      aviso = '✅ ${p.explicacion}';
      anim = 0;
      pasoLugar++;
      efecto(const Offset(anchoJuego / 2, 120), actual!.color, '¡Bien!');
      if (pasoActual == null) {
        hechos.add(lugar!);
        salir = 2.2;
        efecto(const Offset(anchoJuego / 2, 90), const Color(0xFFFFD54F), '${actual!.emoji} ¡Misión cumplida!');
      } else {
        _barajar();
      }
    } else {
      errores++;
      aviso = '🤔 ${p.pista}';
    }
    notifyListeners();
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    anim = math.min(1, anim + dt * 0.8);
    if (salir > 0) {
      salir -= dt;
      if (salir <= 0) {
        salir = 0;
        salirDelLugar();
        if (hechos.length == lugaresAldea.length) terminar(true);
      }
      return;
    }
    if (lugar != null) return;
    final d = destino - jugador;
    if (d.distance > 2) jugador += d / d.distance * math.min(d.distance, 170 * dt);
    for (var k = 0; k < lugaresAldea.length; k++) {
      if (!hechos.contains(k) && (jugador - puerta(k)).distance < 30) return entrar(k);
    }
  }

  @override
  int get estrellas => errores <= 3 ? 3 : (errores <= 7 ? 2 : 1);

  @override
  String get marcador => [
        '🏘️ Lugares ayudados: ${hechos.length}/${lugaresAldea.length}',
        '🤔 Pistas: $errores',
        for (final k in hechos) '${lugaresAldea[k].emoji} ${lugaresAldea[k].aprendizaje}',
      ].join('\n');

  @override
  String get mensaje {
    if (terminado) {
      return '¡La aldea está feliz! Usaste la ciencia para hornear, cocer, derretir, solidificar, evaporar y reparar. Los materiales se transforman en la vida diaria.';
    }
    if (!jugando) {
      return 'Una pequeña aldea necesita reparar y fabricar objetos. Camina por la aldea, entra a cada lugar y usa lo que sabes de los cambios de los materiales para ayudar.';
    }
    final l = actual;
    if (l == null) {
      final faltan = [
        for (var k = 0; k < lugaresAldea.length; k++)
          if (!hechos.contains(k)) lugaresAldea[k].nombre
      ];
      return 'Toca el camino para caminar (o usa las flechas). Llega a la puerta de un lugar para entrar. Te faltan: ${faltan.join(', ')}.';
    }
    final p = pasoActual;
    if (p == null) return '${l.habitante} ¡Muchas gracias! ${aviso ?? ''}';
    return '${l.habitante} ${pasoLugar == 0 && aviso == null ? '${l.saludo}\n' : '${aviso ?? ''}\n'}${p.pregunta}';
  }
}

void _casa(Canvas c, LugarAldea l, bool hecho, double t) {
  final p = l.pos;
  c.drawRect(Rect.fromCenter(center: p.translate(0, 10), width: 92, height: 54), Paint()..color = aclararColor(l.color, 0.55));
  c.drawPath(
      Path()
        ..moveTo(p.dx - 56, p.dy - 16)
        ..lineTo(p.dx, p.dy - 50)
        ..lineTo(p.dx + 56, p.dy - 16)
        ..close(),
      Paint()..color = l.color);
  c.drawRect(Rect.fromCenter(center: p.translate(0, 25), width: 22, height: 26), Paint()..color = const Color(0xFF5D4037));
  dibujarEmoji(c, l.emoji, p.translate(-28, 6), 24);
  dibujarEmoji(c, l.habitante, p.translate(30, 8), 24);
  textoJuego(c, '${hecho ? '✅ ' : ''}${l.nombre}', p.translate(0, -60), tam: 11, fondo: hecho ? const Color(0xCC2E7D32) : const Color(0xCC37474F));
  if (!hecho) c.drawCircle(ModeloAldea.puerta(lugaresAldea.indexOf(l)), 8 + 2 * math.sin(t * 5), Paint()..color = const Color(0x88FFEB3B));
}

Color aclararColor(Color c, double t) => Color.lerp(c, Colors.white, t)!;

/// Ilustración animada de lo que se hace en cada lugar.
void _escenaLugar(Canvas c, Rect r, int lugar, int paso, double u, double t) {
  final base = Offset(r.center.dx, r.bottom - 40);
  switch (lugar) {
    case 0:
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.translate(0, -40), width: 200, height: 120), const Radius.circular(16)),
          Paint()..color = const Color(0xFF5D4037));
      c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: base.translate(0, -40), width: 160, height: 80), const Radius.circular(10)),
          Paint()..color = paso >= 1 ? const Color(0xFFFF7043) : const Color(0xFF3E2723));
      pan(c, base.translate(0, -12), 80, paso >= 1 ? 1 : 0);
      if (paso >= 2) {
        for (var k = 0; k < 3; k++) {
          c.drawCircle(base.translate(-20 + k * 20.0, -70 - (t * 25 + k * 9) % 30), 5, Paint()..color = const Color(0x66FFFFFF));
        }
      }
    case 1:
      c.drawOval(Rect.fromCenter(center: base.translate(0, 6), width: 160, height: 26), Paint()..color = const Color(0xFF8D6E63));
      final forma = paso >= 1 ? 1.0 : u * 0.3;
      final color = paso >= 2 ? const Color(0xFFBF5B2C) : const Color(0xFFA1887F);
      c.drawPath(
          Path()
            ..moveTo(base.dx - 45 + forma * 5, base.dy)
            ..lineTo(base.dx - 50 - forma * 10, base.dy - 40 - forma * 50)
            ..lineTo(base.dx + 50 + forma * 10, base.dy - 40 - forma * 50)
            ..lineTo(base.dx + 45 - forma * 5, base.dy)
            ..close(),
          Paint()..color = color);
      if (paso >= 3) dibujarEmoji(c, '🌱', base.translate(0, -100), 34);
    case 2:
      final double derretida = paso == 1 ? u : (paso >= 2 ? 1 - math.min(1.0, u * 1.5) : 0.0);
      if (paso >= 2) dibujarEmoji(c, '⭐', base.translate(0, -30), 70);
      if (paso < 2) cera(c, base, 80, derretida);
      if (paso >= 3) dibujarEmoji(c, '🕯️', base.translate(70, -30), 40);
    case 3:
      final double derretido = paso == 1 ? u : (paso >= 2 ? math.max(0.0, 1 - u * 1.5) : 0.0);
      c.drawOval(Rect.fromCenter(center: base.translate(0, 4), width: 170, height: 34), Paint()..color = const Color(0xFFB0BEC5));
      bloqueQueSeDerrite(c, base, 70, derretido, const Color(0xFF6D4C41), cuadros: true, alto: 0.55);
      if (paso >= 2) {
        for (var k = 0; k < 3; k++) {
          dibujarEmoji(c, '❄️', base.translate(-50 + k * 50.0, -80), 16);
        }
      }
    case 4:
      final vaso = Rect.fromCenter(center: base.translate(0, -40), width: 120, height: 90);
      final nivel = paso >= 1 ? math.max(0.05, 1 - u) : 1.0;
      c.drawRect(
          Rect.fromLTWH(vaso.left, vaso.bottom - vaso.height * 0.8 * nivel, vaso.width, vaso.height * 0.8 * nivel), Paint()..color = const Color(0xAA4FC3F7));
      if (paso >= 1) {
        for (var k = 0; k < 10; k++) {
          c.drawRect(Rect.fromCenter(center: Offset(vaso.left + 12 + k * 10.0, vaso.bottom - 5), width: 6 * u, height: 6 * u), Paint()..color = Colors.white);
        }
        for (var k = 0; k < 5; k++) {
          final f = (t * 0.5 + k / 5) % 1;
          c.drawCircle(Offset(vaso.left + 20 + k * 20.0, vaso.top - f * 50), 5 + f * 6, Paint()..color = Color.fromRGBO(255, 255, 255, 0.6 * (1 - f)));
        }
        estufa(c, base.translate(0, 20), 140, t);
      }
      c.drawRect(
          vaso,
          Paint()
            ..color = Colors.black38
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3);
    case 5:
      final objetos = ['⭕', '🥛', '📄', '🟢'];
      for (var k = 0; k < objetos.length; k++) {
        final ok = (k == 0 && paso >= 1) || (k == 3 && paso >= 2);
        dibujarEmoji(c, objetos[k], base.translate(-105 + k * 70.0, -40), 40);
        if (ok) textoEn(c, '✅', base.translate(-105 + k * 70.0, -80), tam: 18);
        if (paso >= 3 && (k == 1 || k == 2)) textoEn(c, '⛔', base.translate(-105 + k * 70.0, -80), tam: 18);
      }
  }
}

List<Component> capasAldea(ModeloAldea m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xFF9CCC65));
        final camino = Paint()
          ..color = const Color(0xFFE6C893)
          ..strokeWidth = 34
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke;
        c.drawLine(const Offset(40, 180), const Offset(570, 180), camino);
        for (var k = 0; k < lugaresAldea.length; k++) {
          c.drawLine(ModeloAldea.puerta(k), Offset(ModeloAldea.puerta(k).dx, 180), camino);
        }
        // Plaza con fuente
        c.drawCircle(const Offset(304, 180), 34, Paint()..color = const Color(0xFFD7CCC8));
        c.drawCircle(const Offset(304, 180), 18, Paint()..color = const Color(0xFF4FC3F7));
        for (var k = 0; k < 6; k++) {
          dibujarEmoji(c, '🌳', Offset(20 + k * 120.0 + (k.isEven ? 0 : 30), k.isEven ? 330 : 20), 26);
        }
        for (var k = 0; k < lugaresAldea.length; k++) {
          _casa(c, lugaresAldea[k], m.hechos.contains(k), m.tiempo);
        }
      }),
      ActorJuego(() => m.jugador, (c) {
        c.drawOval(Rect.fromCenter(center: const Offset(0, 16), width: 30, height: 10), Paint()..color = const Color(0x44000000));
        dibujarEmoji(c, '🧒', Offset(0, math.sin(m.tiempo * 8) * (m.lugar == null && (m.destino - m.jugador).distance > 2 ? 2 : 0)), 34);
        dibujarEmoji(c, '🎒', const Offset(-14, 6), 14);
      }, priority: 10),
      CapaJuego((c) {
        final l = m.actual;
        if (l == null) return;
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0x88000000));
        final r = const Rect.fromLTWH(104, 30, 400, 290);
        c.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(22)), Paint()..color = const Color(0xFFFFF8E1));
        c.drawRRect(
            RRect.fromRectAndRadius(r, const Radius.circular(22)),
            Paint()
              ..color = l.color
              ..style = PaintingStyle.stroke
              ..strokeWidth = 5);
        textoJuego(c, '${l.emoji} ${l.nombre}', Offset(r.center.dx, r.top + 22), tam: 16, fondo: l.color);
        dibujarEmoji(c, l.habitante, Offset(r.left + 44, r.top + 70), 46);
        textoJuego(c, 'Paso ${math.min(m.pasoLugar + 1, l.pasos.length)} de ${l.pasos.length}', Offset(r.right - 60, r.top + 56),
            tam: 11, fondo: const Color(0xAA000000));
        _escenaLugar(c, r, m.lugar!, m.pasoLugar, m.anim, m.tiempo);
      }, priority: 20),
    ];

Widget retoAldea(String actividad, {Color color = const Color(0xFF8E24AA)}) => PantallaMiniJuego<ModeloAldea>(
      actividad: actividad,
      titulo: 'La aldea de los materiales',
      seccion: 'Reto final',
      color: color,
      crearModelo: ModeloAldea.new,
      capas: capasAldea,
      aprendizaje: 'Los materiales se transforman en la vida diaria: algunos cambios son temporales y otros permanentes.',
      alTocar: (m, p) => m.irA(p),
      alArrastrar: (m, p) => m.irA(p),
      flechas: true,
      control: AccionControl.mover,
      meta: 'Visita los 6 lugares y ayuda a sus habitantes.',
      controles: (context, m) {
        final p = m.pasoActual;
        if (!m.jugando || m.lugar == null || p == null || m.salir > 0) return const SizedBox();
        return Wrap(spacing: 4, runSpacing: 4, children: [
          for (final i in m.orden) ChipEle(texto: p.opciones[i], activo: true, color: m.actual!.color, onTap: () => m.responder(i)),
          ChipEle(texto: '🚪 Salir', activo: false, color: const Color(0xFF757575), onTap: m.salirDelLugar),
        ]);
      },
    );

// ===========================================================================
// Laboratorio (Flame): mezclas y cómo separarlas
// ===========================================================================

class Sustancia {
  const Sustancia(this.nombre, this.emoji, this.utensilio, this.color);
  final String nombre, emoji, utensilio;
  final Color color;
}

class Mezcla {
  const Mezcla(this.nombre, this.a, this.b, this.herramienta, this.resultado, this.explicacion, this.permanente);
  final String nombre, resultado, explicacion;
  final Sustancia a, b;

  /// Índice correcto en [herramientasMezcla].
  final int herramienta;
  final bool permanente;
}

const _agua = Sustancia('Agua', '💧', 'vaso', Color(0xFF4FC3F7));

const mezclasLab = [
  Mezcla('Sal y agua', _agua, Sustancia('Sal', '🧂', 'cuchara', Colors.white), 0, 'Se recupera la sal',
      'La sal se disolvió, pero al evaporar el agua aparece otra vez: fue un cambio temporal.', false),
  Mezcla('Arena y agua', _agua, Sustancia('Arena', '🏖️', 'cuchara', Color(0xFFD7A15A)), 1, 'Se separan',
      'La arena no se disuelve: el filtro de papel la detiene y el agua pasa.', false),
  Mezcla('Agua y aceite', _agua, Sustancia('Aceite', '🫒', 'gotero', Color(0xFFFFD54F)), 2, 'Capas separadas',
      'El aceite no se mezcla con el agua: al reposar sube y forma una capa arriba.', false),
  Mezcla('Vinagre y bicarbonato', Sustancia('Vinagre', '🧴', 'vaso', Color(0xFFFFF59D)), Sustancia('Bicarbonato', '🥄', 'cuchara', Colors.white), 3,
      'Reacción química: libera CO₂', '¡Burbujas! Se formó un gas nuevo, el dióxido de carbono (CO₂). No se puede separar: es un cambio permanente.', true),
];

const herramientasMezcla = [
  ('🔥', 'Evaporar'),
  ('🧻', 'Filtrar'),
  ('⏳', 'Dejar reposar'),
  ('👀', 'Observar'),
];

class ModeloMezclas extends ModeloJuego {
  int sel = 0;

  /// 0 = agregar, 1 = mezclar, 2 = elegir herramienta, 3 = separando, 4 = listo.
  int fase = 0;
  final agregadas = <int>{};
  double mezcla = 0, separa = 0, tiempo = 0;
  int? herramienta;
  final hechas = <int>{};
  String? aviso;
  Offset? cuchara;
  Offset? _ultimo;

  static const vaso = Rect.fromLTWH(120, 110, 170, 180);
  Mezcla get actual => mezclasLab[sel];

  @override
  void reiniciar() {
    hechas.clear();
    elegir(0);
  }

  void elegir(int i) {
    if (fase == 3) return;
    sel = i;
    fase = 0;
    agregadas.clear();
    mezcla = separa = 0;
    herramienta = null;
    aviso = null;
    cuchara = null;
    notifyListeners();
  }

  void agregar(int k) {
    if (fase != 0 || !agregadas.add(k)) return;
    final s = k == 0 ? actual.a : actual.b;
    efecto(vaso.topCenter.translate(0, 10), s.color, '${s.emoji} ${s.nombre}');
    if (agregadas.length == 2) {
      fase = 1;
      aviso = null;
    }
    notifyListeners();
  }

  void mover(Offset p) {
    if (!jugando || fase != 1) return;
    if (!vaso.inflate(20).contains(p)) return;
    cuchara = p;
    if (_ultimo != null) mezcla = math.min(1, mezcla + (p - _ultimo!).distance / 1400);
    _ultimo = p;
    if (mezcla >= 1) {
      fase = 2;
      cuchara = null;
      _ultimo = null;
      efecto(vaso.center, const Color(0xFF7E57C2), '¡Mezclado!');
    }
    notifyListeners();
  }

  void soltar() {
    _ultimo = null;
    cuchara = null;
  }

  void usar(int h) {
    if (fase != 2) return;
    if (h == actual.herramienta) {
      herramienta = h;
      fase = 3;
      separa = 0;
      aviso = null;
    } else {
      errores++;
      aviso = switch (h) {
        0 => '🤔 Si evaporas, el agua se va, pero ¿es la mejor forma con esta mezcla? Piensa cómo se ve: ¿algo se disolvió?',
        1 => '🤔 El filtro solo detiene trocitos sólidos que no se disuelven. ¿Hay trocitos en esta mezcla?',
        2 => '🤔 Al reposar solo se separa lo que no se mezcla y forma capas. ¿Esta mezcla forma capas?',
        _ => '🤔 Observar ayuda cuando algo nuevo está pasando, como burbujas. ¿Qué otra herramienta sirve para separar esta mezcla?',
      };
    }
    notifyListeners();
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (fase == 3) {
      separa = math.min(1, separa + dt * 0.4);
      if (separa >= 1) {
        fase = 4;
        hechas.add(sel);
        puntos++;
        aviso = '✅ ${actual.resultado}. ${actual.explicacion}';
        notifyListeners();
      }
    }
  }

  void siguiente() {
    if (hechas.length == mezclasLab.length) return terminar(true);
    final k = List.generate(mezclasLab.length, (i) => i).firstWhere((i) => !hechas.contains(i));
    elegir(k);
  }

  @override
  int get estrellas => errores <= 1 ? 3 : (errores <= 3 ? 2 : 1);

  @override
  String get marcador => [
        '🧪 Mezclas: ${hechas.length}/${mezclasLab.length}',
        for (final k in hechas) '${mezclasLab[k].nombre}: ${mezclasLab[k].resultado}',
      ].join('\n');

  @override
  String get mensaje {
    if (terminado) {
      return 'Algunas mezclas se separan (evaporar, filtrar, reposar). El vinagre y el bicarbonato reaccionan y forman un gas nuevo: eso ya no se separa.';
    }
    if (!jugando) return 'Usa recipientes, cucharas y goteros para hacer mezclas. Luego elige la herramienta para separarlas. ¡Observa bien!';
    if (aviso != null) return aviso!;
    final m = actual;
    return switch (fase) {
      0 => '${m.nombre}: agrega ${m.a.emoji} ${m.a.nombre.toLowerCase()} (${m.a.utensilio}) y ${m.b.emoji} ${m.b.nombre.toLowerCase()} (${m.b.utensilio}).',
      1 => 'Arrastra la cuchara dentro del vaso, dando vueltas, para mezclar.',
      2 => '¿Cómo separarías esta mezcla? Elige una herramienta.',
      _ => 'Observa lo que pasa…',
    };
  }
}

List<Component> capasMezclas(ModeloMezclas m) => [
      CapaJuego((c) {
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), Paint()..color = const Color(0xFFE0F2F1));
        c.drawRect(const Rect.fromLTWH(0, 300, anchoJuego, 50), Paint()..color = const Color(0xFF78909C));
        final mz = m.actual;
        final v = ModeloMezclas.vaso;
        final t = m.tiempo;
        final h = m.herramienta;
        final s = m.separa;
        // Nivel del líquido
        var nivel = m.agregadas.contains(0) ? 0.55 : 0.0;
        if (m.agregadas.contains(1) && mz.b.utensilio == 'gotero') nivel += 0.12;
        if (h == 0) nivel *= (1 - s * 0.95);
        if (h == 1) nivel *= (1 - s * 0.9);
        final liquido = Rect.fromLTWH(v.left + 4, v.bottom - v.height * nivel, v.width - 8, v.height * nivel - 4);
        final colorLiq = mz.a.color.withValues(alpha: 0.55);
        if (nivel > 0) c.drawRect(liquido, Paint()..color = colorLiq);
        // Partículas de la segunda sustancia
        if (m.agregadas.contains(1)) {
          final azar = math.Random(3);
          for (var k = 0; k < 28; k++) {
            final rx = azar.nextDouble(), ry = azar.nextDouble();
            final giro = m.mezcla * 6 + t * (m.fase == 1 ? 2 : 0.2);
            final remolino = Offset(v.center.dx + math.cos(giro + k) * 50 * rx, v.bottom - 20 - ry * math.max(10, liquido.height - 20));
            final fondo = Offset(v.left + 10 + rx * (v.width - 20), v.bottom - 8 - ry * 8);
            switch (mz.herramienta) {
              case 0: // sal: se disuelve y reaparece al evaporar
                final tam = h == 0 ? 6 * s : 6 * (1 - m.mezcla);
                if (tam > 0.3) {
                  c.drawRect(Rect.fromCenter(center: h == 0 ? fondo : Offset.lerp(fondo, remolino, m.mezcla)!, width: tam, height: tam),
                      Paint()..color = Colors.white);
                }
              case 1: // arena: se revuelve y el filtro la detiene
                final p = h == 1
                    ? Offset.lerp(remolino, Offset(460 + (rx - 0.5) * 60, 140 + ry * 20), s)!
                    : (m.mezcla > 0 ? Offset.lerp(fondo, remolino, m.mezcla)! : fondo);
                c.drawCircle(p, 3, Paint()..color = mz.b.color);
              case 2: // aceite: gotitas que suben y forman una capa
                final arriba = Offset(v.left + 10 + rx * (v.width - 20), liquido.top + 6 + ry * 10);
                final p = h == 2 ? Offset.lerp(remolino, arriba, s)! : (m.mezcla > 0 ? remolino : arriba);
                c.drawCircle(p, 5 * (h == 2 ? 1 - s * 0.6 : 1), Paint()..color = mz.b.color);
              default: // vinagre y bicarbonato: burbujas de CO₂
                final y = v.bottom - ((t * 80 + k * 23) % math.max(20, liquido.height + 40 + s * 60));
                c.drawCircle(
                    Offset(v.left + 12 + rx * (v.width - 24), y),
                    3 + (k % 3) * 2.0,
                    Paint()
                      ..color = Colors.white
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 2);
            }
          }
          if (mz.herramienta == 2 && h == 2) {
            c.drawRect(Rect.fromLTWH(liquido.left, liquido.top, liquido.width, 22 * s), Paint()..color = const Color(0xCCFFD54F));
          }
          if (mz.herramienta == 3) {
            // Espuma
            c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(v.left + 2, liquido.top - 10 - s * 50, v.width - 4, 14 + s * 50), const Radius.circular(10)),
                Paint()..color = const Color(0xDDFFFFFF));
            if (s > 0.3 || m.mezcla > 0.5) textoJuego(c, 'CO₂ 🫧', Offset(v.center.dx, v.top - 30 - s * 20), tam: 14, fondo: const Color(0xFF00897B));
          }
        }
        // Vaso
        c.drawRect(
            v,
            Paint()
              ..color = const Color(0x99263238)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
        textoJuego(c, mz.nombre, Offset(v.center.dx, v.bottom + 26), tam: 13, fondo: const Color(0xCC00695C));
        // Herramientas en uso
        if (h == 0) {
          estufa(c, Offset(v.center.dx, v.bottom + 14), 160, t);
          for (var k = 0; k < 6; k++) {
            final f = (t * 0.6 + k / 6) % 1;
            c.drawCircle(Offset(v.left + 25 + k * 24.0, v.top - f * 80), 6 + f * 8, Paint()..color = Color.fromRGBO(255, 255, 255, 0.8 * (1 - f)));
          }
        }
        if (h == 1) {
          // Embudo con papel filtro y otro vaso
          c.drawPath(
              Path()
                ..moveTo(410, 120)
                ..lineTo(510, 120)
                ..lineTo(468, 190)
                ..lineTo(452, 190)
                ..close(),
              Paint()..color = const Color(0xCCECEFF1));
          c.drawRect(const Rect.fromLTWH(452, 190, 16, 30), Paint()..color = const Color(0xCCECEFF1));
          final v2 = const Rect.fromLTWH(400, 225, 120, 75);
          c.drawRect(Rect.fromLTWH(v2.left + 4, v2.bottom - 60 * s, v2.width - 8, 60 * s - 4), Paint()..color = colorLiq);
          c.drawRect(
              v2,
              Paint()
                ..color = const Color(0x99263238)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3);
          if (s < 1) c.drawCircle(Offset(460, 200 + (t * 120) % 30), 4, Paint()..color = const Color(0xFF4FC3F7));
        }
        if (h == 2) textoJuego(c, '⏳ ${(s * 10).round()} min', Offset(v.right + 60, v.top + 20), tam: 14, fondo: const Color(0xFF6D4C41));
        if (h == 3) textoJuego(c, '👀 ¡Se formó algo nuevo!', Offset(v.right + 110, v.top + 30), tam: 13, fondo: const Color(0xFFE53935));
        // La cuchara que mezcla
        if (m.cuchara != null) dibujarEmoji(c, '🥄', m.cuchara!, 34);
        // Estante con utensilios
        if (m.fase == 0) {
          for (var k = 0; k < 2; k++) {
            final s2 = k == 0 ? mz.a : mz.b;
            final p = Offset(400 + k * 110.0, 160);
            final usado = m.agregadas.contains(k);
            dibujarEmoji(c, s2.emoji, p, 40);
            dibujarEmoji(c, s2.utensilio == 'cuchara' ? '🥄' : (s2.utensilio == 'gotero' ? '💉' : '🥛'), p.translate(0, 46), 26);
            textoJuego(c, '${usado ? '✅ ' : ''}${s2.nombre} (${s2.utensilio})', p.translate(0, 82), tam: 11, fondo: const Color(0xCC37474F));
          }
        }
      }),
    ];

Widget labMezclas(String actividad, {Color color = const Color(0xFF8E24AA)}) => PantallaMiniJuego<ModeloMezclas>(
      actividad: actividad,
      titulo: 'Laboratorio de mezclas',
      seccion: 'Laboratorio',
      color: color,
      crearModelo: ModeloMezclas.new,
      capas: capasMezclas,
      aprendizaje:
          'Las mezclas se separan evaporando, filtrando o dejando reposar. El vinagre y el bicarbonato forman un gas nuevo (CO₂): es un cambio permanente.',
      alArrastrar: (m, p) => m.mover(p),
      alSoltar: (m) => m.soltar(),
      control: AccionControl.arrastrar,
      meta: 'Agrega, mezcla y separa.',
      controles: (context, m) {
        if (!m.jugando) return const SizedBox();
        final mz = m.actual;
        return Wrap(spacing: 4, runSpacing: 4, children: [
          if (m.fase == 0) ...[
            if (!m.agregadas.contains(0))
              ChipEle(texto: '${mz.a.emoji} Agregar ${mz.a.nombre.toLowerCase()}', activo: true, color: const Color(0xFF0288D1), onTap: () => m.agregar(0)),
            if (!m.agregadas.contains(1))
              ChipEle(texto: '${mz.b.emoji} Agregar ${mz.b.nombre.toLowerCase()}', activo: true, color: const Color(0xFF00897B), onTap: () => m.agregar(1)),
            for (var i = 0; i < mezclasLab.length; i++)
              if (i != m.sel && !m.hechas.contains(i) && m.agregadas.isEmpty)
                ChipEle(texto: mezclasLab[i].nombre, activo: false, color: const Color(0xFF8E24AA), onTap: () => m.elegir(i)),
          ],
          if (m.fase == 2)
            for (var i = 0; i < herramientasMezcla.length; i++)
              ChipEle(texto: '${herramientasMezcla[i].$1} ${herramientasMezcla[i].$2}', activo: true, color: const Color(0xFF6D4C41), onTap: () => m.usar(i)),
          if (m.fase == 4)
            Parpadeo(
              activo: true,
              child: ChipEle(
                  texto: m.hechas.length == mezclasLab.length ? '🏁 Terminar' : 'Siguiente mezcla ▶',
                  activo: true,
                  color: const Color(0xFF2E7D32),
                  onTap: m.siguiente),
            ),
        ]);
      },
    );
