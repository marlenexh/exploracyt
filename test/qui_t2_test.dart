import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/quimica/q2_aire.dart';
import 'package:explora_ciencia/presentation/quimica/q2_masa_calor.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema2.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Química Tema 2: dos misiones y la integradora', () {
    expect(quiTema2.misiones.map((m) => m.subtitulo), quiTopics[2]!.missions);
    expect(quiTema2.misiones[0].pasos.map((p) => p.id), ['q2_m1_exp', 'q2_m1_sim', 'q2_m2_3d', 'q2_m1_mini']);
    expect(quiTema2.misiones[1].pasos.map((p) => p.id), ['q2_m3_sim', 'q2_m4_exp', 'q2_m4_sim', 'q2_m3_mini']);
    expect(quiTema2.misiones[2].pasos.map((p) => p.id), ['q2_m1_video', 'q2_m4_reto']);
  });

  testWidgets('El aire es un gas y los tres estados', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema2, const CaracteristicasAire(actividad: 'q2_m1_exp'), ProgresoJuego()));
    await cuadros(tester, 6);
    final a = tester.state<CaracteristicasAireState>(find.byType(CaracteristicasAire).last);
    for (var i = 0; i < caracteristicasAire.length; i++) {
      a.ver(i);
      await cuadros(tester, 2);
    }
    expect(a.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema2, const SimVasoAgua(actividad: 'q2_m1_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final v = tester.state<SimVasoAguaState>(find.byType(SimVasoAgua).last);
    v.inclinar();
    expect(v.papelMojado, isFalse, reason: 'Fuera del agua no se moja');
    v.inclinar();
    v.mover(1);
    expect(v.hundidoSeco, isTrue);
    v.inclinar();
    await cuadros(tester, 4);
    expect(v.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema2, const SimTresEstados(actividad: 'q2_m2_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final e = tester.state<SimTresEstadosState>(find.byType(SimTresEstados).last);
    e.empujar(1);
    e.cambiarRecipiente();
    await cuadros(tester, 4);
    expect(e.listo, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Masa del aire y expansión con el calor', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema2, const SimBalanza(actividad: 'q2_m3_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final b = tester.state<SimBalanzaState>(find.byType(SimBalanza).last);
    for (var i = 0; i < paresBalanza.length; i++) {
      b.pesar(i);
      await cuadros(tester, 3);
      expect(paresBalanza[i].$5, greaterThan(paresBalanza[i].$3));
    }
    expect(b.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema2, const LabBalon(actividad: 'q2_m3_lab'), ProgresoJuego()));
    await cuadros(tester, 4);
    await tester.tap(find.text('Aumentará su masa'));
    await cuadros(tester, 2);
    final l = tester.state<LabBalonState>(find.byType(LabBalon).last);
    for (var i = 0; i < 4; i++) {
      l.bombear();
    }
    await cuadros(tester, 2);
    expect(l.medido, isTrue);
    await tester.tap(find.text('Porque el aire que entró tiene masa'));
    await cuadros(tester, 3);
    expect(find.byTooltip('Terminar'), findsOneWidget);

    await tester.pumpWidget(lanzar(quiTema2, const SimExpansion(actividad: 'q2_m4_sim'), ProgresoJuego()));
    await cuadros(tester, 4);
    final s = tester.state<SimExpansionState>(find.byType(SimExpansion).last);
    s.cambiar(1);
    s.cambiar(0);
    await cuadros(tester, 3);
    expect(s.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema2, const LabExpansion(actividad: 'q2_m4_lab'), ProgresoJuego()));
    await cuadros(tester, 4);
    await tester.tap(find.text('El aire se expande con el calor'));
    await cuadros(tester, 2);
    final x = tester.state<LabExpansionState>(find.byType(LabExpansion).last);
    for (var i = 0; i < baniosExpansion.length; i++) {
      x.medir(i);
    }
    await cuadros(tester, 3);
    await tester.tap(find.text('No: es la misma cantidad, solo se expandió'));
    await cuadros(tester, 3);
    expect(x.listo, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Reto del globo de la feria: calentar para subir y responder en cada bandera', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema2, const RetoGloboFeria(actividad: 'q2_m4_reto'), ProgresoJuego()));
    await cuadros(tester, 4);
    final r = tester.state<RetoGloboFeriaState>(find.byType(RetoGloboFeria).last);
    // ignore: invalid_use_of_protected_member
    r.setState(() => r.empezado = true);
    // Calentar hace subir el globo.
    r.calentando = true;
    final antes = r.altura;
    for (var i = 0; i < 40; i++) {
      r.paso(0.05);
    }
    expect(r.altura, greaterThan(antes));
    // Volar hasta cada bandera y responder.
    var guard = 0;
    while (!r.terminado && guard++ < 5000) {
      r.paso(0.05);
      if (r.pregunta != null) r.responder(r.pregunta!.correcta);
    }
    await cuadros(tester, 3);
    expect(r.terminado, isTrue);
    expect(r.aciertos, preguntasGlobo.length);
    expect(find.byTooltip('Terminar'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
