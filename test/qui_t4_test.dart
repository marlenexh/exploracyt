import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/temas/motor.dart';
import 'package:explora_ciencia/presentation/quimica/q4_coccion.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema4.dart';

import 'mundo_temas_util.dart';

void correr(dynamic m, double segundos) {
  for (var t = 0.0; t < segundos; t += 0.05) {
    m.avanzar(0.05);
  }
}

void main() {
  setUpAll(fuentes);

  test('Química Tema 4 · Misión 1: estructura', () {
    expect(quiTema4.misiones.map((m) => m.subtitulo), quiTopics[4]!.missions);
    final ids = quiTema4.misiones[0].pasos.map((p) => p.id).toList();
    expect(ids, [
      'q4_m1_exp',
      'q4_m1_metodos',
      'q4_m1_cambios',
      'q4_m1_factores',
      'q4_m1_lab',
      'q4_m1_juego',
      'q4_m1_estaciones',
      'q4_m1_mini',
    ]);
    expect(quiTema4.misiones[0].pasos.last.titulo, 'Pon a prueba lo que aprendiste');
    expect(experimentosCalor.length, 5);
  });

  testWidgets('Contenido: cocción, métodos, cambios y factores', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema4, const ExplicaCoccion(actividad: 'q4_m1_exp'), ProgresoJuego()));
    await cuadros(tester, 3);
    final ex = tester.state<ExplicaCoccionState>(find.byType(ExplicaCoccion).last);
    for (var i = 0; i < 2; i++) {
      ex.ir(i);
      ex.actuar();
      await cuadros(tester, 32);
    }
    ex.ir(2);
    ex.moverFlama(1);
    await cuadros(tester, 2);
    expect(ex.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const MetodosCoccion(actividad: 'q4_m1_metodos'), ProgresoJuego()));
    await cuadros(tester, 3);
    final me = tester.state<MetodosCoccionState>(find.byType(MetodosCoccion).last);
    for (var i = 0; i < metodosCoccion.length; i++) {
      me.elegir(i);
      await cuadros(tester, 2);
    }
    expect(me.todos, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const CambiosCoccion(actividad: 'q4_m1_cambios'), ProgresoJuego()));
    await cuadros(tester, 3);
    final ca = tester.state<CambiosCoccionState>(find.byType(CambiosCoccion).last);
    for (var i = 0; i < cambiosCocina.length; i++) {
      ca.elegir(i);
      ca.calentar();
      await cuadros(tester, 28);
      ca.clasificar(!cambiosCocina[i].quimico);
      expect(ca.pista, isNotNull);
      ca.clasificar(cambiosCocina[i].quimico);
      await cuadros(tester, 14);
    }
    expect(ca.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const FactoresCoccion(actividad: 'q4_m1_factores'), ProgresoJuego()));
    await cuadros(tester, 3);
    final f = tester.state<FactoresCoccionState>(find.byType(FactoresCoccion).last);
    Future<void> cocinar(int fuego, int min, {bool chico = false, bool tapa = false}) async {
      f
        ..fuego = fuego
        ..minutos = min
        ..trozoChico = chico
        ..tapa = tapa;
      f.cocinar();
      await cuadros(tester, 26);
    }

    await cocinar(1, 20);
    expect(f.estado(f.resultado!), 'En su punto');
    await cocinar(2, 40);
    expect(f.estado(f.resultado!), 'Quemada');
    await cocinar(1, 10, chico: true);
    await cocinar(1, 15, tapa: true);
    expect(f.listo, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Laboratorio: cinco experimentos con el calor', (tester) async {
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(lanzar(quiTema4, const LabCalor(actividad: 'q4_m1_lab'), ProgresoJuego()));
    await cuadros(tester, 3);
    final lab = tester.state<LabCalorState>(find.byType(LabCalor).last);
    for (var k = 0; k < experimentosCalor.length; k++) {
      final e = experimentosCalor[k];
      lab.elegir(k);
      await cuadros(tester, 1);
      lab.usarUtensilio(e.utensilio == 'olla' ? 'sarten' : 'olla');
      expect(lab.pista, isNotNull);
      lab.usarUtensilio(e.utensilio);
      expect(lab.fase, 1);
      lab.calentar();
      await cuadros(tester, 36);
      expect(lab.fase, 2);
      lab.verConLupa();
      await cuadros(tester, 2);
      lab.anotar(!e.quimico);
      expect(lab.pista, isNotNull);
      lab.anotar(e.quimico);
      await cuadros(tester, 1);
    }
    expect(lab.listo, isTrue);
    expect(lab.bitacora.values.where((q) => q).length, 3);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Chef a tiempo: servir en su punto y castigar crudo y quemado', () {
    final m = ModeloChefTiempo()..empezar();
    correr(m, 1);
    expect(m.fuegos[0], isNotNull);
    m.servir(0);
    expect(m.errores, 1);
    var guard = 0;
    while (!m.terminado && guard++ < 20000) {
      m.avanzar(0.05);
      for (var k = 0; k < 3; k++) {
        final p = m.fuegos[k];
        if (p != null && p.coccion >= 0.9) m.tocar(ModeloChefTiempo.centro(k));
      }
    }
    expect(m.gano, isTrue);
    expect(m.puntos, ModeloChefTiempo.meta);
  });

  test('Chef a tiempo: un platillo olvidado se quema', () {
    final m = ModeloChefTiempo()..empezar();
    correr(m, 12);
    expect(m.errores, greaterThan(0));
  });

  test('Estaciones de la cocina: cada pedido con su método', () {
    final m = ModeloEstaciones()..empezar();
    m.elegir((m.actual.metodo + 1) % 5);
    expect(m.errores, 1);
    while (!m.terminado) {
      m.tocar(ModeloEstaciones.estacion(m.actual.metodo));
      m.avanzar(0.05);
    }
    expect(m.gano, isTrue);
    correr(ModeloEstaciones()..empezar(), 8);
  });

  testWidgets('Mini misión: ahorcado de la cocina', (tester) async {
    pantalla(tester, const Size(844, 390));
    int? fin;
    await tester.pumpWidget(
        lanzar(quiTema4, Stack(children: [FaseAhorcado(palabras: palabrasCoccion, color: Colors.orange, onCompleto: (e) => fin = e)]), ProgresoJuego()));
    await cuadros(tester, 2);
    final a = tester.state<FaseAhorcadoState>(find.byType(FaseAhorcado).last);
    for (var i = 0; i < palabrasCoccion.length; i++) {
      if (i == 0) {
        for (final l in 'XYZWJK'.split('')) {
          a.letra(l);
        }
        expect(a.perdida, isTrue);
        a.reintentar();
      }
      for (final l in palabrasCoccion[i].palabra.split('').toSet()) {
        a.letra(l);
      }
      await cuadros(tester, 1);
      expect(a.resuelta, isTrue);
      a.siguiente();
      await cuadros(tester, 1);
    }
    expect(fin, 2);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
