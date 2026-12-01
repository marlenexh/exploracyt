import 'dart:math' as math;

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/tema1/aventura.dart' show BannerTitulo;
import '../biology/tema1/componentes.dart' show terminarPaso;
import '../biology/tema1/comunes.dart';
import '../biology/tema1/escenario.dart';
import '../ciencia/control_dispositivo.dart';
import 'base.dart';

/// Biología · Tema 2 · Actividad integradora: “¡Mantén viva tu célula!”.
/// Juego de estrategia y gestión de recursos hecho con Flame. El alumno elige
/// una célula (animal o vegetal) y la mantiene funcionando: toca sus
/// estructuras para que cada una haga su trabajo, administra energía,
/// nutrientes, oxígeno, agua y desechos, y resuelve situaciones inesperadas.
/// Debe completar la experiencia con las dos células.

/// Estructuras de la célula que se pueden tocar.
enum Estructura {
  entrada('Membrana: entrada', 'Deja entrar sustancias', Color(0xFFE0608B)),
  salida('Membrana: salida', 'Saca desechos y gases', Color(0xFFAD1457)),
  mitocondria('Mitocondria', 'Produce energía', Color(0xFFFF7043)),
  nucleo('Núcleo', 'Da las órdenes y repara', Color(0xFF7E57C2)),
  vacuola('Vacuola', 'Guarda agua y reservas', Color(0xFF29B6F6)),
  cloroplasto('Cloroplasto', 'Fabrica alimento con luz', Color(0xFF2E7D32));

  const Estructura(this.nombre, this.funcion, this.color);
  final String nombre, funcion;
  final Color color;
}

/// Recursos de la célula (0…100).
enum Recurso {
  energia('Energía', Icons.bolt_rounded, Color(0xFFFFB300)),
  nutrientes('Nutrientes', Icons.restaurant_rounded, Color(0xFFFF7043)),
  oxigeno('Oxígeno', Icons.air_rounded, Color(0xFF4FC3F7)),
  agua('Agua', Icons.water_drop_rounded, Color(0xFF1E88E5)),
  desechos('Desechos', Icons.delete_rounded, Color(0xFF8D6E63));

  const Recurso(this.nombre, this.icono, this.color);
  final String nombre;
  final IconData icono;
  final Color color;
}

/// Una situación inesperada: se resuelve tocando la estructura correcta.
class Situacion {
  const Situacion(this.texto, this.solucion, this.porque, {this.noche = false});
  final String texto, porque;
  final Estructura solucion;

  /// Si es true, mientras dura no hay luz (célula vegetal).
  final bool noche;
}

const situacionesAnimal = [
  Situacion('¡Se acumulan desechos! La célula se está ensuciando.', Estructura.salida, 'La membrana saca los desechos y el CO₂ de la célula.'),
  Situacion('¡Tu cuerpo hace ejercicio! La célula necesita mucha energía.', Estructura.mitocondria,
      'Las mitocondrias usan nutrientes y oxígeno para producir energía.'),
  Situacion('Afuera no hay alimento por un rato.', Estructura.vacuola, 'Las vacuolas guardan reservas que la célula puede usar.'),
  Situacion('¡Una parte de la célula se dañó!', Estructura.nucleo, 'El núcleo da las órdenes para reparar la célula.'),
  Situacion('Llega sangre con oxígeno y nutrientes.', Estructura.entrada, 'La membrana deja entrar lo que la célula necesita.'),
];

const situacionesVegetal = [
  Situacion('¡Llegó la noche! No hay luz para la fotosíntesis.', Estructura.mitocondria,
      'Sin luz no hay fotosíntesis: las mitocondrias usan el alimento guardado (respiración celular).',
      noche: true),
  Situacion('¡Sequía! Las raíces casi no traen agua.', Estructura.vacuola, 'La vacuola guarda agua y la suelta cuando falta.'),
  Situacion('Salió el sol muy fuerte.', Estructura.cloroplasto, 'Con luz, los cloroplastos fabrican alimento y sueltan oxígeno.'),
  Situacion('Se acumuló mucho oxígeno dentro de la célula.', Estructura.salida, 'La membrana deja salir el oxígeno que sobra al aire.'),
  Situacion('¡Una parte de la célula se dañó!', Estructura.nucleo, 'El núcleo da las órdenes para reparar la célula.'),
];

