import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/comunes.dart';
import 'package:explora_ciencia/presentation/biology/tema1/misiones.dart' show ConfiguracionJuego;
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/temas/motor.dart';
import 'package:explora_ciencia/presentation/programacion/animacion.dart';
import 'package:explora_ciencia/presentation/programacion/heroe.dart';
import 'package:explora_ciencia/presentation/programacion/pro_tema2.dart';
import 'package:explora_ciencia/presentation/programacion/pro_tema3.dart';
import 'package:explora_ciencia/presentation/programacion/programacion_screen.dart';
import 'package:explora_ciencia/presentation/programacion/tienda.dart';
import 'package:explora_ciencia/presentation/programacion/variables.dart';

Future<void> _fuentes() async {
  final f = FontLoader('Fredoka')..addFont(Future.value(ByteData.sublistView(File('assets/fonts/Fredoka.ttf').readAsBytesSync())));
  await f.load();
}

Future<void> _cuadros(WidgetTester t, int n, [int ms = 80]) async {
  for (var i = 0; i < n; i++) {
    await t.pump(Duration(milliseconds: ms));
  }
}

Widget _lanzar(TemaBio tema, Widget pantalla, ProgresoJuego p) => MaterialApp(
      builder: (_, child) => ConfiguracionJuego(
        desbloquearTodo: true,
        videos: tema.videos,
        child: ProgresoScope(progreso: p, child: TemaScope(tema: tema, child: Theme(data: temaJuego(), child: child!))),
      ),
      home: Builder(builder: (context) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) Navigator.of(context).push(MaterialPageRoute(builder: (_) => pantalla));
        });
        return const SizedBox.expand();
      }),
    );

void _pantalla(WidgetTester t) {
  t.view.physicalSize = const Size(844, 390) * 2;
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
}

/// Respuesta que da el niño en los programas que piden un dato.
const _respuestas = {'Tu edad': 9, 'La puerta secreta': 'luna', 'El río': 'bosque'};

void main() {
  setUpAll(_fuentes);

  test('La respuesta correcta de cada programa con variables coincide con lo que hace', () {
    for (final p in [...programasVariables, ...programasCambios, ...programasDecisiones, ...programasCamino]) {
      final m = MaquinaVar.correr(p.instrucciones, respuesta: _respuestas[p.titulo]);
      expect(m.terminado, isTrue, reason: p.titulo);
      expect(p.opciones.length, 3, reason: p.titulo);
      if (p.titulo == 'El saludo') {
        expect(m.pantalla.single, '¡Hola, ${heroeActual.nombre}!');
        continue;
      }
      final correcta = p.opciones[p.correcta];
      final valores = [...m.pantalla, for (final v in m.memoria.values) '$v'];
      expect(valores.any((v) => v == correcta || v.contains(correcta)), isTrue, reason: '${p.titulo}: $correcta no está en $valores');
    }
  });

  test('El héroe se guarda como texto y se recupera', () {
    const h = Heroe('🐱', 3, 'Luna');
    final r = Heroe.desde(h.texto);
    expect((r.emoji, r.color, r.nombre), ('🐱', 3, 'Luna'));
    expect(Heroe.desde('').nombre, isNotEmpty);
  });

  testWidgets('Crear el héroe termina la actividad', (tester) async {
    _pantalla(tester);
    final tema = temasPro[1]!;
    final paso = tema.misiones.last.pasos.firstWhere((p) => p.id == 'p1_int_heroe');
    final p = ProgresoJuego();
    await tester.pumpWidget(_lanzar(tema, paso.pantalla(paso.id), p));
    await _cuadros(tester, 6);
    await tester.tap(find.byTooltip('Personaje 3'));
    await tester.pump();
    await tester.tap(find.byTooltip('¡Este es mi héroe!'));
    await _cuadros(tester, 10);
    expect(p.estrellasDe(paso.id), 3);
  });

  testWidgets('La tienda del héroe: comprar la lista y luego gastar todo', (tester) async {
    _pantalla(tester);
    final tema = temasPro[2]!;
    final paso = tema.misiones.last.pasos.firstWhere((p) => p.id == 'p2_int_tienda');
    final p = ProgresoJuego();
    await tester.pumpWidget(_lanzar(tema, paso.pantalla(paso.id), p));
    await _cuadros(tester, 6);
    final st = tester.state<TiendaHeroeState>(find.byType(TiendaHeroe));
    Articulo art(String n) => articulosTienda.firstWhere((a) => a.nombre == n);
    st.comprar(art('Espada'));
    await tester.pump();
    expect(st.errores, 1);
    st.devolver(0);
    for (final n in ['Escudo', 'Poción', 'Mapa']) {
      st.comprar(art(n));
    }
    await tester.pump();
    expect(st.monedas, 5);
    expect(st.listo, isTrue);
    expect(st.codigo.last, contains('monedas = monedas − 5'));
    st.siguiente();
    await _cuadros(tester, 4);
    for (final n in ['Espada', 'Botas', 'Escudo', 'Poción']) {
      st.comprar(art(n));
    }
    await tester.pump();
    expect(st.monedas, 0);
    expect(st.listo, isTrue);
    st.siguiente();
    await _cuadros(tester, 10);
    expect(p.estrellasDe(paso.id), greaterThan(0));
  });

  testWidgets('Estudio de animación: se crea, se reproduce y se termina', (tester) async {
    _pantalla(tester);
    final tema = temasPro[5]!;
    final paso = tema.misiones[1].pasos.firstWhere((p) => p.id == 'p5_m2_anim');
    final p = ProgresoJuego();
    await tester.pumpWidget(_lanzar(tema, paso.pantalla(paso.id), p));
    await _cuadros(tester, 6);
    final st = tester.state<EstudioAnimacionState>(find.byType(EstudioAnimacion));
    for (final a in [AccionAnim.caminar, AccionAnim.saltar, AccionAnim.hola, AccionAnim.girar]) {
      st.agregar(a);
    }
    await tester.pump();
    st.reproducir();
    await _cuadros(tester, 12, 400);
    expect(st.listo, isTrue);
    expect(tester.takeException(), isNull);
  });
}
