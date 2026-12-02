import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';
import 'motor.dart' show Emoji;

Widget _encabezado(String seccion, String titulo, Color color) => Positioned(
      left: 64,
      top: 10,
      right: 8,
      child: Row(children: [
        EtiquetaSeccion(seccion),
        const SizedBox(width: 10),
        Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo(titulo, tam: 22, color: oscurecer(color, 0.05)))),
      ]),
    );

// ===========================================================================
// La Jarra del Buen Beber
// ===========================================================================

class NivelJarra {
  const NivelJarra(this.nivel, this.nombre, this.cuanto, this.ejemplos, this.color, this.emojis);
  final int nivel;
  final String nombre, cuanto, ejemplos;
  final Color color;
  final String emojis;
}

const nivelesJarra = [
  NivelJarra(1, 'Agua simple potable', '6 a 8 vasos al día', 'Es la mejor bebida: hidrata sin azúcar. Tómala todo el día.', Color(0xFF29B6F6), '💧'),
  NivelJarra(
      2, 'Leche semidescremada y bebidas de soya sin azúcar', 'Hasta 2 vasos al día', 'Dan calcio y proteínas para tus huesos.', Color(0xFF90CAF9), '🥛'),
  NivelJarra(3, 'Café y té sin azúcar', 'Solo para personas adultas', 'Los niños no deben tomar café. Un té sin azúcar de vez en cuando está bien.',
      Color(0xFFA1887F), '🍵'),
  NivelJarra(
      4, 'Bebidas “light” con endulzantes', 'Mejor evitarlas', 'No tienen azúcar, pero sí endulzantes artificiales. Prefiere agua.', Color(0xFFFFCC80), '🧃'),
  NivelJarra(5, 'Jugos, leche entera y bebidas deportivas', 'Máximo medio vaso al día', 'Tienen muchas calorías. Mejor come la fruta entera.',
      Color(0xFFFFB74D), '🍊'),
  NivelJarra(6, 'Refrescos y aguas de sabor con azúcar', 'No se recomiendan', 'Tienen muchísima azúcar y casi nada de nutrientes: causan caries y sobrepeso.',
      Color(0xFFE57373), '🥤'),
];

class PantallaJarraBuenBeber extends StatefulWidget {
  const PantallaJarraBuenBeber({super.key, required this.actividad, this.color = const Color(0xFF43A047)});
  final String actividad;
  final Color color;
  @override
  State<PantallaJarraBuenBeber> createState() => PantallaJarraBuenBeberState();
}

class PantallaJarraBuenBeberState extends State<PantallaJarraBuenBeber> {
  final vistos = <int>{};
  int? _sel;
  int vasos = 0;

  bool get todosVistos => vistos.length == nivelesJarra.length;
  bool get listo => todosVistos && vasos >= 6 && vasos <= 8;