class ModeloCelulaViva extends ModeloJuego {
  static const duracion = 70.0, vidasMax = 3, tiempoSituacion = 9.0;

  bool vegetal = false;
  int vidas = vidasMax, resueltas = 0, fallidas = 0;
  double tiempo = 0, _proxima = 0;
  final recursos = <Recurso, double>{};
  Situacion? situacion;
  double restante = 0;
  int _indice = 0;
  String? aviso;
  Estructura? activa;
  double _brilloActiva = 0;
  final _ultimoUso = <Estructura, double>{};

  /// Tipos de célula ya completados (se necesitan los dos).
  final completadas = <bool>{};

  bool get noche => vegetal && situacion?.noche == true;
  List<Situacion> get _situaciones => vegetal ? situacionesVegetal : situacionesAnimal;
  List<Estructura> get estructuras => vegetal ? Estructura.values : Estructura.values.where((e) => e != Estructura.cloroplasto).toList();

  void elegir(bool esVegetal) {
    vegetal = esVegetal;
    notifyListeners();
  }

  @override
  void reiniciar() {
    vidas = vidasMax;
    resueltas = fallidas = 0;
    tiempo = 0;
    _proxima = 6;
    _indice = 0;
    situacion = null;
    aviso = null;
    activa = null;
    _ultimoUso.clear();
    recursos
      ..clear()
      ..addAll({Recurso.energia: 60, Recurso.nutrientes: 50, Recurso.oxigeno: 50, Recurso.agua: 60, Recurso.desechos: 15});
  }

  double r(Recurso x) => recursos[x] ?? 0;
  void _sumar(Recurso x, double v) => recursos[x] = (r(x) + v).clamp(0.0, 100.0);

  /// Toca una estructura: hace su trabajo (y puede resolver la situación).
  void tocar(Estructura e) {
    if (!jugando) return;
    final ahora = tiempo;
    if (ahora - (_ultimoUso[e] ?? -9) < 0.4) return; // evita tocar muy seguido
    _ultimoUso[e] = ahora;
    activa = e;
    _brilloActiva = 0.6;
    aviso = null;
    switch (e) {
      case Estructura.entrada:
        if (vegetal) {
          _sumar(Recurso.agua, 18);
          _sumar(Recurso.oxigeno, 4);
          aviso = 'Entran agua y dióxido de carbono (CO₂).';
        } else {
          _sumar(Recurso.nutrientes, 18);
          _sumar(Recurso.oxigeno, 18);
          aviso = 'Entran nutrientes y oxígeno.';
        }
      case Estructura.salida:
        _sumar(Recurso.desechos, -30);
        if (vegetal) _sumar(Recurso.oxigeno, -12);
        aviso = vegetal ? 'Salen los desechos y el oxígeno que sobra.' : 'Salen los desechos y el CO₂.';
      case Estructura.mitocondria:
        if (r(Recurso.nutrientes) < 10 || r(Recurso.oxigeno) < 10) {
          aviso = 'La mitocondria necesita nutrientes y oxígeno. ${vegetal ? 'Usa los cloroplastos o la entrada.' : 'Déjalos entrar por la membrana.'}';
        } else {
          _sumar(Recurso.nutrientes, -10);
          _sumar(Recurso.oxigeno, -10);
          _sumar(Recurso.energia, 26);
          _sumar(Recurso.desechos, 8);
          aviso = '¡Energía! (también se produce CO₂ como desecho)';
        }
      case Estructura.nucleo:
        _sumar(Recurso.energia, -4);
        aviso = 'El núcleo da órdenes a toda la célula.';
      case Estructura.vacuola:
        if (vegetal) {
          _sumar(Recurso.agua, 14);
          aviso = 'La vacuola suelta agua guardada.';
        } else {
          _sumar(Recurso.nutrientes, 12);
          _sumar(Recurso.agua, 6);
          aviso = 'La vacuola entrega reservas.';
        }
      case Estructura.cloroplasto:
        if (noche) {
          aviso = 'De noche no hay luz: los cloroplastos no pueden hacer fotosíntesis.';
        } else if (r(Recurso.agua) < 8) {
          aviso = 'Sin agua no hay fotosíntesis. Deja entrar agua.';
        } else {
          _sumar(Recurso.agua, -8);
          _sumar(Recurso.nutrientes, 20);
          _sumar(Recurso.oxigeno, 16);
          aviso = 'Fotosíntesis: con luz, agua y CO₂ se fabrica alimento y sale oxígeno.';
        }
    }
    final s = situacion;
    if (s != null) {
      if (e == s.solucion) {
        resueltas++;
        puntos++;
        aviso = '✅ ¡Bien resuelto! ${s.porque}';
        efecto(posicionDe(e), const Color(0xFF66BB6A), '¡Resuelto!');
        situacion = null;
        _proxima = 8;
      } else {
        aviso = '🤔 ${e.nombre} no resuelve esto. Piensa: ¿qué estructura ayuda? (${s.texto})';
      }
    } else {
      efecto(posicionDe(e), e.color);
    }
    notifyListeners();
  }

