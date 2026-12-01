import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../ciencia/control_dispositivo.dart';
import '../../ciencia/visor_3d.dart';
import '../tema1/aventura.dart' show BannerTitulo;
import '../tema1/componentes.dart' show terminarPaso;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';

/// Tema 2 · Misión 2: la célula animal y la vegetal en 3D, una junto a la
/// otra. Primero se exploran sus partes y después se clasifica qué tiene cada
/// una (las diferencias se iluminan en el modelo).

class _Parte3D {
  const _Parte3D(this.nombre, this.info, this.color);
  final String nombre, info;
  final Color color;
}

const _partes = <String, _Parte3D>{
  'a_membrana': _Parte3D('Membrana (animal)', 'Envoltura flexible: por eso la célula animal es redondeada y puede cambiar de forma.', Color(0xFFE0608B)),
  'a_nucleo': _Parte3D('Núcleo (animal)', 'El centro de control de la célula.', Color(0xFF7E57C2)),
  'a_mitocondria': _Parte3D('Mitocondrias', 'Producen la energía de la célula. ¡Las tienen las dos!', Color(0xFFFF7043)),
  'a_vacuola': _Parte3D('Vacuolas pequeñas', 'La célula animal tiene vacuolas chiquitas, o ninguna.', Color(0xFF4FC3F7)),
  'v_pared': _Parte3D('Pared celular', 'Cubierta dura que solo tiene la célula vegetal. Le da forma de caja.', Color(0xFF689F38)),
  'v_membrana': _Parte3D('Membrana (vegetal)', 'Está pegadita a la pared y controla qué entra y qué sale.', Color(0xFFAED581)),
  'v_cloroplasto': _Parte3D('Cloroplastos', 'Fabrican el alimento de la planta con la luz del sol. Solo en la célula vegetal.', Color(0xFF2E7D32)),
  'v_vacuola': _Parte3D('Vacuola grande', 'Una gran bolsa de agua que mantiene firme a la planta.', Color(0xFF29B6F6)),
  'v_nucleo': _Parte3D('Núcleo (vegetal)', 'También controla la célula, como en la animal.', Color(0xFF7E57C2)),
};

/// (característica, grupo correcto 0 animal · 1 las dos · 2 vegetal, partes que se iluminan)
const _caracteristicas = [
  ('Pared celular', 2, {'v_pared'}),
  ('Cloroplastos', 2, {'v_cloroplasto'}),
  ('Vacuola muy grande', 2, {'v_vacuola'}),
  ('Núcleo', 1, {'a_nucleo', 'v_nucleo'}),
  ('Membrana', 1, {'a_membrana', 'v_membrana'}),
  ('Forma redondeada que cambia', 0, {'a_membrana'}),
];

const _grupos = [
  ('Animal', Icons.pets_rounded, Color(0xFFE0608B)),
  ('Las dos', Icons.handshake_rounded, Color(0xFF7E57C2)),
  ('Vegetal', Icons.eco_rounded, Color(0xFF43A047)),
];

