import 'package:flutter/material.dart';

import '../electronica/comun.dart' show ChipEle;
import 'base.dart';
import 'juego_abeja.dart';
import 'juego_aventura_final.dart';
import 'juego_electron.dart';
import 'juego_escaner_nutricional.dart';
import 'juego_etiquetas.dart';
import 'juego_globulo.dart';
import 'juego_guardianes.dart';
import 'juego_lanzamiento.dart';
import '../ciencia/control_dispositivo.dart';
import 'juego_moleculas.dart';
import 'juego_plataforma_celulas.dart';
import 'juego_plataformas.dart';

/// Los mini-juegos de acción (hechos con Flame), uno por mundo, y la aventura
/// final de la Brújula de la Ciencia.

Widget juegoLanzamiento(String actividad, {Color color = const Color(0xFF6A1B9A)}) => PantallaMiniJuego<ModeloLanzamiento>(
      actividad: actividad,
      titulo: 'Lanza con gravedad',
      color: color,
      crearModelo: ModeloLanzamiento.new,
      capas: capasLanzamiento,
      aprendizaje: 'La gravedad jala todo hacia abajo. Donde hay menos gravedad (la Luna), lo que lanzas llega mucho más lejos.',
      alArrastrar: (m, p) => m.apuntar(p),
      alSoltar: (m) => m.soltar(),
      control: AccionControl.arrastrar,
      meta: 'hacia atrás para apuntar y suelta para lanzar.',
    );

Widget juegoGlobulo(String actividad, {Color color = const Color(0xFFC62828)}) => PantallaMiniJuego<ModeloGlobulo>(
      actividad: actividad,
      titulo: 'Glóbulo blanco al ataque',
      color: color,
      crearModelo: ModeloGlobulo.new,
      capas: capasGlobulo,
      aprendizaje: 'Los glóbulos blancos son los defensores del cuerpo: atrapan a los microbios. Los anticuerpos les ayudan.',
      alTocar: (m, p) => m.moverA(p),
      alArrastrar: (m, p) => m.moverA(p),
      control: AccionControl.mover,
      flechas: true,
      meta: 'Atrapa los virus.',
    );

Widget juegoMoleculas(String actividad, {Color color = const Color(0xFF7B1FA2)}) => PantallaMiniJuego<ModeloMoleculas>(
      actividad: actividad,
      titulo: 'Arma moléculas',
      color: color,
      crearModelo: ModeloMoleculas.new,
      capas: capasMoleculas,
      aprendizaje: 'Los átomos se unen para formar moléculas: H₂O (agua) tiene 2 hidrógenos y 1 oxígeno.',
      alTocar: (m, p) => m.moverA(p),
      alArrastrar: (m, p) => m.moverA(p),
      control: AccionControl.mover,
      flechas: true,
      meta: 'Atrapa solo los átomos que pide la molécula.',
    );

Widget juegoElectron(String actividad, {Color color = const Color(0xFFD81B60)}) => PantallaMiniJuego<ModeloElectron>(
      actividad: actividad,
      titulo: 'El viaje del electrón',
      color: color,
      crearModelo: ModeloElectron.new,
      capas: capasElectron,
      aprendizaje: 'La corriente solo circula si el camino está cerrado. Un cortocircuito es peligroso: la corriente no pasa por el foco.',
      alTocar: (m, p) => m.tocar(p),
      meta: 'los interruptores y los cables para cerrar el camino del foco.',
    );

Widget juegoEtiquetas(String actividad, {Color color = const Color(0xFF6A1B9A)}) => PantallaMiniJuego<ModeloEtiquetas>(
      actividad: actividad,
      titulo: 'Etiqueta para entrenar',
      color: color,
      crearModelo: ModeloEtiquetas.new,
      capas: capasEtiquetas,
      aprendizaje: 'Una IA aprende de los datos que le damos. Si los datos están mal etiquetados, la IA aprende mal.',
      meta: 'los botones de abajo para etiquetar cada objeto.',
      controles: (context, m) => Row(children: [
        Tooltip(message: 'Es fruta', child: ChipEle(texto: '🍎 Fruta', activo: false, color: const Color(0xFF2E7D32), onTap: () => m.etiquetar(true))),
        const SizedBox(width: 10),
        Tooltip(message: 'No es fruta', child: ChipEle(texto: '❌ No es fruta', activo: false, color: const Color(0xFFC62828), onTap: () => m.etiquetar(false))),
      ]),
    );

Widget juegoPlataformas(String actividad, {Color color = const Color(0xFF1E88E5)}) => PantallaMiniJuego<ModeloPlataformas>(
      actividad: actividad,
      titulo: 'Plataformas con bloques',
      color: color,
      crearModelo: ModeloPlataformas.new,
      capas: capasPlataformas,
      aprendizaje: 'Un programa es una secuencia de instrucciones. Un ciclo (🔁 repite) ahorra bloques cuando algo se repite.',
      meta: 'los bloques de abajo para armar el programa.',
      controles: (context, m) => Wrap(spacing: 6, runSpacing: 4, children: [
        for (final b in Bloque.values)
          Tooltip(message: b.nombre, child: ChipEle(texto: '${b.emoji} ${b.nombre}', activo: false, color: color, onTap: () => m.agregar(b))),
        Tooltip(message: 'Borrar bloque', child: ChipEle(texto: '⌫', activo: false, color: const Color(0xFF78909C), onTap: m.borrar)),
        Tooltip(message: 'Ejecutar', child: ChipEle(texto: '▶ Ejecutar', activo: true, color: const Color(0xFF2DB84C), onTap: m.ejecutar)),
      ]),
    );