  /// Dónde está cada estructura en el área de juego.
  Offset posicionDe(Estructura e) => switch (e) {
        Estructura.entrada => const Offset(70, 175),
        Estructura.salida => const Offset(538, 175),
        Estructura.mitocondria => const Offset(400, 255),
        Estructura.nucleo => const Offset(250, 150),
        Estructura.vacuola => Offset(vegetal ? 300 : 210, vegetal ? 230 : 265),
        Estructura.cloroplasto => const Offset(420, 95),
      };

  /// Estructura más cercana a un toque (o null).
  Estructura? estructuraEn(Offset p) {
    Estructura? mejor;
    var d = 55.0;
    for (final e in estructuras) {
      final dd = (posicionDe(e) - p).distance;
      if (dd < d) {
        d = dd;
        mejor = e;
      }
    }
    return mejor;
  }

  void _enfermar(String porque) {
    vidas--;
    errores++;
    aviso = '💔 $porque';
    efecto(const Offset(anchoJuego / 2, altoJuego / 2), const Color(0xFFE53935), '💔');
    // La célula se recupera un poco para seguir
    recursos[Recurso.energia] = math.max(r(Recurso.energia), 35);
    recursos[Recurso.agua] = math.max(r(Recurso.agua), 35);
    recursos[Recurso.desechos] = math.min(r(Recurso.desechos), 60);
    if (vidas <= 0) terminar(false);
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (_brilloActiva > 0) _brilloActiva -= dt;
    // La célula trabaja: gasta energía y agua, produce desechos
    _sumar(Recurso.energia, -2.6 * dt);
    _sumar(Recurso.agua, -1.3 * dt);
    _sumar(Recurso.desechos, 1.4 * dt);
    if (vegetal && !noche) _sumar(Recurso.oxigeno, -0.4 * dt);
    if (!vegetal) _sumar(Recurso.oxigeno, -0.8 * dt);
    // Situaciones inesperadas
    final s = situacion;
    if (s == null) {
      _proxima -= dt;
      if (_proxima <= 0) {
        situacion = _situaciones[_indice % _situaciones.length];
        _indice++;
        restante = tiempoSituacion;
        aviso = null;
        notifyListeners();
      }
    } else {
      restante -= dt;
      if (restante <= 0) {
        fallidas++;
        situacion = null;
        _proxima = 6;
        _enfermar('No se resolvió a tiempo. ${s.porque}');
        notifyListeners();
        if (terminado) return;
      }
    }
    // Problemas de la célula
    if (r(Recurso.energia) <= 0) {
      _enfermar('¡Sin energía! Usa la mitocondria (necesita nutrientes y oxígeno).');
    } else if (r(Recurso.desechos) >= 100) {
      _enfermar('¡Demasiados desechos! Sácalos por la membrana.');
    } else if (r(Recurso.agua) <= 0) {
      _enfermar('¡Sin agua! Déjala entrar por la membrana${vegetal ? ' o usa la vacuola' : ''}.');
    }
    if (terminado) return;
    if (tiempo >= duracion) {
      completadas.add(vegetal);
      terminar(true);
    }
  }