Escena3D escenaCelulas() {
  const xa = -1.3, xv = 1.3;
  final rnd = math.Random(5);
  final esfera = Malla.esfera(lat: 10, lon: 16);
  return Escena3D(
    distancia: 7,
    fondo: const [Color(0xFF0E2A3B), Color(0xFF1C4E63)],
    objetos: [
      // ---- Célula animal ----
      Objeto3D(
        id: 'a_membrana',
        malla: Malla.esfera(lat: 14, lon: 22).deformar((p) => p * (1 + 0.07 * math.sin(p.x * 5 + p.y * 3))),
        color: const Color(0xFFF48FB1),
        opacidad: 0.35,
        posicion: const V3(xa, 0, 0),
        escala: const V3(1.0, 0.88, 0.92),
        pulso: (t) => 1 + 0.02 * math.sin(t * 1.5),
      ),
      Objeto3D(id: 'a_nucleo', malla: esfera, color: const Color(0xFF7E57C2), posicion: const V3(xa + 0.1, 0.05, 0), escala: const V3(0.3, 0.3, 0.3)),
      Objeto3D(
        id: 'a_mitocondria',
        malla: Malla.unirTodas([
          for (final p in const [V3(-0.45, -0.35, 0.2), V3(0.45, 0.3, -0.25), V3(-0.3, 0.45, -0.3)])
            esfera.escalar(const V3(0.17, 0.08, 0.08)).rotarZ(p.x * 2).mover(p),
        ]),
        color: const Color(0xFFFF7043),
        posicion: const V3(xa, 0, 0),
      ),
      Objeto3D(
        id: 'a_vacuola',
        malla: Malla.unirTodas([
          for (final p in const [V3(0.45, -0.4, 0.2), V3(-0.55, 0.1, -0.2)]) esfera.escalar(const V3(0.09, 0.09, 0.09)).mover(p),
        ]),
        color: const Color(0xFF4FC3F7),
        posicion: const V3(xa, 0, 0),
      ),
      // ---- Célula vegetal ----
      Objeto3D(
        id: 'v_pared',
        malla: mallaCaja(),
        color: const Color(0xFF689F38),
        opacidad: 0.28,
        posicion: const V3(xv, 0, 0),
        escala: const V3(0.95, 1.1, 0.7),
      ),
      Objeto3D(
        id: 'v_membrana',
        malla: mallaCaja(),
        color: const Color(0xFFC5E1A5),
        opacidad: 0.22,
        posicion: const V3(xv, 0, 0),
        escala: const V3(0.86, 1.01, 0.62),
      ),
      Objeto3D(
          id: 'v_vacuola',
          malla: esfera,
          color: const Color(0xFF29B6F6),
          opacidad: 0.75,
          posicion: const V3(xv - 0.05, -0.05, 0),
          escala: const V3(0.5, 0.62, 0.38)),
      Objeto3D(id: 'v_nucleo', malla: esfera, color: const Color(0xFF7E57C2), posicion: const V3(xv + 0.55, 0.6, 0.1), escala: const V3(0.2, 0.2, 0.2)),
      Objeto3D(
        id: 'v_cloroplasto',
        malla: Malla.unirTodas([
          for (var i = 0; i < 8; i++)
            esfera
                .escalar(const V3(0.11, 0.06, 0.06))
                .rotarZ(rnd.nextDouble() * 3)
                .mover(V3((i.isEven ? -0.7 : 0.7) + rnd.nextDouble() * 0.06, -0.85 + i * 0.24, (rnd.nextDouble() - 0.5) * 0.8)),
        ]),
        color: const Color(0xFF2E7D32),
        posicion: const V3(xv, 0, 0),
      ),
    ],
  );
}

class SimCelulas3D extends StatefulWidget {
  const SimCelulas3D({super.key, required this.actividad, this.color = const Color(0xFF43A047)});
  final String actividad;
  final Color color;
  @override
  State<SimCelulas3D> createState() => _SimCelulas3DState();
}

class _SimCelulas3DState extends State<SimCelulas3D> {
  final _escena = escenaCelulas();
  final _vistas = <String>{};
  String? _sel;
  int _fase = 0; // 0 explora · 1 clasifica
  int _item = 0;
  int? _elegido;
  int _errores = 0;
  Set<String> _luz = const {};

  static const _minimo = 6;

  void _tocar(String? id) {
    if (id == null || !_partes.containsKey(id)) return;
    HapticFeedback.selectionClick();
    setState(() {
      _sel = id;
      _vistas.add(id);
    });
  }

  void _clasificar(int g) {
    final (_, correcto, partes) = _caracteristicas[_item];
    setState(() {
      _elegido = g;
      if (g == correcto) {
        _luz = partes;
        _sel = partes.first;
      } else {
        _errores++;
      }
    });
  }

  void _siguienteItem() => setState(() {
        _item++;
        _elegido = null;
        _luz = const {};
        _sel = null;
      });

  Map<String, double> get _opacidad {
    if (_luz.isEmpty) return const {};
    return {
      for (final id in _partes.keys)
        if (!_luz.contains(id)) id: 0.25
    };
  }

