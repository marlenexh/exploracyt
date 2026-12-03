import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../biology/temas/motor.dart' show dibujarEmoji;
import '../ciencia/control_dispositivo.dart';
import '../electronica/comun.dart' show ChipEle;
import '../minijuegos/base.dart';
import 'q4_descomposicion.dart' show alimentoDescompuesto, malOlor;

/// Química · Tema 4 · Misión 2: juego de investigación y rompecabezas. El
/// explorador resuelve casos reuniendo evidencias con instrumentos,
/// comparando muestras y haciendo experimentos virtuales.

Paint _p(Color c) => Paint()..color = c;

const instrumentos = [
  ('lupa', '🔎', 'Lupa'),
  ('micro', '🔬', 'Microscopio'),
  ('termo', '🌡️', 'Termómetro'),
  ('nariz', '👃', 'Olfato'),
  ('exp', '🧪', 'Experimento')
];

class Evidencia {
  const Evidencia(this.texto, {this.clave = false});
  final String texto;

  /// Si es necesaria para resolver el caso.
  final bool clave;
}

class ObjetoCaso {
  const ObjetoCaso(this.id, this.nombre, this.dibujo, this.pos, this.evidencias, {this.deterioro = 0, this.emoji = false});
  final String id, nombre, dibujo;
  final Offset pos;
  final double deterioro;

  /// Si [dibujo] es un emoji (y no un alimento dibujado).
  final bool emoji;
  final Map<String, Evidencia> evidencias;
}

class CasoCientifico {
  const CasoCientifico(this.titulo, this.emoji, this.historia, this.objetos, this.pregunta, this.opciones, this.explicacion);
  final String titulo, emoji, historia, pregunta, explicacion;
  final List<ObjetoCaso> objetos;

  /// La primera es la correcta.
  final List<String> opciones;
}