  @override
  int get estrellas => errores == 0 ? 3 : (errores <= 1 ? 2 : 1);

  @override
  String get marcador => '';

  @override
  String get mensaje {
    if (terminado) {
      return gano
          ? '¡Tu célula ${vegetal ? 'vegetal' : 'animal'} siguió viva! Todas sus partes trabajaron en equipo.'
          : 'Tu célula se enfermó. Revisa qué necesita cada estructura e inténtalo otra vez.';
    }
    final s = situacion;
    if (s != null) return '⚠️ ${s.texto}';
    return aviso ?? 'Mantén los recursos en verde: toca cada estructura para que haga su trabajo.';
  }

  double get brilloActiva => _brilloActiva.clamp(0.0, 0.6) / 0.6;
}

List<Component> capasCelulaViva(ModeloCelulaViva m) => [
      CapaJuego((c) {
        final t = m.tiempo;
        const area = Rect.fromLTWH(0, 0, anchoJuego, altoJuego);
        final noche = m.noche;
        c.drawRect(area, Paint()..color = noche ? const Color(0xFF1A237E) : (m.vegetal ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0)));
        if (m.vegetal && !noche) c.drawCircle(const Offset(575, 28), 20, Paint()..color = const Color(0xFFFFD54F));
        if (noche) {
          for (var i = 0; i < 12; i++) {
            c.drawCircle(Offset((i * 53.0) % anchoJuego, 10 + (i * 37.0) % 40), 1.5, Paint()..color = Colors.white70);
          }
        }
        // La célula
        final celula = const Rect.fromLTWH(40, 40, 528, 280);
        if (m.vegetal) {
          final rr = RRect.fromRectAndRadius(celula, const Radius.circular(26));
          c.drawRRect(rr, Paint()..color = const Color(0xFFF1F8E9).withValues(alpha: noche ? 0.7 : 1));
          c.drawRRect(
              rr,
              Paint()
                ..color = const Color(0xFF689F38)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 10);
        } else {
          final forma = Path();
          for (var k = 0; k <= 60; k++) {
            final a = k / 60 * 2 * math.pi;
            final rr = 1 + 0.03 * math.sin(a * 5 + t);
            final q = celula.center + Offset(math.cos(a) * celula.width / 2 * rr, math.sin(a) * celula.height / 2 * rr);
            k == 0 ? forma.moveTo(q.dx, q.dy) : forma.lineTo(q.dx, q.dy);
          }
          forma.close();
          c.drawPath(forma, Paint()..color = const Color(0xFFFFE0B2));
          c.drawPath(
              forma,
              Paint()
                ..color = const Color(0xFFE0608B)
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6);
        }
        // Partículas según los recursos
        final rnd = math.Random(3);
        void puntos(Recurso r, Color color, double tam) {
          final n = (m.r(r) / 12).round();
          for (var i = 0; i < n; i++) {
            final base = Offset(celula.left + 40 + rnd.nextDouble() * (celula.width - 80), celula.top + 30 + rnd.nextDouble() * (celula.height - 60));
            c.drawCircle(base + Offset(math.sin(t * 1.3 + i) * 8, math.cos(t + i * 2) * 6), tam, Paint()..color = color.withValues(alpha: 0.8));
          }
        }

        puntos(Recurso.nutrientes, const Color(0xFFFF9800), 4);
        puntos(Recurso.oxigeno, const Color(0xFF4FC3F7), 4);
        puntos(Recurso.desechos, const Color(0xFF8D6E63), 3.5);
        // Estructuras
        for (final e in m.estructuras) {
          final p = m.posicionDe(e);
          final activa = m.activa == e ? m.brilloActiva : 0.0;
          final pide = m.situacion?.solucion == e && (t * 2).floor().isEven;
          if (activa > 0 || pide) {
            c.drawCircle(p, 40 + 6 * activa, Paint()..color = (pide ? const Color(0x66FFEB3B) : e.color.withValues(alpha: 0.35 * activa)));
          }
          switch (e) {
            case Estructura.entrada:
            case Estructura.salida:
              final entra = e == Estructura.entrada;
              c.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: p, width: 34, height: 56), const Radius.circular(12)), Paint()..color = e.color);
              for (var i = 0; i < 3; i++) {
                final k = (t * 0.8 + i / 3) % 1;
                final x = entra ? p.dx - 30 + k * 60 : p.dx - 30 + k * 60;
                c.drawLine(
                    Offset(x, p.dy - 8 + i * 8),
                    Offset(x + 8, p.dy - 8 + i * 8),
                    Paint()
                      ..color = Colors.white
                      ..strokeWidth = 2);
              }
              textoJuego(c, entra ? '➡ Entrada' : 'Salida ➡', p + const Offset(0, 40), tam: 11, fondo: e.color);
            case Estructura.mitocondria:
              c.drawOval(Rect.fromCenter(center: p, width: 76, height: 36), Paint()..color = const Color(0xFFFF7043));
              for (var k = 0; k < 4; k++) {
                c.drawArc(
                    Rect.fromCenter(center: p + Offset(-24 + k * 16.0, 0), width: 14, height: 24),
                    0,
                    math.pi,
                    false,
                    Paint()
                      ..color = const Color(0xFFFFCCBC)
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 2);
              }
              textoJuego(c, 'Mitocondria', p + const Offset(0, 30), tam: 11, fondo: e.color);
            case Estructura.nucleo:
              c.drawCircle(p, 36, Paint()..color = const Color(0xFF9575CD));
              c.drawCircle(p, 14, Paint()..color = const Color(0xFF4527A0));
              textoJuego(c, 'Núcleo', p + const Offset(0, 46), tam: 11, fondo: e.color);
            case Estructura.vacuola:
              final lleno = (m.r(Recurso.agua) / 100).clamp(0.2, 1.0);
              final tam = m.vegetal ? 90.0 : 40.0;
              c.drawOval(Rect.fromCenter(center: p, width: tam * (0.6 + 0.4 * lleno) * 1.4, height: tam * (0.6 + 0.4 * lleno)),
                  Paint()..color = const Color(0xFF81D4FA));
              textoJuego(c, 'Vacuola', p + Offset(0, tam * 0.5 + 12), tam: 11, fondo: e.color);
            case Estructura.cloroplasto:
              for (var k = 0; k < 3; k++) {
                final q = p + Offset(-34 + k * 34.0, k.isOdd ? 10 : 0);
                c.drawOval(
                    Rect.fromCenter(center: q, width: 34, height: 18),
                    Paint()
                      ..color =
                          noche ? const Color(0xFF33691E) : Color.lerp(const Color(0xFF2E7D32), const Color(0xFF76FF03), 0.5 + 0.5 * math.sin(t * 3 + k))!);
              }
              textoJuego(c, 'Cloroplastos', p + const Offset(0, 28), tam: 11, fondo: e.color);
          }
        }
        if (noche) textoJuego(c, '🌙 Noche: sin luz', const Offset(anchoJuego / 2, 16), tam: 13, fondo: const Color(0xCC000000));
      }),
    ];

