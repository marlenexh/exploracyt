import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/bio_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/tema_bio_screen.dart' show temasBio;
import 'package:explora_ciencia/presentation/biology/temas/enciclopedia.dart';
import 'package:explora_ciencia/presentation/biology/temas/t4_animales.dart';
import 'package:explora_ciencia/presentation/biology/temas/t4_funciones.dart';
import 'package:explora_ciencia/presentation/biology/temas/t4_plantas.dart';
import 'package:explora_ciencia/presentation/biology/temas/t4_tiempo.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_abeja.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_guardianes.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Tema 4: cuatro misiones y la enciclopedia al final', () {
    final t4 = temasBio[4]!;
    expect(t4.misiones.map((m) => m.subtitulo), bioTopics[4]!.missions);
    final m1 = t4.misiones[0].pasos.map((p) => p.id).toList();
    expect(m1.take(3), ['t4_m1_exp', 't4_m1_clas', 't4_m1_juego']);
    expect(m1, containsAll(['t4_m1_flor', 't4_m1_formas', 't4_m1_sim', 't4_m1_lab', 't4_m1_abeja']));
    expect(t4.misiones.last.pasos.last.id, 't4_m4_enciclopedia');
    // Todas las misiones tienen simulación o laboratorio y juego
    for (final m in t4.misiones) {
      final tipos = m.pasos.map((p) => p.tipo.name).toSet();
      expect(tipos, containsAll(['laboratorio', 'juego']), reason: m.subtitulo);
    }
  });

  test('Abeja: el polen solo poliniza flores de la misma especie', () {
    final m = ModeloAbeja()..empezar();
    m.nubes.clear();
    final a = m.flores.first;
    final misma = m.flores.firstWhere((f) => f != a && f.especie == a.especie);
    final otra = m.flores.firstWhere((f) => f.especie != a.especie);
    m.abeja = a.pos;
    m.destino = a.pos;
    m.avanzar(0.02);
    expect(m.polenDe, a.especie);
    m.abeja = otra.pos;
    m.destino = otra.pos;
    m.avanzar(0.02);
    expect(otra.polinizada, isFalse);
    m.abeja = misma.pos;
    m.destino = misma.pos;
    m.avanzar(0.02);
    expect(misma.polinizada, isTrue);
    expect(m.puntos, 1);
  });

  test('Guardianes: tocar una amenaza la quita', () {
    final m = ModeloGuardianes()..empezar();
    for (var i = 0; i < 30 && m.amenazas.isEmpty; i++) {
      m.avanzar(0.05);
    }
    final a = m.amenazas.first;
    m.tocar(a.pos);
    expect(m.amenazas, isNot(contains(a)));
    expect(m.puntos, 1);
  });

  testWidgets('Simulación: polinización, dispersión y germinación', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[4]!, const SimCicloSemilla(actividad: 't4_m1_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimCicloSemillaState>(find.byType(SimCicloSemilla));
    for (var e = 0; e < 2; e++) {
      for (var i = 0; i < 3; i++) {
        s.probar(i);
      }
      expect(s.etapaLista, isTrue);
      s.siguiente();
    }
    s.ajustar(a: 0.1, temp: 0.6);
    expect(s.germino, isFalse);
    s.ajustar(a: 0.6);
    expect(s.germino, isTrue);
    await cuadros(tester, 4);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Laboratorio de germinación', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[4]!, const LabGerminacion(actividad: 't4_m1_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    await tester.tap(find.textContaining('A. Con agua'));
    await cuadros(tester, 3);
    final s = tester.state<LabGerminacionState>(find.byType(LabGerminacion));
    expect(s.hipotesis, 0);
    // ignore: invalid_use_of_protected_member
    s.setState(() => s.dia = 7);
    await cuadros(tester, 3);
    await tester.tap(find.text('Agua y temperatura adecuada'));
    await cuadros(tester, 3);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Nacimientos y detective', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[4]!, const SimNacimientos(actividad: 't4_m2_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimNacimientosState>(find.byType(SimNacimientos));
    for (var i = 0; i < animalesNacimiento.length; i++) {
      s.elegir(i);
      s.mover(1);
    }
    await cuadros(tester, 3);
    expect(s.listo, isTrue);
    await tester.pumpWidget(lanzar(temasBio[4]!, const LabDetectiveNacimientos(actividad: 't4_m2_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    final d = tester.state<LabDetectiveNacimientosState>(find.byType(LabDetectiveNacimientos));
    for (final c in casosIndagacion) {
      d.verPista();
      d.verPista();
      d.responder(c.oviparo);
      d.siguiente();
    }
    await cuadros(tester, 3);
    expect(d.terminado, isTrue);
    expect(d.errores, 0);
  });

  testWidgets('Funciones vitales y laboratorio de relación', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[4]!, const SimFuncionesVitales(actividad: 't4_m3_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimFuncionesVitalesState>(find.byType(SimFuncionesVitales));
    for (var a = 0; a < seresFunciones.length; a++) {
      for (var f = 0; f < 3; f++) {
        s.ver(a, f);
      }
    }
    expect(s.listo, isTrue);
    await tester.pumpWidget(lanzar(temasBio[4]!, const LabRelacion(actividad: 't4_m3_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    final l = tester.state<LabRelacionState>(find.byType(LabRelacion));
    l.moverDias(7);
    l.moverLuz(1);
    for (var i = 0; i < 3; i++) {
      l.registrarReaccion(300);
    }
    await cuadros(tester, 3);
    expect(l.hechos.length, 3);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Fosilización, fósiles y enciclopedia', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[4]!, const LabFosilizacion(actividad: 't4_m4_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    final f = tester.state<LabFosilizacionState>(find.byType(LabFosilizacion));
    for (var i = 0; i < 6; i++) {
      f.avanzar();
    }
    expect(f.paso, 4);
    f.excavarTodo();
    await cuadros(tester, 3);
    expect(f.excavado, isTrue);

    await tester.pumpWidget(lanzar(temasBio[4]!, const FosilesParientes(actividad: 't4_m4_fosiles'), ProgresoJuego()));
    await cuadros(tester, 6);
    final p = tester.state<FosilesParientesState>(find.byType(FosilesParientes));
    for (var i = 0; i < paresFosiles.length; i++) {
      p.elegirFosil(i);
      p.elegirActual(i);
    }
    expect(p.unidos.length, paresFosiles.length);

    await tester.pumpWidget(lanzar(temasBio[4]!, const EnciclopediaDigital(actividad: 't4_m4_enciclopedia'), ProgresoJuego()));
    await cuadros(tester, 6);
    final e = tester.state<EnciclopediaDigitalState>(find.byType(EnciclopediaDigital));
    for (var i = 0; i < organismos.length; i++) {
      e.irA(organismos[i].escenario);
      e.observar(i);
      // ignore: invalid_use_of_protected_member
      e.setState(() {
        e.rep = organismos[i].reproduccion;
        e.nut = organismos[i].nutricion;
      });
      e.registrar();
    }
    await cuadros(tester, 3);
    expect(e.registrados.length, organismos.length);
    expect(e.completa, isTrue);
    expect(e.errores, 0);
    expect(tester.takeException(), isNull);
  });
}
