import 'package:flutter/material.dart';

import '../../ciencia/control_dispositivo.dart';
import '../tema1/animaciones_tour.dart' show AnimacionCelulaTejido;
import '../tema1/comunes.dart';
import '../tema1/escenario.dart';

/// Antes de conocer las partes de la célula: de la célula al tejido.
/// Se toca “Célula” y luego “Tejido” para ver cómo muchas células iguales
/// forman un tejido.
class IntroCelulaTejido extends StatefulWidget {
  const IntroCelulaTejido({super.key, required this.seguir, this.color = const Color(0xFFE0608B)});
  final VoidCallback seguir;
  final Color color;

  @override
  State<IntroCelulaTejido> createState() => _IntroCelulaTejidoState();
}

class _IntroCelulaTejidoState extends State<IntroCelulaTejido> {
  int _nivel = 0;
  final _vistos = <int>{0};

  static const _textos = [
    'Tu cuerpo está hecho de billones de células. Una célula es como un ladrillito vivo.',
    'Muchas células iguales juntas forman un tejido, como el tejido del músculo o de la piel.',
  ];

  void _ver(int n) => setState(() {
        _nivel = n;
        _vistos.add(n);
      });

  Widget _boton(int n, String texto, IconData icono) {
    final activo = _nivel == n;
    final invitar = !_vistos.contains(n);
    return Parpadeo(
      activo: invitar,
      child: Semantics(
        button: true,
        label: texto,
        child: Rebote(
          onTap: () => _ver(n),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 150,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: activo ? widget.color : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: widget.color, width: 3),
              boxShadow: [BoxShadow(color: oscurecer(widget.color, 0.3), offset: const Offset(0, 3))],
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icono, color: activo ? Colors.white : widget.color),
              const SizedBox(width: 6),
              Text('${n + 1}. $texto', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: activo ? Colors.white : widget.color)),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: const Color(0xF2FFF3F7),
        child: Stack(children: [
          const BotonVolverEscena(),
          const Positioned(left: 64, top: 12, child: EtiquetaSeccion('Antes de empezar: de la célula al tejido')),
          Positioned(
            left: 0,
            top: 70,
            child: ZatiConGlobo(texto: _textos[_nivel], tamZati: 170, anchoGlobo: 250, altoGlobo: 150, tamLetra: 15, globoArriba: true),
          ),
          Positioned(
            left: 300,
            top: 60,
            width: 520,
            height: 330,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1F2B48),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: widget.color, width: 4),
              ),
              clipBehavior: Clip.antiAlias,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 450),
                transitionBuilder: (c, a) => ScaleTransition(scale: Tween(begin: 0.8, end: 1.0).animate(a), child: FadeTransition(opacity: a, child: c)),
                child: AnimacionCelulaTejido(key: ValueKey(_nivel), nivel: _nivel),
              ),
            ),
          ),
          Positioned(
            left: 300,
            top: 400,
            width: 520,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _boton(0, 'Célula', Icons.circle_outlined),
              const Icon(Icons.arrow_forward_rounded, size: 34, color: Color(0xFF5B2EBF)),
              _boton(1, 'Tejido', Icons.grid_view_rounded),
            ]),
          ),
          if (!_vistos.contains(1))
            Positioned(
              left: 20,
              top: 412,
              width: 260,
              child: IndicacionControl(accion: AccionControl.tocar, extra: '“2. Tejido” para ver qué forman las células.', color: widget.color, tam: 12.5),
            ),
          if (_vistos.contains(1))
            Positioned(
              left: 40,
              top: 418,
              child: BotonSiguiente(texto: 'Ahora, las partes de la célula', onTap: widget.seguir),
            ),
        ]),
      );
}