  void ver(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      _sel = i;
      vistos.add(i);
    });
  }

  void servirVaso() {
    if (vasos >= 10) return;
    HapticFeedback.lightImpact();
    setState(() => vasos++);
  }

  @override
  Widget build(BuildContext context) {
    final n = _sel == null ? null : nivelesJarra[_sel!];
    final texto = !todosVistos
        ? (n == null
            ? 'La Jarra del Buen Beber nos dice qué bebidas tomar y cuánto. Abajo está lo que más debes tomar; arriba, lo que menos. Toca cada nivel.'
            : 'Nivel ${n.nivel}: ${n.nombre}. ${n.cuanto}. ${n.ejemplos}')
        : (vasos < 6
            ? '¡Conoces toda la jarra! Ahora sirve los vasos de agua que debes tomar en un día. Llevas $vasos.'
            : vasos <= 8
                ? '¡Muy bien! $vasos vasos de agua al día mantienen tu cuerpo hidratado.'
                : '¡Son muchos! Con 6 a 8 vasos al día es suficiente para un niño.');
    return Escenario(
      velo: 0.12,
      colorVelo: widget.color,
      children: [
        const BotonVolverEscena(),
        _encabezado('2. Bebidas', 'La Jarra del Buen Beber', widget.color),
        Positioned(left: 0, top: 62, child: ZatiConGlobo(texto: texto, tamZati: 150, anchoGlobo: 228, altoGlobo: 186, tamLetra: 14, globoArriba: true)),
        // La jarra con sus 6 niveles (el 1 abajo y el más grande)
        Positioned(
          left: 250,
          top: 58,
          width: 300,
          height: 400,
          child: Reloj(
            builder: (_, t) => Stack(children: [
              Positioned.fill(child: CustomPaint(painter: _PintorJarra(t, _sel, vistos))),
              for (var i = 0; i < nivelesJarra.length; i++)
                Positioned(
                  left: 40 + i * 6.0,
                  right: 70 + i * 6.0,
                  top: 365 - (i + 1) * 54.0,
                  height: 52,
                  child: Semantics(
                    button: true,
                    label: 'Nivel ${i + 1}',
                    child: GestureDetector(
                      onTap: () => ver(i),
                      child: Parpadeo(
                        activo: !vistos.contains(i),
                        periodo: const Duration(milliseconds: 1300),
                        child: Container(
                          alignment: Alignment.center,
                          color: Colors.transparent,
                          child: Text('${i + 1}  ${nivelesJarra[i].emojis}',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white, shadows: [Shadow(blurRadius: 4)])),
                        ),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
        ),
        // Tarjeta del nivel o reto de los vasos
        Positioned(
          left: 560,
          top: 60,
          width: 294,
          height: 352,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration:
                BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: n?.color ?? widget.color, width: 3)),
            child: !todosVistos
                ? (n == null
                    ? const Center(child: IndicacionControl(accion: AccionControl.tocar, extra: 'cada nivel de la jarra.'))
                    : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Row(children: [
                          CircleAvatar(
                              backgroundColor: n.color, child: Text('${n.nivel}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900))),
                          const SizedBox(width: 8),
                          Emoji(n.emojis, tam: 34),
                        ]),
                        const SizedBox(height: 6),
                        Text(n.nombre, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(color: aclarar(n.color, 0.7), borderRadius: BorderRadius.circular(10)),
                          child: Text(n.cuanto, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                        ),
                        const SizedBox(height: 6),
                        Text(n.ejemplos, style: const TextStyle(fontSize: 14, height: 1.3)),
                        const Spacer(),
                        Text('Niveles vistos: ${vistos.length}/6', style: const TextStyle(fontWeight: FontWeight.w800)),
                      ]))
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Text('Sirve tu agua del día', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 6),
                    Wrap(spacing: 4, runSpacing: 4, children: [
                      for (var i = 0; i < 10; i++)
                        Icon(Icons.local_drink_rounded, size: 34, color: i < vasos ? const Color(0xFF29B6F6) : const Color(0xFFE0E0E0)),
                    ]),
                    const SizedBox(height: 8),
                    Text('$vasos vasos',
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF0277BD))),
                    const Spacer(),
                    Parpadeo(
                      activo: vasos < 6,
                      child: BotonJuego(texto: 'Servir un vaso', icono: Icons.water_drop_rounded, color: const Color(0xFF29B6F6), onTap: servirVaso),
                    ),
                    TextButton(onPressed: () => setState(() => vasos = 0), child: const Text('Empezar de nuevo')),
                  ]),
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
                titulo: '¡Sabes qué beber!',
                mensaje: 'El agua simple es la mejor bebida: de 6 a 8 vasos al día. Los refrescos y bebidas con azúcar no se recomiendan.',
              ),
            ),
          ),
      ],
    );
  }
}

class _PintorJarra extends CustomPainter {
  _PintorJarra(this.t, this.sel, this.vistos);
  final double t;
  final int? sel;
  final Set<int> vistos;

