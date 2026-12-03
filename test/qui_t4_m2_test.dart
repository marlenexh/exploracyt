import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/quimica/q4_conservacion_juegos.dart';
import 'package:explora_ciencia/presentation/quimica/q4_descomposicion.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema4.dart';

import 'mundo_temas_util.dart';

void correr(dynamic m, double segundos) {
  for (var t = 0.0; t < segundos; t += 0.05) {
    m.avanzar(0.05);
  }
}

void main() {
  setUpAll(fuentes);

  test('Química Tema 4 · Misión 2: estructura', () {
    expect(quiTema4.misiones.map((m) => m.subtitulo), quiTopics[4]!.missions);
    final ids = quiTema4.misiones[1].pasos.map((p) => p.id).toList();
    expect(ids, containsAllInOrder(['q4_m2_misterio', 'q4_m2_exp', 'q4_m2_porque', 'q4_m2_micro', 'q4_m2_factores', 'q4_m2_cambios', 'q4_m2_juego']));
    expect(ids, isNot(contains('q4_m2_lab')));
    expect(ids.last, 'q4_m2_mini');
    expect(quiTema4.misiones[2].pasos.map((p) => p.id), containsAll(['q4_m3_almacen', 'q4_m3_lab', 'q4_m3_juego']));
  });

  testWidgets('Misterio, máquina del tiempo, lupa y microscopio', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema4, const MisterioDescomposicion(actividad: 'q4_m2_misterio'), ProgresoJuego()));
    await cuadros(tester, 3);
    final mi = tester.state<MisterioDescomposicionState>(find.byType(MisterioDescomposicion).last);
    expect(find.text(cartaMisterio), findsOneWidget);
    mi.empezar();
    for (var i = 0; i < sospechososMisterio.length; i++) {
      mi.elegir(i);
      for (var e = 0; e < etapasDias.length; e++) {
        mi.verEtapa(e);
        await cuadros(tester, 1);
      }
    }
    expect(mi.investigado, isTrue);
    await cuadros(tester, 2);

    await tester.pumpWidget(lanzar(quiTema4, const MaquinaTiempo(actividad: 'q4_m2_exp'), ProgresoJuego()));
    await cuadros(tester, 3);
    final mt = tester.state<MaquinaTiempoState>(find.byType(MaquinaTiempo).last);
    for (var i = 0; i < 2; i++) {
      mt.elegir(i);
      mt.adelantar(1);
      await cuadros(tester, 10);
      expect(mt.dia.round(), 1);
      for (var k = 0; k < 2; k++) {
        mt.adelantar(7);
        await cuadros(tester, 30);
      }
      expect(mt.dia.round(), 14);
    }
    expect(mt.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const LupaProcesos(actividad: 'q4_m2_porque'), ProgresoJuego()));
    await cuadros(tester, 3);
    final lu = tester.state<LupaProcesosState>(find.byType(LupaProcesos).last);
    lu.mover(const Offset(300, 60));
    expect(lu.viendo, isNull);
    for (final p in procesosAlimentos) {
      lu.mover(p.pos.translate(5, -28));
      await cuadros(tester, 2);
    }
    expect(lu.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const MicroscopioVirtual(actividad: 'q4_m2_micro'), ProgresoJuego()));
    await cuadros(tester, 3);
    final mc = tester.state<MicroscopioVirtualState>(find.byType(MicroscopioVirtual).last);
    for (var i = 0; i < muestrasMicro.length; i++) {
      mc.elegir(i);
      mc.acercar(0.5);
      await cuadros(tester, 2);
      expect(mc.vistos.contains(i), isFalse);
      mc.acercar(1);
      await cuadros(tester, 4);
    }
    expect(mc.listo, isTrue);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Factores, cambios y almacén', (tester) async {
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(lanzar(quiTema4, const FactoresDescomposicion(actividad: 'q4_m2_factores'), ProgresoJuego()));
    await cuadros(tester, 3);
    final f = tester.state<FactoresDescomposicionState>(find.byType(FactoresDescomposicion).last);
    for (final t in [1, 0, 2]) {
      f.temperatura = t;
      f.pasarDias();
      await cuadros(tester, 44);
    }
    // No todos se descomponen igual: el pescado antes que el arroz.
    f.temperatura = 1;
    expect(f.frescura(0, 4), lessThan(f.frescura(5, 4)));
    expect(f.listo, isFalse);
    f.respuesta = 0;
    expect(f.listo, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const CambiosDescomposicion(actividad: 'q4_m2_cambios'), ProgresoJuego()));
    await cuadros(tester, 3);
    final ca = tester.state<CambiosDescomposicionState>(find.byType(CambiosDescomposicion).last);
    for (var i = 0; i < antesDespues.length; i++) {
      final ad = ca.ad;
      ca.marcar('sabor' == ad.propiedades.first ? 'color' : 'sabor');
      if (!ad.propiedades.contains(ca.marcadas.first)) {
        ca.comprobar();
        expect(ca.pista, isNotNull);
        ca.marcar(ca.marcadas.first);
      }
      for (final p in ad.propiedades) {
        if (!ca.marcadas.contains(p)) ca.marcar(p);
      }
      ca.comprobar();
      expect(ca.fase, 1);
      ca.recuperar(!ad.recuperable);
      expect(ca.pista, isNotNull);
      ca.recuperar(ad.recuperable);
      expect(ca.fase, 2);
      ca.siguiente();
      await cuadros(tester, 2);
    }
    expect(ca.todos, isTrue);

    await tester.pumpWidget(lanzar(quiTema4, const AlmacenConservacion(actividad: 'q4_m3_almacen'), ProgresoJuego()));
    await cuadros(tester, 3);
    final al = tester.state<AlmacenConservacionState>(find.byType(AlmacenConservacion).last);
    for (var i = 0; i < maquinasConservacion.length; i++) {
      al.avanzar(1);
      await cuadros(tester, 30);
      expect(al.frente, i);
      al.usar();
      await cuadros(tester, 34);
    }
    expect(al.listo, isTrue);
    al.irA(100);
    await cuadros(tester, 30);
    expect(al.camara, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  test('Cámaras experimentales: una condición a la vez', () {
    final m = ModeloCamaras()..empezar();
    // Arrastrar la fresa a la cámara A y tocar para ponerla en la B
    m.arrastrar(ModeloCamaras.muestraEnBandeja(0));
    m.arrastrar(ModeloCamaras.interior(0).center);
    m.soltar();
    expect(m.cam[0].muestra, 0);
    m.tocar(ModeloCamaras.muestraEnBandeja(1));
    m.tocar(ModeloCamaras.interior(1).center);
    expect(m.cam[1].muestra, 1);
    m.correr();
    expect(m.corriendo, isFalse);
    expect(m.aviso, contains('MISMO'));
    m.colocar(1, 0);
    m.correr();
    expect(m.aviso, contains('iguales'));
    // Termómetro arrastrable: enfría la cámara A
    final b = ModeloCamaras.baseTermometro(0);
    m.arrastrar(b.translate(0, -100));
    m.arrastrar(b.translate(0, -10));
    m.soltar();
    expect(m.cam[0].temp, lessThan(0));
    m.alternarHumedad(1);
    m.correr();
    expect(m.aviso, contains('solo UNA'));
    m.alternarHumedad(1);
    m.correr();
    expect(m.corriendo, isTrue);
    correr(m, 4);
    expect(m.comparaciones, {'temperatura'});
    expect(m.cam[0].deterioro, lessThan(m.cam[1].deterioro));
    m.ponerTemperatura(0, 22);
    m.tocar(ModeloCamaras.botonHumedad(0));
    m.correr();
    correr(m, 4);
    m.alternarHumedad(0);
    m.tocar(ModeloCamaras.botonAire(1));
    expect(m.cam[1].aire, isFalse);
    m.correr();
    correr(m, 4);
    expect(m.terminado && m.gano, isTrue);
  });

  test('Fábrica de conservación: las rutas de solución funcionan', () {
    final m = ModeloFabrica()..empezar();
    // Sin cintas, el alimento se cae
    m.encender();
    correr(m, 1);
    expect(m.errores, 1);
    for (var n = 0; n < pedidosFabrica.length; n++) {
      expect(m.nivel, n);
      final pd = m.pedido;
      pd.solucion.forEach((p, d) => m.poner(p.$1, p.$2, d));
      // Tocar una máquina o una caja no pone cinta
      final maq = pd.maquinas.keys.first;
      m.poner(maq.$1, maq.$2, 1);
      expect(m.cintas.containsKey(maq), isFalse);
      m.encender();
      while (m.corriendo) {
        m.avanzar(0.05);
      }
      expect(m.aviso, startsWith('✅'), reason: 'pedido $n: ${m.aviso}');
      correr(m, 2);
    }
    expect(m.terminado && m.gano, isTrue);
  });

  test('Fábrica: pasar por la máquina equivocada no cumple el pedido', () {
    final m = ModeloFabrica()..empezar();
    // Pedido 1: fresas congeladas; la ruta por el refrigerador no cumple el pedido
    m.elegirHerramienta(2);
    m.tocar(ModeloFabrica.centroDe(0, 1));
    m.tocar(ModeloFabrica.centroDe(0, 2));
    m.elegirHerramienta(1);
    for (var c = 0; c < 6; c++) {
      if (c != 3) m.poner(c, 3, 1);
    }
    m.poner(6, 3, 3);
    m.poner(6, 2, 3);
    m.poner(6, 1, 1);
    m.encender();
    correr(m, 6);
    expect(m.aviso, contains('se necesitaba'));
    expect(m.errores, 1);
  });

  testWidgets('Mini misión: sopa de letras', (tester) async {
    pantalla(tester, const Size(1280, 800));
    int? fin;
    await tester.pumpWidget(lanzar(quiTema4, Stack(children: [FaseSopaLetras(color: Colors.green, onCompleto: (e) => fin = e)]), ProgresoJuego()));
    await cuadros(tester, 2);
    final s = tester.state<FaseSopaLetrasState>(find.byType(FaseSopaLetras).last);
    for (final p in palabrasSopa) {
      var i = 0;
      for (final (f, c) in p.celdas) {
        expect(s.letras[f][c], p.palabra[i++]);
      }
    }
    s.tocar(3, 3);
    s.tocar(3, 5);
    expect(s.errores, 1);
    for (final p in palabrasSopa) {
      s.tocar(p.fin.$1, p.fin.$2);
      s.tocar(p.inicio.$1, p.inicio.$2);
      await cuadros(tester, 1);
    }
    expect(s.completa, isTrue);
    await tester.tap(find.text('Continuar'));
    await cuadros(tester, 5);
    expect(fin, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
