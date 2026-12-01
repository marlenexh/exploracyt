import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/contenido.dart';
import 'package:explora_ciencia/presentation/biology/tema1/escenario.dart' show partesDeTexto;
import 'package:explora_ciencia/presentation/biology/tema1/misiones.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/tema1/retos.dart' show animacionDePregunta;
import 'package:explora_ciencia/presentation/biology/tema_bio_screen.dart' show temasBio;
import 'package:explora_ciencia/presentation/biology/temas/juegos_celulas.dart';
import 'package:explora_ciencia/presentation/ciencia/control_dispositivo.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_globulo.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);
  tearDown(() => forzarTactil = null);

  test('Las indicaciones cambian según el aparato (dedo o teclado y mouse)', () {
    forzarTactil = true;
    expect(textoControl(AccionControl.mover), contains('dedo'));
    expect(textoControl(AccionControl.tocar), contains('Toca'));
    forzarTactil = false;
    expect(textoControl(AccionControl.mover), contains('flechas'));
    expect(textoControl(AccionControl.mover, flechas: false), isNot(contains('flechas')));
    expect(textoControl(AccionControl.tocar), contains('clic'));
  });

  test('Un texto corto de Zati se muestra completo; uno largo, por partes', () {
    expect(partesDeTexto('Tu cuerpo es un gran equipo. ¡Vamos a conocerlo!'), hasLength(1));
    final largo = List.filled(6, 'Esta es una oración bastante larga para que el texto se divida en partes.').join(' ');
    expect(partesDeTexto(largo).length, greaterThan(1));
  });

  test('Tema 1: la integradora empieza con el equipo de órganos y sistemas', () {
    final m1 = misionesTema1.first.pasos.map((p) => p.actividad);
    expect(m1, isNot(contains(Actividades.tourIntro)));
    expect(misionesTema1.last.pasos.first.actividad, Actividades.tourIntro);
    final cap = capitulosTour.firstWhere((c) => c.id == Actividades.tourIntro);
    final titulos = cap.escenas.map((e) => e.titulo).toList();
    expect(titulos, containsAll(['Los órganos principales', 'Sistemas que trabajan en equipo', '¿Cómo se complementan?']));
    expect(titulos, isNot(contains('¡A restaurar la Estación!')));
    expect(titulos, isNot(contains('De la célula al organismo')));
    // El paso 4 de la Misión 2 ahora vive dentro del laboratorio de respiración.
    expect(misionesTema1[1].pasos.map((p) => p.actividad), isNot(contains(Actividades.m2Respiracion)));
  });

  test('Cada pregunta del Supercerebro tiene su animación', () {
    for (final q in bancoPreguntas) {
      expect(AnimTour.values, contains(animacionDePregunta(q)));
    }
    expect(animacionDePregunta(bancoPreguntas.firstWhere((q) => q.pregunta.contains('vacuna'))), AnimTour.vacuna);
  });

  test('El glóbulo blanco empieza lento y acelera poco a poco', () {
    final m = ModeloGlobulo()..empezar();
    m.paso(0.6);
    final primero = m.bichos.first.vel;
    expect(primero, lessThan(50));
    for (var i = 0; i < 400; i++) {
      m.paso(0.1);
      if (m.terminado) break;
    }
    expect(m.bichos.isEmpty || m.bichos.last.vel > primero, isTrue);
  });

  test('Tema 2 · Misión 2: célula animal, 3D, microscopio, ejemplos y rompecabezas', () {
    final t2 = temasBio[2]!;
    expect(t2.misiones.first.pasos.map((p) => p.id), isNot(contains('t2_m1_micro')));
    final ids = t2.misiones[1].pasos.map((p) => p.id).toList();
    expect(ids.take(3), ['t2_m2_exp', 't2_m2_animal', 't2_m2_clas']);
    expect(ids, containsAll(['t2_m2_micro', 't2_m2_mem', 't2_m2_mini']));
  });

  testWidgets('Ejemplos de células: se ven todos y se juega “¿Animal o vegetal?”', (tester) async {
    pantalla(tester, const Size(844, 390));
    final p = ProgresoJuego();
    await tester.pumpWidget(lanzar(temasBio[2]!, const EjemplosCelulasJuego(actividad: 't2_m2_mem'), p));
    await cuadros(tester, 8);
    for (final n in ['Mejilla', 'Sangre', 'Músculo', 'Piel de cebolla', 'Hoja de elodea', 'Tomate']) {
      await tester.tap(find.text(n).first);
      await cuadros(tester, 3);
    }
    await tester.tap(find.byTooltip('¡A jugar!'));
    await cuadros(tester, 4);
    for (var i = 0; i < 6; i++) {
      await tester.tap(find.text('Vegetal'));
      await cuadros(tester, 3);
      await tester.tap(find.text('Siguiente'));
      await cuadros(tester, 3);
    }
    expect(find.byTooltip('Terminar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Rompecabezas: las piezas tienen su nombre como pista', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[2]!, const RompecabezasCelulas(actividad: 't2_m2_mini'), ProgresoJuego()));
    await cuadros(tester, 8);
    for (final n in ['Membrana', 'Citoplasma', 'Núcleo', 'Mitocondria', 'Vacuola']) {
      expect(find.text(n), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