  @override
  void paint(Canvas c, Size s) {
    // Cuerpo de la jarra (más ancha abajo)
    final jarra = Path()
      ..moveTo(40, 365)
      ..lineTo(70, 40)
      ..lineTo(s.width - 100, 40)
      ..lineTo(s.width - 70, 365)
      ..close();
    c.save();
    c.clipPath(jarra);
    for (var i = 0; i < nivelesJarra.length; i++) {
      final y = 365 - (i + 1) * 54.0;
      final r = Rect.fromLTWH(0, y, s.width, 54);
      final activo = sel == i;
      c.drawRect(r, Paint()..color = nivelesJarra[i].color.withValues(alpha: vistos.contains(i) ? 0.95 : 0.55));
      // Ondas del líquido
      final ola = Path()..moveTo(0, y);
      for (var x = 0.0; x <= s.width; x += 10) {
        ola.lineTo(x, y + math.sin(x / 18 + t * 2 + i) * 2.5);
      }
      c.drawPath(
          ola,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.5)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
      if (activo) {
        c.drawRect(
            r.deflate(2),
            Paint()
              ..color = Colors.white
              ..style = PaintingStyle.stroke
              ..strokeWidth = 4);
        for (var k = 0; k < 5; k++) {
          final b = (t * 0.6 + k / 5) % 1;
          c.drawCircle(Offset(80 + k * 30.0, y + 50 - b * 44), 3, Paint()..color = Colors.white.withValues(alpha: 1 - b));
        }
      }
    }
    c.restore();
    c.drawPath(
        jarra,
        Paint()
          ..color = const Color(0xFF455A64)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5);
    // Asa y pico
    c.drawArc(
        Rect.fromLTWH(s.width - 110, 90, 90, 180),
        -math.pi / 2,
        math.pi,
        false,
        Paint()
          ..color = const Color(0xFF455A64)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10);
    c.drawPath(
        Path()
          ..moveTo(70, 40)
          ..lineTo(50, 22)
          ..lineTo(96, 40)
          ..close(),
        Paint()..color = const Color(0xFF455A64));
    textoEn(c, 'Más', const Offset(18, 340), tam: 11, color: Colors.white, fondo: const Color(0xFF29B6F6));
    textoEn(c, 'Menos', const Offset(22, 60), tam: 11, color: Colors.white, fondo: const Color(0xFFE57373));
  }

  @override
  bool shouldRepaint(_PintorJarra old) => true;
}

// ===========================================================================
// Búsqueda del tesoro del Plato del Bien Comer
// ===========================================================================

const gruposPlato = ['Verduras y frutas', 'Cereales', 'Leguminosas', 'Origen animal'];

class EsconditeTesoro {
  const EsconditeTesoro(this.lugar, this.icono, this.pos, this.emoji, this.alimento, this.grupo);
  final String lugar, emoji, alimento;
  final IconData icono;
  final Offset pos;

  /// Grupo del Plato del Bien Comer (−1 = no pertenece: comida chatarra).
  final int grupo;
}

const escondites = [
  EsconditeTesoro('Árbol', Icons.park_rounded, Offset(300, 120), '🥦', 'Brócoli', 0),
  EsconditeTesoro('Costal', Icons.shopping_bag_rounded, Offset(420, 300), '🌽', 'Elote', 1),
  EsconditeTesoro('Olla', Icons.soup_kitchen_rounded, Offset(560, 190), '🫘', 'Frijoles', 2),
  EsconditeTesoro('Gallinero', Icons.cottage_rounded, Offset(700, 110), '🥚', 'Huevo', 3),
  EsconditeTesoro('Canasta', Icons.shopping_basket_rounded, Offset(760, 290), '🍉', 'Sandía', 0),
  EsconditeTesoro('Caja', Icons.inventory_2_rounded, Offset(290, 330), '🍚', 'Arroz', 1),
  EsconditeTesoro('Maceta', Icons.local_florist_rounded, Offset(480, 120), '🍅', 'Jitomate', 0),
  EsconditeTesoro('Arbusto', Icons.grass_rounded, Offset(620, 350), '🥜', 'Cacahuates', 2),
  EsconditeTesoro('Cubeta', Icons.water_drop_rounded, Offset(820, 200), '🥛', 'Leche', 3),
  EsconditeTesoro('Piedra', Icons.landscape_rounded, Offset(380, 210), '🍬', 'Dulces', -1),
];

