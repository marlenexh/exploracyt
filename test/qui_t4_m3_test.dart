import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/quimica/q4_conservacion.dart';
import 'package:explora_ciencia/presentation/quimica/q4_detectives.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema4.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Química Tema 4 · Misión 3: estructura', () {
    final ids = quiTema4.misiones[2].pasos.map((p) => p.id).toList();
    expect(ids, ['q4_m3_exp', 'q4_m3_porque', 'q4_m3_almacen', 'q4_m3_lab', 'q4_m3_culturas', 'q4_m3_juego', 'q4_m3_video', 'q4_m3_mini']);
  });

  testWidgets('Conservación: comparar muestras, comunidad y culturas', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema4, const ComparaConservacion(actividad: 'q4_m3_exp'), ProgresoJuego()));
    await cuadros(tester, 3);
    final co = tester.state<ComparaConservacionState>(find.byType(ComparaConservacion).last);
    for (var i = 0; i < 3; i++) {
      co.elegir(i);
      co.conservar();
      await cuadros(tester, 20);
      expect(co.tratada, isTrue);
      for (var k = 0; k < 6; k++) {
        co.adelantar();
        await cuadros(tester, 9);
      }
      expect(co.dia, greaterThanOrEqualTo(10));
      expect(co.conservada, lessThan(co.sinTratar));
      expect(co.sinTratar, 1);
    }
    expect(co.comparados.length, 3);
    expect(co.listo, isFalse);
    co.respuesta = 0;
    expect(co.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const ComunidadConservacion(actividad: 'q4_m3_porque'), ProgresoJuego()));
    await cuadros(tester, 3);
    final cm = tester.state<ComunidadConservacionState>(find.byType(ComunidadConservacion).last);
    for (var i = 0; i < lugaresComunidad.length; i++) {
      cm.tocar(lugaresComunidad[i].pos.translate(5, 5));
      expect(cm.lugar, i);
      cm.situacion(false);
      await cuadros(tester, 2);
      cm.situacion(true);
    }
    expect(cm.comparado, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const TecnicasCulturas(actividad: 'q4_m3_culturas'), ProgresoJuego()));
    await cuadros(tester, 3);
    final tc = tester.state<TecnicasCulturasState>(find.byType(TecnicasCulturas).last);
    for (var i = 0; i < tecnicasCulturas.length; i++) {
      final t = tecnicasCulturas[i];
      tc.tocar(t.pos);
      expect(tc.sel, i);
      await cuadros(tester, 2);
      tc.responder(t.opciones[1]);
      expect(tc.pista, isNotNull);
      tc.responder(t.principio);
      expect(tc.resueltas.contains(i), isTrue);
    }
    expect(tc.listo, isTrue);
    await cuadros(tester, 2);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Mini misión: crucigrama sin palabras encimadas', (tester) async {
    // Las palabras solo comparten letras iguales en sus cruces.
    final celdas = <(int, int), String>{};
    for (final p in palabrasCrucigrama) {
      for (final (i, c) in p.celdas.indexed) {
        expect(celdas[c] ?? p.palabra[i], p.palabra[i], reason: '${p.palabra} en $c');
        celdas[c] = p.palabra[i];
        expect(c.$1, inInclusiveRange(0, 8));
        expect(c.$2, inInclusiveRange(0, 11));
      }
    }
    pantalla(tester, const Size(1280, 800));
    int? fin;
    await tester.pumpWidget(lanzar(quiTema4, Stack(children: [FaseCrucigrama(color: Colors.blue, onCompleto: (e) => fin = e)]), ProgresoJuego()));
    await cuadros(tester, 2);
    final s = tester.state<FaseCrucigramaState>(find.byType(FaseCrucigrama).last);
    s.letra('Z');
    expect(s.errores, 1);
    for (var i = 0; i < palabrasCrucigrama.length; i++) {
      s.elegir(i);
      final p = palabrasCrucigrama[i];
      for (final (k, c) in p.celdas.indexed) {
        if (!s.escritas.containsKey(c)) s.letra(p.palabra[k]);
      }
      expect(s.palabraLista(i), isTrue);
      await cuadros(tester, 1);
    }
    expect(s.completo, isTrue);
    await tester.tap(find.text('Continuar'));
    await cuadros(tester, 5);
    expect(fin, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Detectives: reunir evidencias, resolver y avanzar de caso', () {
    final m = ModeloDetective()..empezar();
    m.abrirResolver();
    expect(m.resolviendo, isFalse);
    expect(m.aviso, contains('faltan'));
    // Un instrumento sin pista no da evidencia
    m.elegirHerramienta('nariz');
    m.examinar(1);
    expect(m.clavesHalladas, 0);
    for (var n = 0; n < casosCientificos.length; n++) {
      expect(m.caso, n);
      final caso = m.actual;
      for (var i = 0; i < caso.objetos.length; i++) {
        caso.objetos[i].evidencias.forEach((inst, e) {
          m.elegirHerramienta(inst);
          m.tocar(caso.objetos[i].pos.translate(10, 10));
        });
      }
      expect(m.puedeResolver, isTrue);
      m.abrirResolver();
      expect(m.resolviendo, isTrue);
      m.responder(caso.opciones[2]);
      expect(m.errores, n + 1);
      m.responder(caso.opciones.first);
      expect(m.aviso, startsWith('✅'));
      for (var t = 0; t < 70; t++) {
        m.avanzar(0.05);
      }
    }
    expect(m.terminado && m.gano, isTrue);
  });
}