const casosCientificos = [
  CasoCientifico(
    'El lonche misterioso',
    '🍞',
    'El pan del lonche de Ana tiene manchas verdes. Estuvo 5 días en una bolsa cerrada dentro de su mochila.',
    [
      ObjetoCaso('pan', 'Pan', 'pan', Offset(90, 190), deterioro: 0.85, {
        'lupa': Evidencia('Manchas verdes y vellosas sobre el pan.', clave: true),
        'micro': Evidencia('Hilitos (hifas) con bolitas de esporas: ¡es moho!', clave: true),
        'nariz': Evidencia('Huele a humedad y a guardado.'),
      }),
      ObjetoCaso('bolsa', 'Bolsa', '🛍️', Offset(220, 150), emoji: true, {
        'lupa': Evidencia('Tiene gotitas de agua por dentro: hay mucha humedad.', clave: true),
      }),
      ObjetoCaso('mochila', 'Mochila', '🎒', Offset(320, 230), emoji: true, {
        'termo': Evidencia('Dentro de la mochila hay 30 °C: estuvo al sol.', clave: true),
        'lupa': Evidencia('Una mochila con libros y colores.'),
      }),
    ],
    '¿Qué le pasó al pan?',
    ['Le creció moho por la humedad y el calor', 'Se oxidó con el aire', 'Se congeló en la mochila'],
    'El moho necesita humedad y calor: dentro de la bolsa en la mochila tuvo las dos cosas.',
  ),
  CasoCientifico(
    'La leche de la fiesta',
    '🥛',
    'Después de la fiesta, la leche que quedó en la mesa sabe agria y tiene grumos.',
    [
      ObjetoCaso('leche', 'Leche', 'leche', Offset(90, 190), deterioro: 0.8, {
        'nariz': Evidencia('Huele agrio.', clave: true),
        'micro': Evidencia('Muchísimas bacterias en forma de bastoncito.', clave: true),
        'lupa': Evidencia('Tiene grumos blancos.'),
      }),
      ObjetoCaso('etiqueta', 'Etiqueta', '🏷️', Offset(220, 150), emoji: true, {
        'lupa': Evidencia('La fecha de caducidad es dentro de un mes: no estaba caducada.', clave: true),
      }),
      ObjetoCaso('mesa', 'Mesa junto a la ventana', '☀️', Offset(330, 90), emoji: true, {
        'termo': Evidencia('Junto a la ventana hay 28 °C. La leche estuvo ahí 8 horas.', clave: true),
      }),
    ],
    '¿Por qué se agrió la leche?',
    ['Las bacterias crecieron fuera del refri', 'Ya estaba caducada', 'Le cayó jugo de limón'],
    'Con el calor, las bacterias se multiplican muy rápido y producen ácido: la leche se agria.',
  ),
  CasoCientifico(
    'Las manzanas cafés',
    '🍎',
    'En el frutero, las rebanadas de manzana se pusieron cafés en 20 minutos, ¡pero la manzana entera no!',
    [
      ObjetoCaso('rebanada', 'Rebanada', 'manzana_cortada', Offset(90, 190), deterioro: 0.75, {
        'lupa': Evidencia('La parte cortada está café, pero no tiene moho.', clave: true),
        'micro': Evidencia('No hay mohos ni bacterias: los microorganismos no fueron.', clave: true),
      }),
      ObjetoCaso('entera', 'Manzana entera', 'manzana', Offset(220, 180), {
        'lupa': Evidencia('La cáscara la protege del aire: está blanca por dentro.', clave: true),
      }),
      ObjetoCaso('limon', 'Limón', '🍋', Offset(330, 240), emoji: true, {
        'exp': Evidencia('Experimento: una rebanada con jugo de limón sigue blanca, porque el limón frena la oxidación.', clave: true),
      }),
    ],
    '¿Por qué se pusieron cafés?',
    ['El oxígeno del aire las oxidó', 'Les creció moho', 'Se cocinaron con el sol'],
    'Al cortar la manzana, el oxígeno del aire reacciona con su pulpa: es la oxidación, un cambio químico.',
  ),
  CasoCientifico(
    'Las fresas del mercado',
    '🍓',
    'Dos puestos venden fresas del mismo campo. En uno siguen frescas y en el otro ya tienen moho blanco.',
    [
      ObjetoCaso('puesto1', 'Puesto 1', 'fresa', Offset(90, 190), {
        'termo': Evidencia('Puesto 1: las fresas están en una hielera a 4 °C.', clave: true),
        'lupa': Evidencia('Fresas rojas y firmes.'),
      }),
      ObjetoCaso('puesto2', 'Puesto 2', 'fresa', Offset(230, 190), deterioro: 0.85, {
        'termo': Evidencia('Puesto 2: las fresas están al sol, a 32 °C.', clave: true),
        'lupa': Evidencia('Moho blanco como algodón.', clave: true),
        'micro': Evidencia('Hifas de moho creciendo.'),
      }),
      ObjetoCaso('camaras', 'Cámaras de prueba', '🧪', Offset(340, 90), emoji: true, {
        'exp': Evidencia('Experimento: fresas iguales en frío y en calor; las del calor se echan a perder primero.', clave: true),
      }),
    ],
    '¿Por qué se echaron a perder las fresas del puesto 2?',
    ['El calor aceleró el crecimiento del moho', 'Eran de otro campo', 'La hielera las echó a perder'],
    'El calor hace que el moho crezca mucho más rápido; el frío de la hielera lo frena.',
  ),
];

class ModeloDetective extends ModeloJuego {
  int caso = 0;
  String herramienta = 'lupa';
  final encontradas = <String>{};
  bool resolviendo = false;
  String? aviso;
  double pausa = 0, tiempo = 0;
  bool _resuelto = false;

  CasoCientifico get actual => casosCientificos[caso];
  int get clavesTotal => actual.objetos.fold(0, (n, o) => n + o.evidencias.values.where((e) => e.clave).length);
  int get clavesHalladas => [
        for (final o in actual.objetos)
          for (final e in o.evidencias.entries)
            if (e.value.clave && encontradas.contains('${o.id}:${e.key}')) 1
      ].length;
  bool get puedeResolver => clavesHalladas == clavesTotal;

  @override
  void reiniciar() {
    caso = 0;
    _nuevo();
  }

  void _nuevo() {
    herramienta = 'lupa';
    encontradas.clear();
    resolviendo = _resuelto = false;
    aviso = null;
    pausa = 0;
  }

  @override
  void paso(double dt) {
    tiempo += dt;
    if (pausa > 0) {
      pausa -= dt;
      if (pausa <= 0 && _resuelto) {
        if (caso == casosCientificos.length - 1) return terminar(true);
        caso++;
        _nuevo();
        notifyListeners();
      }
    }
  }

  void elegirHerramienta(String h) {
    herramienta = h;
    resolviendo = false;
    notifyListeners();
  }