/// (texto de la pista, grupo que se busca)
const pistasTesoro = [
  ('Busca un CEREAL. Los granos se guardan en algo de tela.', 1),
  ('Busca una VERDURA. Está bajo algo alto que da sombra.', 0),
  ('Busca una LEGUMINOSA. Está donde se cocina la comida.', 2),
  ('Busca un alimento de ORIGEN ANIMAL. Está donde viven las gallinas.', 3),
  ('Busca una FRUTA. Está en algo que se lleva al mercado.', 0),
  ('Busca otro CEREAL. Está guardado en algo de cartón.', 1),
];

class BusquedaTesoro extends StatefulWidget {
  const BusquedaTesoro({super.key, required this.actividad, this.color = const Color(0xFF43A047)});
  final String actividad;
  final Color color;
  @override
  State<BusquedaTesoro> createState() => BusquedaTesoroState();
}

class BusquedaTesoroState extends State<BusquedaTesoro> {
  int pista = 0, errores = 0;
  final abiertos = <int>{};
  final encontrados = <int>[];
  String? _aviso;
  int? _ultimo;

  bool get terminado => pista >= pistasTesoro.length;

  void abrir(int i) {
    if (terminado) return;
    final e = escondites[i];
    final buscado = pistasTesoro[pista].$2;
    setState(() {
      _ultimo = i;
      if (e.grupo == buscado && !encontrados.contains(i)) {
        HapticFeedback.mediumImpact();
        abiertos.add(i);
        encontrados.add(i);
        pista++;
        _aviso = '¡Lo encontraste! ${e.alimento} es del grupo ${gruposPlato[e.grupo]}.';
      } else {
        HapticFeedback.heavyImpact();
        errores++;
        _aviso = e.grupo < 0
            ? '¡Ups! ${e.alimento}: no está en el Plato del Bien Comer. Busca otra vez.'
            : '${e.alimento} es del grupo ${gruposPlato[e.grupo]}, pero la pista pide ${gruposPlato[buscado]}.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final texto = terminado
        ? '¡Encontraste el tesoro! Tienes alimentos de todos los grupos del Plato del Bien Comer.'
        : (_aviso ?? 'Sigue las pistas y busca alimentos escondidos. Cada uno pertenece a un grupo del Plato del Bien Comer.');
    return Escenario(
      velo: 0.05,
      colorVelo: widget.color,
      children: [
        Positioned.fill(child: Reloj(builder: (_, t) => CustomPaint(painter: _PintorMapa(t, terminado)))),
        for (var i = 0; i < escondites.length; i++) _escondite(i),
        const BotonVolverEscena(),
        _encabezado('3. Búsqueda del tesoro', 'El tesoro del Plato del Bien Comer', widget.color),
        Positioned(
          left: 8,
          top: 60,
          width: 230,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF8D6E63), width: 3)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Icon(Icons.map_rounded, color: Color(0xFF6D4C41)),
                const SizedBox(width: 4),
                Text(terminado ? '¡Tesoro!' : 'Pista ${pista + 1} de ${pistasTesoro.length}',
                    style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF5D4037))),
              ]),
              const SizedBox(height: 4),
              if (!terminado) Text(pistasTesoro[pista].$1, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, height: 1.25)),
              const SizedBox(height: 6),
              Text(texto, style: const TextStyle(fontSize: 12.5, height: 1.25)),
              const SizedBox(height: 6),
              Wrap(spacing: 4, children: [for (final i in encontrados) Emoji(escondites[i].emoji, tam: 26)]),
            ]),
          ),
        ),
        if (!terminado)
          Positioned(
              left: 8, top: 432, child: IndicacionControl(accion: AccionControl.tocar, extra: 'un escondite para buscar.', color: widget.color, tam: 12.5)),
        if (terminado)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: errores == 0 ? 3 : (errores <= 3 ? 2 : 1),
                titulo: '¡Encontraste el tesoro!',
                mensaje: 'Un plato equilibrado tiene verduras y frutas, cereales, leguminosas y un poco de origen animal.',
              ),
            ),
          ),
      ],
    );
  }

  Widget _escondite(int i) {
    final e = escondites[i];
    final abierto = abiertos.contains(i);
    final visto = _ultimo == i;
    return Positioned(
      left: e.pos.dx - 36,
      top: e.pos.dy - 36,
      width: 72,
      height: 86,
      child: Semantics(
        button: true,
        label: 'Buscar en ${e.lugar}',
        child: Rebote(
          onTap: abierto ? null : () => abrir(i),
          child: Column(children: [
            SizedBox(
              height: 62,
              child: Stack(alignment: Alignment.center, children: [
                if (abierto || visto) Positioned(top: 0, child: Emoji(e.emoji, tam: 30)),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 350),
                  offset: abierto || visto ? const Offset(0, 0.35) : Offset.zero,
                  child: Icon(e.icono, size: 54, color: abierto ? const Color(0xFFBDBDBD) : const Color(0xFF5D4037)),
                ),
              ]),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(color: abierto ? ColoresJuego.correcto : const Color(0xCC5D4037), borderRadius: BorderRadius.circular(8)),
              child: Text(e.lugar, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 11.5)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _PintorMapa extends CustomPainter {
  _PintorMapa(this.t, this.abierto);
  final double t;
  final bool abierto;

  @override
  void paint(Canvas c, Size s) {
    // Mapa de papel con camino punteado hasta el cofre
    final papel = RRect.fromRectAndRadius(const Rect.fromLTWH(244, 56, 610, 418), const Radius.circular(24));
    c.drawRRect(papel, Paint()..color = const Color(0xFFFFECB3));
    c.drawRRect(
        papel,
        Paint()
          ..color = const Color(0xFF8D6E63)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4);
    final camino = Path()
      ..moveTo(270, 440)
      ..cubicTo(420, 380, 360, 250, 470, 270)
      ..cubicTo(560, 290, 470, 400, 540, 435);
    for (final m in camino.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 16) {
        final p = m.getTangentForOffset(d)!.position;
        c.drawCircle(p, 2.5, Paint()..color = const Color(0xFFA1887F));
      }
    }
    // Cofre del tesoro
    const cofre = Offset(540, 440);
    c.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: cofre, width: 44, height: 28), const Radius.circular(5)), Paint()..color = const Color(0xFF8D6E63));
    if (abierto) {
      for (var i = 0; i < 6; i++) {
        final a = -math.pi / 2 + (i - 2.5) * 0.35;
        c.drawLine(
            cofre,
            cofre + Offset(math.cos(a), math.sin(a)) * (30 + 8 * math.sin(t * 5 + i)),
            Paint()
              ..color = const Color(0xFFFFD54F)
              ..strokeWidth = 4);
      }
    }
    c.drawRect(Rect.fromCenter(center: cofre - const Offset(0, 16), width: 46, height: abierto ? 4 : 12), Paint()..color = const Color(0xFF6D4C41));
    textoEn(c, 'X', cofre + const Offset(0, 2), tam: 16, color: const Color(0xFFFFD54F));
  }

  @override
  bool shouldRepaint(_PintorMapa old) => true;
}
