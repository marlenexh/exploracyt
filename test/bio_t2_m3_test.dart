import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/tema_bio_screen.dart' show temasBio;
import 'package:explora_ciencia/presentation/biology/temas/lab_unipluri.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_celula_viva.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_plataforma_celulas.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Tema 2 · Misión 3 e integradora tienen los pasos nuevos', () {
    final t2 = temasBio[2]!;
    final m3 = t2.misiones[2].pasos.map((p) => p.id).toList();
    expect(m3, containsAllInOrder(['t2_m3_exp', 't2_m3_clas', 't2_m3_lab', 't2_m3_video', 't2_m3_juego', 't2_m3_mini']));
    expect(t2.misiones[3].pasos.first.id, 't2_int_celula');
    expect(t2.misiones[3].pasos.last.titulo, contains('Supercerebro'));
  });

  test('Juego de plataformas: hay que juntar los seres correctos para pasar de nivel', () {
    final m = ModeloPlataformaCelulas()..empezar();
    // Correr hasta la meta sin juntar nada (sin seres ni virus en el camino): no deja pasar.
    m.seres.clear();
    m.virus.clear();
    m.der = true;
    for (var i = 0; i < 2000 && m.zati.dx < ModeloPlataformaCelulas.meta - 5; i++) {
      m.avanzar(0.02);
    }
    for (var i = 0; i < 50; i++) {
      m.avanzar(0.02);
    }
    expect(m.nivel, 0);
    expect(m.mensaje, contains('Te faltan'));
    // Si toma seres correctos, el nivel avanza al llegar a la meta.
    m.correctosNivel = ModeloPlataformaCelulas.necesarios;
    for (var i = 0; i < 50; i++) {
      m.avanzar(0.02);
    }
    expect(m.nivel, 1);
    expect(m.buscaUnicelulares, isFalse);
  });

  test('Juego de plataformas: tomar un ser equivocado quita una vida', () {
    final m = ModeloPlataformaCelulas()..empezar();
    final malo = m.seres.firstWhere((s) => !s.unicelular);
    m.zati = malo.pos;
    m.avanzar(0.016);
    expect(m.vidas, ModeloPlataformaCelulas.vidasMax - 1);
    expect(m.mensaje, contains('pluricelular'));
  });

  test('Célula viva: cada estructura hace su trabajo y las situaciones se resuelven', () {
    final m = ModeloCelulaViva()..elegir(false);
    m.empezar();
    final energia = m.r(Recurso.energia);
    m.tocar(Estructura.mitocondria);
    expect(m.r(Recurso.energia), greaterThan(energia));
    m.avanzar(0.5);
    final desechos = m.r(Recurso.desechos);
    m.tocar(Estructura.salida);
    expect(m.r(Recurso.desechos), lessThan(desechos));
    // Llega una situación y se resuelve con la estructura correcta.
    for (var i = 0; i < 400 && m.situacion == null; i++) {
      m.avanzar(0.05);
    }
    final s = m.situacion!;
    m.avanzar(0.5);
    m.tocar(s.solucion);
    expect(m.situacion, isNull);
    expect(m.resueltas, 1);
  });

  test('Célula viva: con buena estrategia se completan las dos células', () {
    for (final vegetal in [false, true]) {
      final m = ModeloCelulaViva()..elegir(vegetal);
      m.empezar();
      var t = 0.0;
      while (m.jugando && t < 200) {
        m.avanzar(0.05);
        t += 0.05;
        if (m.situacion != null) {
          m.avanzar(0.45);
          m.tocar(m.situacion!.solucion);
          continue;
        }
        // Estrategia: mantener todo en verde.
        if (m.r(Recurso.desechos) > 50) m.tocar(Estructura.salida);
        if (m.r(Recurso.agua) < 50) m.tocar(vegetal ? Estructura.entrada : Estructura.vacuola);
        if (m.r(Recurso.nutrientes) < 40 || m.r(Recurso.oxigeno) < 40) m.tocar(vegetal ? Estructura.cloroplasto : Estructura.entrada);
        if (m.r(Recurso.energia) < 60) m.tocar(Estructura.mitocondria);
      }
      expect(m.gano, isTrue, reason: vegetal ? 'vegetal' : 'animal');
      expect(m.completadas, contains(vegetal));
    }
  });

  testWidgets('Laboratorio: microscopio con preguntas y comprobación de funciones', (tester) async {
    pantalla(tester, const Size(844, 390));
    final p = ProgresoJuego();
    await tester.pumpWidget(lanzar(temasBio[2]!, const LabUniPluri(actividad: 't2_m3_lab'), p));
    await cuadros(tester, 8);
    final lab = tester.state<LabUniPluriState>(find.byType(LabUniPluri));
    // Microscopio: elegir el tipo de célula y observar
    await tester.tap(find.text('Pluricelulares'));
    await cuadros(tester, 3);
    expect(find.text('Hoja'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      lab.abrirMuestra(i);
      await cuadros(tester, 4);
      lab.responder(0);
      await cuadros(tester, 2);
    }
    expect(lab.microscopioListo, isTrue);
    await tester.tap(find.byTooltip('Comprobar funciones'));
    await cuadros(tester, 4);
    // Energía sin nutrientes ni oxígeno: no se puede todavía
    lab.hacer(AccionCelula.energia);
    await cuadros(tester, 2);
    expect(lab.hechas, isEmpty);
    for (final a in AccionCelula.animal) {
      lab.hacer(a);
    }
    lab.vegetal = true;
    for (final a in AccionCelula.vegetal) {
      lab.hacer(a);
    }
    await cuadros(tester, 4);
    expect(lab.funcionesListas, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Juego de la célula: se elige la célula y se ve el escenario', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[2]!, const JuegoCelulaViva(actividad: 't2_int_celula'), ProgresoJuego()));
    await cuadros(tester, 6);
    expect(find.text('Célula animal'), findsOneWidget);
    await tester.tap(find.text('Célula vegetal'));
    await cuadros(tester, 4);
    await tester.tap(find.byTooltip('¡Jugar!'));
    await cuadros(tester, 10);
    expect(find.text('Energía'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
