import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/bio_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/tema_bio_screen.dart' show temasBio;
import 'package:explora_ciencia/presentation/biology/temas/t5_biodiversidad.dart';
import 'package:explora_ciencia/presentation/biology/temas/t5_problemas.dart';
import 'package:explora_ciencia/presentation/biology/temas/t5_sustentable.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Tema 5: cuatro misiones y el reto final al cierre de la Misión 4', () {
    final t5 = temasBio[5]!;
    expect(t5.misiones.map((m) => m.subtitulo), bioTopics[5]!.missions);
    expect(t5.misiones.last.pasos.last.id, 't5_m4_reto');
    for (final m in t5.misiones) {
      final tipos = m.pasos.map((p) => p.tipo.name).toSet();
      expect(tipos, containsAll(['laboratorio', 'juego', 'simulacion']), reason: m.subtitulo);
    }
    // En la Misión 1 la importancia sociocultural ya no habla de tradiciones
    final textoM1 = t5.misiones.first.pasos.map((p) => p.titulo).join(' ');
    expect(textoM1.toLowerCase(), isNot(contains('tradici')));
  });

  testWidgets('Contador de especies y México megadiverso', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[5]!, const SimContadorEspecies(actividad: 't5_m1_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimContadorEspeciesState>(find.byType(SimContadorEspecies));
    for (var i = 0; i < gruposEspecies.length; i++) {
      s.ver(i);
    }
    expect(s.total, greaterThan(1800000));
    expect(s.listo, isTrue);

    await tester.pumpWidget(lanzar(temasBio[5]!, const LabMegadiverso(actividad: 't5_m1_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    await tester.tap(find.text('Por su ubicación, relieve, climas y mares'));
    await cuadros(tester, 3);
    final l = tester.state<LabMegadiversoState>(find.byType(LabMegadiverso));
    for (var i = 0; i < factoresMegadiverso.length; i++) {
      l.activar(i);
    }
    await cuadros(tester, 3);
    await tester.tap(find.text('Por su ubicación, relieve, climas y mares'));
    await cuadros(tester, 3);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Servicios ambientales y lluvia sobre el suelo', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[5]!, const SimServiciosAmbientales(actividad: 't5_m2_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimServiciosAmbientalesState>(find.byType(SimServiciosAmbientales));
    for (var i = 0; i < serviciosAmbientales.length; i++) {
      s.ver(i);
    }
    expect(s.listo, isFalse);
    s.talar(true);
    expect(s.listo, isTrue);

    await tester.pumpWidget(lanzar(temasBio[5]!, const LabLluviaSuelo(actividad: 't5_m2_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    await tester.tap(find.text('En el suelo sin plantas'));
    await cuadros(tester, 3);
    final l = tester.state<LabLluviaSueloState>(find.byType(LabLluviaSuelo));
    // ignore: invalid_use_of_protected_member
    l.setState(() => l.lluvia = 1);
    await cuadros(tester, 3);
    await tester.tap(find.text('En el suelo sin plantas'));
    await cuadros(tester, 3);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Efecto invernadero, comunidad y causa y consecuencia', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[5]!, const SimInvernadero(actividad: 't5_m3_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<SimInvernaderoState>(find.byType(SimInvernadero));
    expect(s.temperatura, 15);
    s.cambiarAtmosfera(false);
    expect(s.temperatura, -18);
    s.cambiarAtmosfera(true);
    for (var i = 0; i < fuentesGases.length; i++) {
      s.fuente(i);
    }
    expect(s.temperatura, greaterThan(17));
    expect(s.listo, isTrue);

    await tester.pumpWidget(lanzar(temasBio[5]!, const LabComunidad(actividad: 't5_m3_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    final c = tester.state<LabComunidadState>(find.byType(LabComunidad));
    for (var i = 0; i < problemasComunidad.length; i++) {
      c.investigar(i);
      c.elegirConsecuencia(problemasComunidad[i].consecuencia);
    }
    expect(c.listo, isTrue);
    expect(c.errores, 0);

    await tester.pumpWidget(lanzar(temasBio[5]!, const JuegoCausaConsecuencia(actividad: 't5_m3_juego'), ProgresoJuego()));
    await cuadros(tester, 6);
    final j = tester.state<JuegoCausaConsecuenciaState>(find.byType(JuegoCausaConsecuencia));
    for (var i = 0; i < paresCausa.length; i++) {
      j.elegirCausa(i);
      j.elegirConsecuencia(i);
    }
    expect(j.unidos.length, paresCausa.length);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Casa sustentable, huella y comunidad sustentable', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[5]!, const CasaSustentable(actividad: 't5_m4_sim'), ProgresoJuego()));
    await cuadros(tester, 6);
    final casa = tester.state<CasaSustentableState>(find.byType(CasaSustentable));
    for (var i = 0; i < problemasCasa.length; i++) {
      casa.arreglar(i);
    }
    expect(casa.listo, isTrue);
    expect(casa.nivel(0), 1);

    await tester.pumpWidget(lanzar(temasBio[5]!, const LabHuella(actividad: 't5_m4_lab'), ProgresoJuego()));
    await cuadros(tester, 6);
    final h = tester.state<LabHuellaState>(find.byType(LabHuella));
    for (var c = 0; c < categoriasHuella.length; c++) {
      h.responder(c, 2);
    }
    final antes = h.planetas;
    expect(antes, greaterThan(2));
    for (var c = 0; c < categoriasHuella.length; c++) {
      h.meta(c);
    }
    expect(h.planetas, lessThan(antes));

    await tester.pumpWidget(lanzar(temasBio[5]!, const RetoComunidadSustentable(actividad: 't5_m4_reto'), ProgresoJuego()));
    await cuadros(tester, 6);
    final r = tester.state<RetoComunidadSustentableState>(find.byType(RetoComunidadSustentable));
    for (var i = 0; i < rondasComunidad.length; i++) {
      r.decidir(1);
      r.seguir();
    }
    await cuadros(tester, 4);
    expect(r.terminado, isTrue);
    expect(r.sustentables, rondasComunidad.length);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });
}