  void examinar(int i) {
    if (!jugando || pausa > 0) return;
    final o = actual.objetos[i];
    final e = o.evidencias[herramienta];
    final inst = instrumentos.firstWhere((x) => x.$1 == herramienta);
    if (e == null) {
      aviso =
          '${inst.$2} Con ${inst.$3 == 'Olfato' ? 'el olfato' : 'el ${inst.$3.toLowerCase()}'} no encuentras nada importante en: ${o.nombre.toLowerCase()}. Prueba otro instrumento.';
    } else {
      final nueva = encontradas.add('${o.id}:$herramienta');
      aviso = '${inst.$2} ${e.texto}';
      if (nueva && e.clave) {
        HapticFeedback.mediumImpact();
        efecto(o.pos, const Color(0xFFFFEB3B), '¡Evidencia!');
        if (puedeResolver) aviso = '${aviso!} 🧩 ¡Ya tienes todas las evidencias! Presiona «Resolver el caso».';
      }
    }
    notifyListeners();
  }

  void tocar(Offset p) {
    for (var i = 0; i < actual.objetos.length; i++) {
      if ((p - actual.objetos[i].pos).distance < 52) return examinar(i);
    }
  }

  void abrirResolver() {
    if (!puedeResolver) {
      aviso = '🧩 Te faltan evidencias ($clavesHalladas/$clavesTotal). Usa otros instrumentos en cada objeto.';
    } else {
      resolviendo = true;
    }
    notifyListeners();
  }

  void responder(String r) {
    if (!resolviendo || pausa > 0) return;
    if (r == actual.opciones.first) {
      puntos++;
      _resuelto = true;
      resolviendo = false;
      pausa = 2.5;
      aviso = '✅ ¡Caso resuelto! ${actual.explicacion}';
      efecto(const Offset(304, 175), const Color(0xFF66BB6A), '¡Resuelto!');
    } else {
      errores++;
      aviso = '🤔 Esa conclusión no coincide con tus evidencias. Vuelve a leerlas en tu libreta.';
    }
    notifyListeners();
  }

  @override
  int get estrellas => errores == 0 ? 3 : (errores <= 2 ? 2 : 1);

  @override
  String get marcador =>
      '🕵️ Casos resueltos: $puntos/${casosCientificos.length}\n🧩 Evidencias: $clavesHalladas/$clavesTotal\n❌ Conclusiones erróneas: $errores';

  @override
  String get mensaje {
    if (terminado) {
      return '¡Eres detective científico! Reuniste evidencias, comparaste muestras e hiciste experimentos para descubrir por qué se echan a perder los alimentos.';
    }
    if (!jugando) {
      return 'Resuelve casos científicos: elige un instrumento, toca los objetos para reunir evidencias y, cuando las tengas todas, resuelve el caso.';
    }
    if (aviso != null) return aviso!;
    return '${actual.emoji} Caso ${caso + 1}: ${actual.titulo}. ${actual.historia}';
  }
}

