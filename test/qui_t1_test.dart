import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/quimica/q1_materiales.dart';
import 'package:explora_ciencia/presentation/quimica/q1_relevancia.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema1.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Química Tema 1: dureza, flexibilidad, permeabilidad y relevancia, con la casa 3D al final', () {
    expect(quiTema1.misiones.map((m) => m.subtitulo), quiTopics[1]!.missions);
    expect(quiTema1.misiones.last.pasos.last.id, 'q1_m4_reto');
    for (final m in quiTema1.misiones) {
      final tipos = m.pasos.map((p) => p.tipo.name).toSet();
      expect(tipos, containsAll(['laboratorio', 'juego', 'simulacion']), reason: m.subtitulo);
    }
    // La Misión 1 empieza con los naturales, luego los artificiales y después la dureza.
    expect(quiTema1.misiones.first.pasos.take(4).map((p) => p.id), ['q1_m1_nat', 'q1_m1_art', 'q1_m1_clas', 'q1_m1_dur']);
  });

  testWidgets('Origen de materiales, dureza, flexibilidad y permeabilidad', (tester) async {
    pantalla(tester, const Size(844, 390));
    for (final naturales in [true, false]) {
      await tester.pumpWidget(lanzar(quiTema1, OrigenMateriales(actividad: 'q1_m1_nat', naturales: naturales), ProgresoJuego()));
      await cuadros(tester, 6);
      final o = tester.state<OrigenMaterialesState>(find.byType(OrigenMateriales).last);
      for (var i = 0; i < o.lista.length; i++) {
        o.ver(i);
      }
      await cuadros(tester, 6);
      expect(o.listo, isTrue);
      expect(find.byTooltip('Terminar'), findsWidgets);
    }

    await tester.pumpWidget(lanzar(quiTema1, const SimDureza(actividad: 'q1_m1_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final d = tester.state<SimDurezaState>(find.byType(SimDureza));
    for (var i = 0; i < 6; i++) {
      // ignore: invalid_use_of_protected_member
      d.setState(() {
        d.rayador = 5;
        d.muestra = i == 5 ? 0 : i;
      });
      d.probar();
      // ignore: invalid_use_of_protected_member
      d.setState(() => d.rayador = 0);
      d.probar();
    }
    await cuadros(tester, 6);
    expect(d.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema1, const SimFlexibilidad(actividad: 'q1_m2_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final f = tester.state<SimFlexibilidadState>(find.byType(SimFlexibilidad));
    for (var i = 0; i < materialesDoblar.length; i++) {
      // ignore: invalid_use_of_protected_member
      f.setState(() => f.sel = i);
      f.empujar(1);
      if (materialesDoblar[i].$3 == 0) expect(f.roto, isTrue);
      await cuadros(tester, 2);
    }
    expect(f.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema1, const SimPermeabilidad(actividad: 'q1_m3_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final p = tester.state<SimPermeabilidadState>(find.byType(SimPermeabilidad));
    for (var i = 0; i < materialesAgua.length; i++) {
      // ignore: invalid_use_of_protected_member
      p.setState(() => p.sel = i);
      p.echarAgua();
      await cuadros(tester, 3);
    }
    expect(p.listo, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Necesidades, degradación y casa 3D con análisis ambiental', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema1, const SimNecesidades(actividad: 'q1_m4_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final n = tester.state<SimNecesidadesState>(find.byType(SimNecesidades));
    for (var i = 0; i < necesidadesMateriales.length; i++) {
      n.ver(i);
      n.cambiarUso(true);
    }
    await cuadros(tester, 6);
    expect(n.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema1, const LabDegradacion(actividad: 'q1_m4_lab'), ProgresoJuego()));
    await cuadros(tester, 4);
    await tester.tap(find.text('La botella de vidrio'));
    await cuadros(tester, 3);
    final l = tester.state<LabDegradacionState>(find.byType(LabDegradacion));
    // ignore: invalid_use_of_protected_member
    l.setState(() => l.t = 1);
    await cuadros(tester, 3);
    expect(l.anios, greaterThan(4000));
    expect(find.byTooltip('Terminar'), findsOneWidget);

    await tester.pumpWidget(lanzar(quiTema1, const CasaMateriales3D(actividad: 'q1_m4_reto'), ProgresoJuego()));
    await cuadros(tester, 6);
    final c = tester.state<CasaMateriales3DState>(find.byType(CasaMateriales3D));
    for (final parte in partesCasa) {
      c.elegir(0);
      expect(c.pendiente, isNotNull);
      c.responder(parte.opciones[0].propiedad);
      await cuadros(tester, 2);
    }
    expect(c.terminado, isTrue);
    expect(c.aciertos, partesCasa.length);
    expect(c.contamina, 0);
    await tester.tap(find.text('Análisis ambiental'));
    await cuadros(tester, 4);
    expect(find.textContaining('Análisis ambiental'), findsOneWidget);
    expect(find.byTooltip('Terminar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
