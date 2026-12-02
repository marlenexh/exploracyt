import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/biology/tema_bio_screen.dart' show temasBio;
import 'package:explora_ciencia/presentation/biology/temas/aventura_cuidado.dart';
import 'package:explora_ciencia/presentation/biology/temas/chef_cocina.dart';
import 'package:explora_ciencia/presentation/biology/temas/jarra_tesoro.dart';
import 'package:explora_ciencia/presentation/minijuegos/juego_escaner_nutricional.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  test('Tema 3: pasos nuevos en su lugar', () {
    final t3 = temasBio[3]!;
    final m1 = t3.misiones[0].pasos.map((p) => p.id).toList();
    expect(m1.indexOf('t3_m1_lab'), m1.indexOf('t3_m1_clas') + 1);
    expect(m1.indexOf('t3_m1_juego'), m1.indexOf('t3_m1_lab') + 1);
    final m2 = t3.misiones[1].pasos.map((p) => p.id).toList();
    expect(m2.take(4), ['t3_m2_exp', 't3_m2_jarra', 't3_m2_plato', 't3_m2_clas']);
    expect(t3.misiones[2].pasos.map((p) => p.titulo), contains('Elige tu aventura: cuida a Nutri'));
    expect(t3.misiones[3].pasos.first.titulo, 'Reto: Chef Científico');
  });

  test('Escáner nutricional: hay que descubrir los 7 nutrientes', () {
    final m = ModeloEscaner()..empezar();
    // Arrastrar un alimento al escáner
    m.tomar(ModeloEscaner.lugar(0));
    m.tomar(ModeloEscaner.escaner.center);
    m.soltar();
    for (var i = 0; i < 100; i++) {
      m.avanzar(0.05);
    }
    expect(m.analizados, contains(0));
    expect(m.descubiertos, containsAll(alimentosLab[0].nutrientes));
    // Analizar alimentos variados hasta descubrir todo
    for (final i in [7, 12, 17, 22, 3, 8, 14, 20]) {
      m.analizar(i);
      for (var k = 0; k < 100 && !m.terminado; k++) {
        m.avanzar(0.05);
      }
    }
    expect(m.descubiertos.length, nutrientesEscaner.length);
    expect(m.gano, isTrue);
    expect(m.marcador, contains('Carbohidratos: Proporcionan energía.'));
  });

  testWidgets('Jarra del Buen Beber: niveles y vasos de agua', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[3]!, const PantallaJarraBuenBeber(actividad: 't3_m2_jarra'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<PantallaJarraBuenBeberState>(find.byType(PantallaJarraBuenBeber));
    for (var i = 0; i < 6; i++) {
      s.ver(i);
    }
    for (var i = 0; i < 7; i++) {
      s.servirVaso();
    }
    await cuadros(tester, 4);
    expect(s.listo, isTrue);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Búsqueda del tesoro: pistas y errores', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[3]!, const BusquedaTesoro(actividad: 't3_m2_clas'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<BusquedaTesoroState>(find.byType(BusquedaTesoro));
    s.abrir(escondites.indexWhere((e) => e.grupo < 0)); // los dulces no cuentan
    expect(s.errores, 1);
    for (final (_, grupo) in pistasTesoro) {
      final i = escondites.indexWhere((e) => e.grupo == grupo && !s.encontrados.contains(escondites.indexOf(e)));
      s.abrir(i);
    }
    await cuadros(tester, 4);
    expect(s.terminado, isTrue);
  });

  testWidgets('Elige tu aventura: el día de Nutri', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[3]!, const AventuraCuidado(actividad: 't3_m3_ord'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<AventuraCuidadoState>(find.byType(AventuraCuidado));
    for (final m in momentosDia) {
      s.elegir(m.opciones.indexWhere((o) => o.saludable));
      await cuadros(tester, 2);
      s.siguiente();
    }
    await cuadros(tester, 4);
    expect(s.terminado, isTrue);
    expect(s.saludables, momentosDia.length);
    expect(find.byTooltip('Terminar'), findsOneWidget);
  });

  testWidgets('Chef Científico: mercado, cocina y servicio', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(temasBio[3]!, const ChefCocina(actividad: 't3_int_sit'), ProgresoJuego()));
    await cuadros(tester, 6);
    final s = tester.state<ChefCocinaState>(find.byType(ChefCocina));
    int idx(String n) => ingredientesMercado.indexWhere((i) => i.nombre == n);
    s.verMercado();
    for (final n in ['Zanahoria', 'Tortilla', 'Frijoles', 'Agua simple']) {
      s.tomarDelMercado(idx(n));
    }
    s.irACocina();
    await cuadros(tester, 2);
    // El agua no va a la estufa
    s.seleccionar(3);
    s.usar(Herramienta.estufa);
    expect(s.aviso, contains('vaso'));
    s.usar(Herramienta.vaso);
    // Frijoles: primero estufa
    s.seleccionar(2);
    s.usar(Herramienta.plato);
    expect(s.enPlato, isEmpty);
    s.usar(Herramienta.estufa);
    s.terminarDeCocinar();
    s.usar(Herramienta.plato);
    s.seleccionar(1);
    s.usar(Herramienta.estufa);
    s.terminarDeCocinar();
    s.usar(Herramienta.plato);
    s.seleccionar(0);
    s.usar(Herramienta.tabla);
    s.usar(Herramienta.plato);
    expect(s.todoServido, isTrue);
    s.servir();
    expect(s.evaluacion!.estrellas, 3);
    s.siguienteCliente();
    expect(s.cliente, 1);
    await cuadros(tester, 4);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