List<Component> capasDetective(ModeloDetective m) => [
      CapaJuego((c) {
        final caso = m.actual;
        c.drawRect(const Rect.fromLTWH(0, 0, anchoJuego, altoJuego), _p(const Color(0xFFFFF8E1)));
        c.drawRect(const Rect.fromLTWH(0, 250, 400, 100), _p(const Color(0xFFBCAAA4)));
        c.drawRect(const Rect.fromLTWH(0, 250, 400, 8), _p(const Color(0xFFD7CCC8)));
        textoJuego(c, 'Caso ${m.caso + 1}/${casosCientificos.length}: ${caso.emoji} ${caso.titulo}', const Offset(200, 20),
            tam: 13, fondo: const Color(0xFF5E35B1));
        for (final o in caso.objetos) {
          final completo = o.evidencias.entries.where((e) => e.value.clave).every((e) => m.encontradas.contains('${o.id}:${e.key}'));
          c.drawCircle(o.pos, 50, _p(completo ? const Color(0x5566BB6A) : const Color(0x33FFFFFF)));
          if (o.emoji) {
            dibujarEmoji(c, o.dibujo, o.pos, 52);
          } else {
            alimentoDescompuesto(c, o.dibujo, o.pos.translate(0, o.dibujo == 'leche' || o.dibujo == 'pan' ? -10 : 0), 72, o.deterioro);
            if (o.deterioro > 0.6) malOlor(c, o.pos.translate(0, -48), m.tiempo, o.dibujo == 'manzana_cortada' ? 0 : 0.7);
          }
          textoJuego(c, o.nombre, o.pos.translate(0, 54), tam: 10.5, fondo: const Color(0xCC5D4037));
          // Pequeños íconos de lo que ya revisaste en este objeto
          var k = 0;
          for (final inst in instrumentos) {
            if (m.encontradas.contains('${o.id}:${inst.$1}')) dibujarEmoji(c, inst.$2, o.pos.translate(-30 + 15.0 * k++, -54), 12);
          }
        }
        // Libreta de evidencias
        const libreta = Rect.fromLTWH(408, 36, 192, 306);
        c.drawRRect(RRect.fromRectAndRadius(libreta, const Radius.circular(12)), _p(Colors.white));
        for (var y = libreta.top + 40; y < libreta.bottom; y += 22) {
          c.drawLine(Offset(libreta.left + 8, y), Offset(libreta.right - 8, y), Paint()..color = const Color(0x2290CAF9));
        }
        textoJuego(c, '📓 Libreta (${m.clavesHalladas}/${m.clavesTotal})', Offset(libreta.center.dx, libreta.top + 16),
            tam: 12, color: const Color(0xFF5E35B1));
        var y = libreta.top + 40.0;
        for (final o in caso.objetos) {
          for (final e in o.evidencias.entries) {
            if (!m.encontradas.contains('${o.id}:${e.key}')) continue;
            final inst = instrumentos.firstWhere((x) => x.$1 == e.key);
            final tp = TextPainter(
              text: TextSpan(
                  text: '${inst.$2} ${e.value.texto}',
                  style: TextStyle(
                      fontSize: 9.5, height: 1.15, color: e.value.clave ? const Color(0xFF1B5E20) : const Color(0xFF616161), fontWeight: FontWeight.w700)),
              textDirection: TextDirection.ltr,
              maxLines: 3,
            )..layout(maxWidth: libreta.width - 16);
            if (y + tp.height > libreta.bottom - 4) break;
            tp.paint(c, Offset(libreta.left + 8, y));
            y += tp.height + 6;
          }
        }
        // Instrumento en uso
        final inst = instrumentos.firstWhere((x) => x.$1 == m.herramienta);
        c.drawCircle(const Offset(30, 56), 22, _p(const Color(0xFF5E35B1)));
        dibujarEmoji(c, inst.$2, const Offset(30, 56), 26);
      }),
    ];

Widget juegoDetectives(String actividad, {Color color = const Color(0xFF7CB342)}) => PantallaMiniJuego<ModeloDetective>(
      actividad: actividad,
      titulo: 'Detectives de los alimentos',
      seccion: 'Juego',
      color: color,
      crearModelo: ModeloDetective.new,
      capas: capasDetective,
      aprendizaje: 'Para saber por qué se descompone un alimento, los científicos reúnen evidencias, comparan muestras y hacen experimentos.',
      alTocar: (m, p) => m.tocar(p),
      control: AccionControl.tocar,
      meta: 'los objetos con un instrumento para reunir evidencias.',
      controles: (context, m) {
        if (!m.jugando) return const SizedBox();
        if (m.resolviendo) {
          final opciones = [...m.actual.opciones]..sort();
          return Wrap(spacing: 4, runSpacing: 4, children: [
            for (final o in opciones) ChipEle(texto: o, activo: true, color: const Color(0xFF5E35B1), onTap: () => m.responder(o)),
            ChipEle(texto: '↩️ Volver', activo: false, color: const Color(0xFF8D6E63), onTap: () => m.elegirHerramienta(m.herramienta)),
          ]);
        }
        return Wrap(spacing: 4, runSpacing: 4, children: [
          for (final (id, emoji, nombre) in instrumentos)
            ChipEle(texto: '$emoji $nombre', activo: m.herramienta == id, color: const Color(0xFF00897B), onTap: () => m.elegirHerramienta(id)),
          Parpadeo(
            activo: m.puedeResolver,
            periodo: const Duration(milliseconds: 1200),
            child: ChipEle(texto: '🧩 Resolver el caso', activo: m.puedeResolver, color: const Color(0xFFE65100), onTap: m.abrirResolver),
          ),
        ]);
      },
    );