Widget juegoPlataformaCelulas(String actividad, {Color color = const Color(0xFF7E57C2)}) => PantallaMiniJuego<ModeloPlataformaCelulas>(
      actividad: actividad,
      titulo: 'Zati en el mundo de las células',
      color: color,
      crearModelo: ModeloPlataformaCelulas.new,
      capas: capasPlataformaCelulas,
      aprendizaje: 'Los seres unicelulares tienen una sola célula (bacteria, ameba); los pluricelulares tienen muchísimas (perro, árbol).',
      control: AccionControl.correr,
      meta: 'Junta los seres correctos y llega a la meta.',
      alTeclas: (m, d) => m.flechas(d),
      indicacionArriba: true,
      controles: (context, m) => Row(children: [
        _BotonSostener(icono: Icons.arrow_back_rounded, texto: 'Izquierda', alCambiar: (v) => m.izq = v),
        const SizedBox(width: 8),
        _BotonSostener(icono: Icons.arrow_forward_rounded, texto: 'Derecha', alCambiar: (v) => m.der = v),
        const Spacer(),
        _BotonSostener(
            icono: Icons.arrow_upward_rounded,
            texto: 'Saltar',
            alCambiar: (v) {
              if (v) m.saltar();
            },
            color: const Color(0xFFFF7043)),
      ]),
    );

/// Botón que funciona mientras se mantiene presionado (correr, saltar).
class _BotonSostener extends StatefulWidget {
  const _BotonSostener({required this.icono, required this.texto, required this.alCambiar, this.color = const Color(0xFF7E57C2)});
  final IconData icono;
  final String texto;
  final ValueChanged<bool> alCambiar;
  final Color color;
  @override
  State<_BotonSostener> createState() => _BotonSostenerState();
}

class _BotonSostenerState extends State<_BotonSostener> {
  bool _abajo = false;
  void _poner(bool v) {
    if (v == _abajo) return;
    setState(() => _abajo = v);
    widget.alCambiar(v);
  }

  @override
  Widget build(BuildContext context) => Tooltip(
        message: widget.texto,
        child: Listener(
          onPointerDown: (_) => _poner(true),
          onPointerUp: (_) => _poner(false),
          onPointerCancel: (_) => _poner(false),
          child: Container(
            width: 70,
            height: 52,
            decoration: BoxDecoration(
              color: _abajo ? Colors.white : widget.color,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 6, offset: Offset(0, 3))],
            ),
            child: Icon(widget.icono, size: 32, color: _abajo ? widget.color : Colors.white),
          ),
        ),
      );
}

Widget juegoEscanerNutricional(String actividad, {Color color = const Color(0xFFFF8A00)}) => PantallaMiniJuego<ModeloEscaner>(
      actividad: actividad,
      titulo: 'El escáner nutricional',
      seccion: 'Laboratorio',
      color: color,
      crearModelo: ModeloEscaner.new,
      capas: capasEscaner,
      aprendizaje: 'Cada alimento tiene varios nutrientes y cada nutriente tiene una función: por eso hay que comer variado.',
      control: AccionControl.arrastrar,
      meta: 'los alimentos al escáner (o tócalos). Descubre los 7 nutrientes con al menos 8 alimentos.',
      alTocar: (m, p) => m.tocarAlimento(p),
      alArrastrar: (m, p) => m.tomar(p),
      alSoltar: (m) => m.soltar(),
      indicacionArriba: true,
    );

Widget juegoAbeja(String actividad, {Color color = const Color(0xFF43A047)}) => PantallaMiniJuego<ModeloAbeja>(
      actividad: actividad,
      titulo: 'La abeja polinizadora',
      color: color,
      crearModelo: ModeloAbeja.new,
      capas: capasAbeja,
      aprendizaje: 'Las abejas llevan el polen de una flor a otra de la misma especie: así se forman frutos y semillas.',
      alTocar: (m, p) => m.moverA(p),
      alArrastrar: (m, p) => m.moverA(p),
      control: AccionControl.mover,
      flechas: true,
      meta: 'Lleva el polen a flores del mismo color.',
    );

Widget juegoGuardianes(String actividad, {Color color = const Color(0xFF6D4C41)}) => PantallaMiniJuego<ModeloGuardianes>(
      actividad: actividad,
      titulo: 'Guardianes del ajolote',
      color: color,
      crearModelo: ModeloGuardianes.new,
      capas: capasGuardianes,
      aprendizaje: 'Cuidar el hogar de los seres vivos (agua limpia, sin basura ni especies invasoras) previene su extinción.',
      alTocar: (m, p) => m.tocar(p),
      meta: 'las amenazas antes de que lleguen a los ajolotes.',
    );

/// La aventura final (desde la pantalla de la Brújula).
Widget juegoAventuraFinal({required void Function(ModeloAventura m) onTerminar}) => PantallaMiniJuego<ModeloAventura>(
      actividad: 'aventura_final',
      seccion: 'Aventura final',
      titulo: 'Zati recupera la Brújula',
      color: const Color(0xFFF57C00),
      crearModelo: ModeloAventura.new,
      capas: capasAventura,
      aprendizaje: 'Cada mundo te dio una pieza: la ciencia funciona mejor cuando juntamos todo lo que sabemos.',
      alTocar: (m, p) => m.volar(),
      meta: 'la pantalla para que Zati vuele.',
      onTerminar: onTerminar,
    );