  @override
  Widget build(BuildContext context) {
    final terminado = _fase == 1 && _item >= _caracteristicas.length;
    final textoZati = _fase == 0
        ? 'A la izquierda está una célula animal y a la derecha una vegetal. ¡Gíralas y toca sus partes para compararlas!'
        : terminado
            ? '¡Excelente! Las dos tienen membrana, núcleo y citoplasma. Solo la vegetal tiene pared celular, cloroplastos y una vacuola grande.'
            : '¿Esta característica es de la célula animal, de la vegetal o de las dos? Al acertar, se ilumina en el modelo.';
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
            EtiquetaSeccion(_fase == 0 ? '3. Compara en 3D' : '3. ¿Animal, vegetal o las dos?'),
            const SizedBox(width: 10),
            Flexible(child: FittedBox(fit: BoxFit.scaleDown, child: BannerTitulo('Dos células en 3D', tam: 22, color: oscurecer(widget.color, 0.05)))),
          ]),
        ),
        Positioned(
          left: 0,
          top: 62,
          child: ZatiConGlobo(texto: textoZati, tamZati: 150, anchoGlobo: 228, altoGlobo: 190, tamLetra: 14, globoArriba: true),
        ),
        Positioned(
          left: 240,
          top: 58,
          width: 400,
          height: 410,
          child: Stack(children: [
            Positioned.fill(
              child: Visor3D(
                escena: _escena,
                onTocar: _tocar,
                seleccionado: _sel,
                opacidad: _opacidad,
                autoGiro: true,
                pitch: -0.25,
                yaw: 0.25,
                etiquetas: {for (final id in _vistas) id: _partes[id]!.nombre.split(' (').first},
                ayuda: 'Arrastra para girar · toca una parte',
              ),
            ),
            const Positioned(left: 10, top: 8, child: _Rotulo('Animal', Color(0xFFE0608B))),
            const Positioned(right: 56, top: 8, child: _Rotulo('Vegetal', Color(0xFF43A047))),
          ]),
        ),
        Positioned(left: 648, top: 58, width: 206, height: 360, child: _fase == 0 ? _panelExplora() : _panelClasifica(terminado)),
        if (_fase == 0 && _vistas.length >= _minimo)
          Positioned(left: 660, top: 424, child: BotonSiguiente(texto: '¡A clasificar!', onTap: () => setState(() => _fase = 1))),
        if (terminado)
          Positioned(
            left: 680,
            top: 424,
            child: BotonSiguiente(
              texto: 'Terminar',
              onTap: () => terminarPaso(
                context,
                actividad: widget.actividad,
                estrellas: _errores == 0 ? 3 : (_errores <= 2 ? 2 : 1),
                titulo: '¡Comparaste dos células!',
                mensaje: 'Las dos tienen membrana, citoplasma y núcleo. Solo la vegetal tiene pared celular, cloroplastos y una vacuola grande.',
              ),
            ),
          ),
      ],
    );
  }

  Widget _panelExplora() {
    final p = _sel == null ? null : _partes[_sel];
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (p == null)
          const IndicacionControl(accion: AccionControl.tocar, extra: 'una parte de las células.', tam: 12.5)
        else ...[
          Text(p.nombre, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: oscurecer(p.color, 0.1))),
          const SizedBox(height: 4),
          Text(p.info, style: const TextStyle(fontSize: 13.5, height: 1.25)),
        ],
        const Spacer(),
        Text('Partes descubiertas: ${_vistas.length} de ${_partes.length}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: _vistas.length / _partes.length, minHeight: 9, color: widget.color, backgroundColor: const Color(0xFFE8F5E9)),
        ),
        if (_vistas.length < _minimo)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text('Descubre al menos $_minimo para seguir.', style: const TextStyle(fontSize: 12)),
          ),
      ]),
    );
  }

  Widget _panelClasifica(bool terminado) {
    if (terminado) {
      return Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Icon(Icons.emoji_events_rounded, size: 56, color: Color(0xFFFFC107)),
          Text('¡Clasificaste todo!', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
          SizedBox(height: 6),
          Text('🐶 Animal: forma redondeada.\n🤝 Las dos: membrana, núcleo, citoplasma.\n🌱 Vegetal: pared, cloroplastos, vacuola grande.',
              style: TextStyle(fontSize: 13, height: 1.35)),
        ]),
      );
    }
    final (texto, correcto, _) = _caracteristicas[_item];
    final acerto = _elegido == correcto;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: widget.color, width: 3)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('${_item + 1} de ${_caracteristicas.length}', style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.black54)),
        Text(texto, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        for (var g = 0; g < _grupos.length; g++)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Parpadeo(
              activo: _elegido == null,
              periodo: const Duration(milliseconds: 1400),
              child: Rebote(
                onTap: acerto ? null : () => _clasificar(g),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  decoration: BoxDecoration(
                    color: _elegido == g ? (g == correcto ? ColoresJuego.correcto : ColoresJuego.incorrecto) : aclarar(_grupos[g].$3, 0.85),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _grupos[g].$3, width: 2),
                  ),
                  child: Row(children: [
                    Icon(_grupos[g].$2, color: _elegido == g ? Colors.white : _grupos[g].$3),
                    const SizedBox(width: 6),
                    Text(_grupos[g].$1, style: TextStyle(fontWeight: FontWeight.w800, color: _elegido == g ? Colors.white : ColoresJuego.texto)),
                  ]),
                ),
              ),
            ),
          ),
        if (_elegido != null && !acerto) const Text('🤔 Mira el modelo e inténtalo otra vez.', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
        const Spacer(),
        if (acerto) BotonJuego(texto: 'Siguiente', icono: Icons.arrow_forward_rounded, color: const Color(0xFF2DB84C), onTap: _siguienteItem),
      ]),
    );
  }
}

class _Rotulo extends StatelessWidget {
  const _Rotulo(this.texto, this.color);
  final String texto;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
        child: Text(texto, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
      );
}
