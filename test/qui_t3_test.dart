import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/temas/motor.dart';
import 'package:explora_ciencia/presentation/quimica/q3_aldea.dart';
import 'package:explora_ciencia/presentation/quimica/q3_comun.dart';
import 'package:explora_ciencia/presentation/quimica/q3_estados.dart';
import 'package:explora_ciencia/presentation/quimica/q3_permanentes.dart';
import 'package:explora_ciencia/presentation/quimica/q3_temporales.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema3.dart';

import 'mundo_temas_util.dart';

void correr(dynamic m, double segundos) {
  for (var t = 0.0; t < segundos; t += 0.05) {
    m.avanzar(0.05);
  }
}

void main() {
  setUpAll(fuentes);

  test('Química Tema 3: estructura de las misiones', () {
    expect(quiTema3.misiones.map((m) => m.subtitulo), quiTopics[3]!.missions);
    final tipos = [for (final m in quiTema3.misiones) m.pasos.map((p) => p.tipo).toSet()];
    for (final t in tipos.take(3)) {
      expect(t, containsAll([TipoPasoBio.laboratorio, TipoPasoBio.juego, TipoPasoBio.simulacion]));
    }
    expect(quiTema3.misiones[0].pasos.first.id, 'q3_m1_sit');
    expect(quiTema3.misiones[1].pasos.first.id, 'q3_m2_sit');
    expect(quiTema3.misiones[3].pasos.first.id, 'q3_int_aldea');
    expect(quiTema3.misiones[3].pasos.map((p) => p.id), contains('q3_int_mezclas'));
    expect(quiTema3.misiones[2].pasos.any((p) => p.tipo == TipoPasoBio.video), isTrue);
  });

  testWidgets('Misión 1: situación, explicación, laboratorio y 3D', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(
        quiTema3, HistoriaCotidiana(actividad: 'q3_m1_sit', titulo: 'x', color: Colors.cyan, escenas: escenasChocolate, mensajeFinal: 'ok'), ProgresoJuego()));
    await cuadros(tester, 4);
    final h = tester.state<HistoriaCotidianaState>(find.byType(HistoriaCotidiana).last);
    for (var i = 0; i < escenasChocolate.length; i++) {
      h.actuar();
      await cuadros(tester, 30);
      expect(h.animada, isTrue);
      final e = h.escena;
      if (e.pregunta != null) {
        h.responder((e.correcta + 1) % e.opciones.length);
        expect(h.resuelta, isFalse);
        h.responder(e.correcta);
      }
      expect(h.resuelta, isTrue);
      if (!h.ultima) h.siguiente();
      await cuadros(tester, 2);
    }

    await tester.pumpWidget(lanzar(quiTema3, const ExplicaTemporal(actividad: 'q3_m1_exp'), ProgresoJuego()));
    await cuadros(tester, 3);
    final ex = tester.state<ExplicaTemporalState>(find.byType(ExplicaTemporal).last);
    for (var i = 0; i < ejemplosTemporal.length; i++) {
      ex.elegir(i);
      ex.mover(0.5);
      ex.mover(1);
      await cuadros(tester, 1);
      ex.mover(0);
    }
    expect(ex.todos, isTrue);
    await cuadros(tester, 2);

    await tester.pumpWidget(lanzar(quiTema3, const LabTransformaciones(actividad: 'q3_m1_lab'), ProgresoJuego()));
    await cuadros(tester, 3);
    final lab = tester.state<LabTransformacionesState>(find.byType(LabTransformaciones).last);
    for (var k = 0; k < materialesLab.length; k++) {
      lab.elegir(k);
      lab.calentar();
      await cuadros(tester, 30);
      expect(lab.fase, 1);
      lab.enfriar();
      await cuadros(tester, 32);
      expect(lab.fase, 2);
      lab.clasificar(!materialesLab[k].temporal);
      expect(lab.pista, isNotNull);
      lab.clasificar(materialesLab[k].temporal);
      await cuadros(tester, 1);
    }
    expect(lab.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema3, const Sim3DTemporal(actividad: 'q3_m1_3d'), ProgresoJuego()));
    await cuadros(tester, 3);
    final s3 = tester.state<Sim3DTemporalState>(find.byType(Sim3DTemporal).last);
    for (var i = 0; i < 3; i++) {
      s3.elegir(i);
      s3.calentar();
      await cuadros(tester, 26);
      s3.enfriar();
      await cuadros(tester, 26);
    }
    expect(s3.todos, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Guardián del frío: el frío recupera lo derretido', () {
    final m = ModeloGuardianFrio()..empezar();
    m.ranuras[0]
      ..u = 0.6
      ..derretido = true;
    m.moverA(Offset(ModeloGuardianFrio.xDe(0), 50));
    correr(m, 1.2);
    expect(m.puntos, 1);
    // Sin la nube cerca, algo termina escurriéndose
    m.moverA(const Offset(0, 0));
    correr(m, 20);
    expect(m.errores, greaterThan(0));
    // Se gana al recuperar la meta
    final g = ModeloGuardianFrio()..empezar();
    var t = 0.0;
    while (!g.terminado && t < 400) {
      final peor = List.generate(5, (k) => k).reduce((a, b) => g.ranuras[a].u > g.ranuras[b].u ? a : b);
      // Espera a que algo se derrita bastante y luego lo enfría
      g.moverA(Offset(
          g.ranuras[peor].u >= 0.5 || g.ranuras.any((r) => r.u > 0 && r.derretido && ModeloGuardianFrio.xDe(peor) == g.nube)
              ? ModeloGuardianFrio.xDe(peor)
              : 245.5,
          50));
      correr(g, 0.6);
      t += 0.6;
    }
    expect(g.gano, isTrue);
  });

  testWidgets('Misión 2: situación, señales y diferencias', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema3, const SenalesPermanente(actividad: 'q3_m2_senales'), ProgresoJuego()));
    await cuadros(tester, 3);
    final s = tester.state<SenalesPermanenteState>(find.byType(SenalesPermanente).last);
    for (var i = 0; i < senalesPermanente.length; i++) {
      s.elegir(i);
      s.provocar();
      await cuadros(tester, 32);
    }
    expect(s.todas, isTrue);

    await tester.pumpWidget(lanzar(quiTema3, const DiferenciasCambios(actividad: 'q3_m2_dif'), ProgresoJuego()));
    await cuadros(tester, 3);
    final d = tester.state<DiferenciasCambiosState>(find.byType(DiferenciasCambios).last);
    d.calentar();
    await cuadros(tester, 26);
    d.enfriar();
    await cuadros(tester, 26);
    for (var i = 0; i < filasDiferencia.length; i++) {
      d.verFila(i);
    }
    expect(d.listo, isTrue);
    await cuadros(tester, 2);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Transforma los materiales: cada material con su manipulación', () {
    final m = ModeloManipula()..empezar();
    const c = ModeloManipula.centro;
    // Liga
    m.arrastrar(c);
    m.arrastrar(c.translate(180, 0));
    m.soltar();
    correr(m, 1);
    expect(m.preguntando, isTrue);
    m.responder(false);
    expect(m.errores, 1);
    m.responder(true);
    // Esponja
    m.elegir(1);
    m.arrastrar(c.translate(0, 60));
    m.soltar();
    correr(m, 2);
    m.responder(true);
    // Resorte
    m.elegir(2);
    m.arrastrar(c.translate(0, 90));
    m.soltar();
    correr(m, 6);
    expect(m.preguntando, isTrue);
    m.responder(true);
    // Papel
    m.elegir(3);
    for (var x = 180.0; x <= 430; x += 25) {
      m.arrastrar(Offset(x, c.dy));
    }
    m.soltar();
    correr(m, 1);
    m.responder(false);
    // Vaso
    m.elegir(4);
    m.arrastrar(c.translate(0, -120));
    m.soltar();
    correr(m, 2);
    expect(m.vasoRoto, isTrue);
    m.responder(false);
    // Plastilina
    m.elegir(5);
    for (var k = 0; k < 16; k++) {
      m.arrastrar(c.translate(k * 4.0 - 30, 20));
    }
    m.soltar();
    m.hacerBolita();
    m.responder(true);
    expect(m.terminado && m.gano, isTrue);
  });

  test('La banda de los cambios: sellar solo los permanentes', () {
    final m = ModeloBanda()..empezar();
    var t = 0.0;
    while (!m.terminado && t < 300) {
      for (final o in [...m.banda]) {
        if (o.permanente && o.transformado && !o.sellado) m.tocar(Offset(o.x, ModeloBanda.yBanda - 30));
      }
      m.avanzar(0.05);
      t += 0.05;
    }
    expect(m.gano, isTrue);
    expect(m.errores, 0);
  });

  testWidgets('Misión 3: estados en 3D, ciclo del agua y °C', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema3, const EstadosCambios3D(actividad: 'q3_m3_exp'), ProgresoJuego()));
    await cuadros(tester, 3);
    final e = tester.state<EstadosCambios3DState>(find.byType(EstadosCambios3D).last);
    for (var i = 0; i < cambiosEstado.length; i++) {
      e.elegir(i);
      await cuadros(tester, 2);
    }
    expect(e.todos, isTrue);

    await tester.pumpWidget(lanzar(quiTema3, const CicloAguaPartes(actividad: 'q3_m3_ciclo'), ProgresoJuego()));
    await cuadros(tester, 3);
    final ciclo = tester.state<CicloAguaPartesState>(find.byType(CicloAguaPartes).last);
    expect(partesCiclo.first.titulo, 'El mar');
    for (var i = 1; i < partesCiclo.length; i++) {
      ciclo.siguiente();
      await cuadros(tester, 2);
    }
    expect(ciclo.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema3, const LabTemperatura(actividad: 'q3_m3_lab'), ProgresoJuego()));
    await cuadros(tester, 3);
    final lt = tester.state<LabTemperaturaState>(find.byType(LabTemperatura).last);
    for (final g in [-10.0, 0.0, 25.0, 100.0, 110.0]) {
      lt.poner(g);
      await cuadros(tester, 2);
    }
    expect(lt.listo, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('El viaje de la gota: sin vidas, pausa y explica; gana tras los retos', () {
    final m = ModeloGota()..empezar();
    final malo = m.actual.elementos.indexWhere((e) => !e.correcto);
    m.elegir(malo);
    expect(m.pausa, greaterThan(0));
    expect(m.mensaje, contains('CALOR'));
    expect(m.jugando, isTrue, reason: 'No se pierde: solo se pausa');
    correr(m, 3);
    // Si llega sin elegir, también se pausa con una explicación
    correr(m, 8);
    expect(m.errores, greaterThanOrEqualTo(2));
    expect(m.jugando, isTrue);
    while (!m.terminado) {
      correr(m, 3);
      m.elegir(m.actual.elementos.indexWhere((e) => e.correcto));
    }
    expect(m.gano, isTrue);
    expect(m.puntos, ModeloGota.meta);
  });

  test('La aldea: los 6 lugares y sus habitantes', () {
    final m = ModeloAldea()..empezar();
    m.irA(ModeloAldea.puerta(0));
    correr(m, 3);
    expect(m.lugar, 0);
    m.responder(1);
    expect(m.errores, 1);
    for (var k = 0; k < lugaresAldea.length; k++) {
      if (m.lugar != k) m.entrar(k);
      while (m.pasoActual != null) {
        m.responder(0);
      }
      correr(m, 3);
      expect(m.hechos, contains(k));
    }
    expect(m.gano, isTrue);
  });

  test('Laboratorio de mezclas: agregar, mezclar y separar', () {
    final m = ModeloMezclas()..empezar();
    for (var i = 0; i < mezclasLab.length; i++) {
      expect(m.sel, i);
      m.agregar(0);
      m.agregar(1);
      expect(m.fase, 1);
      for (var k = 0; k < 80 && m.fase == 1; k++) {
        m.mover(ModeloMezclas.vaso.center + Offset.fromDirection(k * 0.5, 50));
      }
      expect(m.fase, 2);
      m.usar((mezclasLab[i].herramienta + 1) % 4);
      expect(m.aviso, startsWith('🤔'));
      m.usar(mezclasLab[i].herramienta);
      correr(m, 3);
      expect(m.fase, 4);
      m.siguiente();
    }
    expect(m.gano, isTrue);
    expect(m.errores, mezclasLab.length);
  });
}