/// Pantalla del juego: elegir célula, jugar con las dos y terminar.
class JuegoCelulaViva extends StatefulWidget {
  const JuegoCelulaViva({super.key, required this.actividad, this.color = const Color(0xFFFF8A00)});
  final String actividad;
  final Color color;
  @override
  State<JuegoCelulaViva> createState() => JuegoCelulaVivaState();
}

class JuegoCelulaVivaState extends State<JuegoCelulaViva> {
  final modelo = ModeloCelulaViva();
  late final juego = JuegoFlame<ModeloCelulaViva>(modelo, capasCelulaViva);
  bool _elegido = false;
  int _erroresTotales = 0;

  void elegirCelula(bool vegetal) {
    HapticFeedback.lightImpact();
    modelo.elegir(vegetal);
    setState(() => _elegido = true);
  }

  void jugar() {
    HapticFeedback.lightImpact();
    modelo.empezar();
  }

  void _otraCelula() {
    _erroresTotales += modelo.errores;
    modelo.terminado = false;
    setState(() => _elegido = false);
  }

  void _terminar() {
    final errores = _erroresTotales + modelo.errores;
    terminarPaso(
      context,
      actividad: widget.actividad,
      estrellas: errores == 0 ? 3 : (errores <= 2 ? 2 : 1),
      titulo: '¡Mantuviste vivas tus células!',
      mensaje: 'Las dos células necesitan energía, agua y sacar desechos. La vegetal además fabrica su alimento con luz en los cloroplastos.',
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: modelo,
        builder: (context, _) {
          final m = modelo;
          final ambas = m.completadas.length == 2;
          return Escenario(
            velo: 0.08,
            colorVelo: widget.color,
            children: [
              const BotonVolverEscena(),
              Positioned(
                left: 64,
                top: 10,
                right: 8,
                child: Row(children: [
                  const EtiquetaSeccion('Videojuego'),
                  const SizedBox(width: 10),
                  Flexible(
                      child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo('¡Mantén viva tu célula!', tam: 22, color: oscurecer(widget.color, 0.05)))),
                ]),
              ),
              // Recursos y situación
              Positioned(
                left: 8,
                top: 60,
                width: 228,
                height: 410,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(_elegido ? 'Célula ${m.vegetal ? 'vegetal' : 'animal'}' : 'Elige tu célula',
                        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: oscurecer(widget.color, 0.2))),
                    if (m.jugando || m.terminado) ...[
                      Text('${'❤️' * m.vidas}${'🤍' * (ModeloCelulaViva.vidasMax - m.vidas)}  ⏱ ${math.max(0, ModeloCelulaViva.duracion - m.tiempo).ceil()} s',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      for (final r in Recurso.values) _barra(r, m.r(r)),
                    ],
                    const SizedBox(height: 6),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: m.situacion != null ? const Color(0xFFFFF3E0) : const Color(0xFFF3E5F5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: m.situacion != null ? const Color(0xFFFF6F00) : Colors.transparent, width: 2),
                        ),
                        child: SingleChildScrollView(
                          child: Text(
                            _elegido
                                ? (m.situacion != null ? '${m.mensaje}\n⏳ ${m.restante.ceil()} s para resolverlo' : m.mensaje)
                                : 'Tienes que mantener viva una célula animal y una vegetal. Elige con cuál empezar.',
                            style: const TextStyle(fontSize: 12.5, height: 1.25, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
              // Área de juego (Flame)
              Positioned(
                left: 244,
                top: 60,
                width: anchoJuego,
                height: altoJuego,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(children: [
                    Positioned.fill(child: GameWidget(game: juego)),
                    Positioned.fill(
                      child: GestureDetector(
                        key: const ValueKey('area_celula_viva'),
                        behavior: HitTestBehavior.translucent,
                        onTapDown: (d) {
                          final e = m.estructuraEn(d.localPosition);
                          if (e != null) m.tocar(e);
                        },
                      ),
                    ),
                    if (!_elegido) Positioned.fill(child: _eleccion(m)),
                    if (_elegido && !m.jugando && !m.terminado)
                      Center(
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          IndicacionControl(accion: AccionControl.tocar, extra: 'las estructuras para que trabajen.', color: oscurecer(widget.color, 0.15)),
                          const SizedBox(height: 10),
                          Tooltip(
                            message: '¡Jugar!',
                            child: BotonJuego(texto: '¡Jugar!', icono: Icons.play_arrow_rounded, color: const Color(0xFF2DB84C), onTap: jugar),
                          ),
                        ]),
                      ),
                    if (m.terminado) Center(child: _final(m, ambas)),
                  ]),
                ),
              ),
              // Funciones de cada estructura (ayuda rápida)
              if (_elegido)
                Positioned(
                  left: 244,
                  top: 416,
                  width: anchoJuego,
                  child: Wrap(spacing: 4, runSpacing: 4, children: [
                    for (final e in m.estructuras)
                      Tooltip(
                        message: e.funcion,
                        child: Rebote(
                          onTap: () => m.tocar(e),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(color: e.color, borderRadius: BorderRadius.circular(10)),
                            child: Text('${e.nombre.replaceFirst('Membrana: entrada', 'Entrada').replaceFirst('Membrana: salida', 'Salida')}: ${e.funcion}',
                                style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w800)),
                          ),
                        ),
                      ),
                  ]),
                ),
            ],
          );
        },
      );

  Widget _barra(Recurso r, double v) {
    final malo = r == Recurso.desechos ? v > 70 : v < 25;
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(children: [
        Icon(r.icono, size: 16, color: r.color),
        const SizedBox(width: 4),
        SizedBox(width: 64, child: Text(r.nombre, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))),
        Expanded(
          child: Parpadeo(
            activo: malo,
            periodo: const Duration(milliseconds: 500),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                  value: v / 100, minHeight: 10, color: malo ? const Color(0xFFE53935) : r.color, backgroundColor: const Color(0xFFEEEEEE)),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _eleccion(ModeloCelulaViva m) => ColoredBox(
        color: const Color(0xE6FFFFFF),
        child: Center(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (final (vegetal, nombre, icono, color) in const [
              (false, 'Célula animal', Icons.pets_rounded, Color(0xFFE0608B)),
              (true, 'Célula vegetal', Icons.eco_rounded, Color(0xFF43A047)),
            ])
              Padding(
                padding: const EdgeInsets.all(10),
                child: Parpadeo(
                  activo: !m.completadas.contains(vegetal),
                  periodo: const Duration(milliseconds: 1300),
                  child: Rebote(
                    onTap: () => elegirCelula(vegetal),
                    child: Container(
                      width: 210,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: color, width: 4),
                        boxShadow: [BoxShadow(color: oscurecer(color, 0.3), offset: const Offset(0, 4))],
                      ),
                      child: Column(children: [
                        Icon(icono, size: 60, color: color),
                        Text(nombre, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: color)),
                        const SizedBox(height: 4),
                        Text(
                            vegetal
                                ? 'Fabrica su alimento con luz (cloroplastos) y guarda agua en una vacuola grande.'
                                : 'Recibe nutrientes y oxígeno, y los convierte en energía.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12.5)),
                        if (m.completadas.contains(vegetal))
                          const Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Text('✅ ¡Completada!', style: TextStyle(fontWeight: FontWeight.w900, color: ColoresJuego.correcto)),
                          ),
                      ]),
                    ),
                  ),
                ),
              ),
          ]),
        ),
      );

  Widget _final(ModeloCelulaViva m, bool ambas) => Container(
        width: 380,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: widget.color, width: 4),
          boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 12)],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(m.gano ? '🏆 ¡Tu célula sigue viva!' : '💪 ¡Casi!',
              style: TextStyle(fontFamily: 'LilitaOne', fontSize: 24, color: oscurecer(widget.color, 0.2))),
          Text(m.mensaje, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          Text('Situaciones resueltas: ${m.resueltas}', style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 6, alignment: WrapAlignment.center, children: [
            Tooltip(message: 'Jugar otra vez', child: BotonJuego(texto: 'Otra vez', icono: Icons.replay_rounded, color: const Color(0xFF7C4DFF), onTap: jugar)),
            if (m.gano && !ambas)
              Tooltip(
                message: 'Ahora la otra célula',
                child: BotonJuego(
                    texto: 'Ahora la célula ${m.vegetal ? 'animal' : 'vegetal'}',
                    icono: Icons.swap_horiz_rounded,
                    color: const Color(0xFF2DB84C),
                    onTap: _otraCelula),
              ),
            if (ambas)
              Tooltip(
                message: 'Terminar',
                child: BotonJuego(texto: 'Terminar', icono: Icons.check_rounded, color: const Color(0xFF2DB84C), onTap: _terminar),
              ),
          ]),
        ]),
      );
}
