import 'dart:math' as math;
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:explora_ciencia/presentation/vocacion/creditos_retratos.dart';
import 'package:explora_ciencia/presentation/vocacion/maquina_tiempo_datos.dart';
import 'package:explora_ciencia/presentation/vocacion/explora_profesiones_screen.dart';
import 'package:explora_ciencia/presentation/vocacion/juego_banda_taller.dart';
import 'package:explora_ciencia/presentation/vocacion/diploma_estelar.dart';
import 'package:explora_ciencia/presentation/vocacion/postest_screen.dart';
import 'package:explora_ciencia/presentation/vocacion/mis_descubrimientos_screen.dart';
import 'package:explora_ciencia/presentation/vocacion/personajes_datos.dart';
import 'package:explora_ciencia/presentation/vocacion/personas_transforman_screen.dart';
import 'package:explora_ciencia/presentation/vocacion/profesiones_datos.dart';
import 'package:explora_ciencia/presentation/vocacion/test_intereses_screen.dart';
import 'package:explora_ciencia/presentation/vocacion/vocacion_screen.dart';

import 'mundo_temas_util.dart';

const _tamanos = [Size(390, 844), Size(844, 390), Size(1280, 800)];

void main() {
  setUpAll(fuentes);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('Profesiones: las 30 carreras (5 por mundo) de ciencia y tecnología, completas y con reto válido', () {
    const carreras = [
      'Biología',
      'Ingeniería Biomédica',
      'Ingeniería Forestal',
      'Microbiología e Inmunología',
      'Ciencias Ambientales',
      'Química',
      'Ingeniería Química',
      'Química de alimentos',
      'Química farmacéutica',
      'Química Industrial',
      'Física',
      'Astrofísica',
      'Física Cuántica',
      'Nanotecnología',
      'Ingeniería Aeroespacial',
      'Ingeniería Electrónica',
      'Ingeniería Eléctrica',
      'Ingeniería Mecatrónica',
      'Robótica',
      'Ingeniería en Telecomunicaciones',
      'Inteligencia artificial',
      'Ciencia de datos',
      'Ingeniería en Sistemas Inteligentes',
      'Computación Biomédica',
      'Ciencias de la Computación',
      'Ingeniería de software',
      'Ingeniería en Sistemas Computacionales',
      'Informática',
      'Ciberseguridad',
      'Ingeniería en Desarrollo de Videojuegos',
    ];
    expect(profesiones.map((p) => p.nombre).toSet(), carreras.toSet());
    expect(profesiones.map((p) => p.nombre).toSet().length, profesiones.length);
    final areas = {for (final a in areasProfesiones) a.$1};
    for (final p in profesiones) {
      expect(areas, contains(p.area), reason: p.nombre);
      expect(p.queHace.length, 3, reason: p.nombre);
      expect(p.herramientas.length, 4, reason: p.nombre);
      expect(p.dia.length, 4, reason: p.nombre);
      expect(p.dondeTrabaja.length, 3, reason: p.nombre);
      final (_, opciones, correcta, _) = p.reto;
      expect(correcta, inInclusiveRange(0, opciones.length - 1), reason: p.nombre);
      for (final m in p.mundos) {
        expect(['Biología', 'Química', 'Física', 'Electrónica', 'Inteligencia Artificial', 'Programación'], contains(m), reason: '${p.nombre}: $m');
      }
    }
    for (final a in areasProfesiones) {
      expect(profesiones.where((p) => p.area == a.$1).length, 5, reason: a.$1);
    }
  });

  test('Museo: 5 salas con 6 personas cada una', () {
    expect(salasMuseo.length, 5);
    expect(personajes.length, 30);
    expect(personajes.map((p) => p.nombre).toSet().length, personajes.length);
    for (final s in salasMuseo) {
      expect(personajes.where((p) => p.sala == s.$1).length, 6, reason: s.$1);
    }
    for (final p in personajes) {
      expect(p.historia.length, 3, reason: p.nombre);
      expect(p.pista, isNot(contains(p.nombre)), reason: 'La pista no debe decir el nombre: ${p.nombre}');
    }
  });

  test('Museo: cada persona tiene retrato WebP ligero y crédito de la foto', () {
    for (final p in personajes) {
      final f = File(p.imagen);
      expect(f.existsSync(), isTrue, reason: p.imagen);
      expect(f.lengthSync(), lessThan(60 * 1024), reason: p.imagen);
      expect(creditosRetratos[archivoRetrato(p.nombre)], isNotNull, reason: p.nombre);
    }
    expect(creditosRetratos.length, personajes.length);
    for (final p in personajes) {
      final v = viajesTiempo[p.nombre];
      expect(v, isNotNull, reason: 'Máquina del tiempo de ${p.nombre}');
      expect(v!.viajes.length, 3, reason: p.nombre);
      expect(v.opciones.toSet().length, v.opciones.length, reason: p.nombre);
      expect(profesiones.any((x) => x.nombre == v.profesion), isTrue, reason: '${p.nombre}: ${v.profesion}');
    }
    expect(viajesTiempo.length, personajes.length);
  });

  testWidgets('Vocación: el menú se ve en todos los tamaños y abre cada sección', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: VocacionScreen()));
      await cuadros(tester, 12);
      for (final o in VocacionScreen.opciones) {
        expect(find.byTooltip(o.titulo), findsOneWidget, reason: '$s');
      }
      expect(find.textContaining('Tu camino'), findsOneWidget, reason: '$s');
      expect(tester.takeException(), isNull, reason: '$s');
    }
    await tester.tap(find.byTooltip('Explora profesiones'));
    await cuadros(tester, 12);
    expect(find.byType(ExploraProfesionesScreen), findsOneWidget);
  });

  testWidgets('Vocación: el camino avanza a la parada que sigue', (tester) async {
    SharedPreferences.setMockInitialValues({
      'resultado_test_intereses': 'x',
      ExploraProfesionesScreen.claveFavoritas: ['a', 'b', 'c'],
    });
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(const MaterialApp(home: VocacionScreen()));
    await cuadros(tester, 12);
    final st = tester.state<VocacionScreenState>(find.byType(VocacionScreen));
    expect(st.hechas, [true, true, false, false]);
    expect(st.siguiente, 2);
    expect(find.textContaining('1 · Mis intereses ✓'), findsOneWidget);
    expect(find.textContaining('2 de 4'), findsOneWidget);
    expect(find.textContaining('el museo'), findsWidgets);
  });

  testWidgets('Explora profesiones: filtros, favoritas y detalle interactivo', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: ExploraProfesionesScreen()));
      await cuadros(tester, 12);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    final st = tester.state<ExploraProfesionesScreenState>(find.byType(ExploraProfesionesScreen));
    for (final a in areasProfesiones) {
      expect(find.byTooltip('Casillero de ${a.$1}'), findsOneWidget);
    }
    await tester.tap(find.byTooltip('Casillero de Física'));
    await cuadros(tester, 8);
    expect(st.area, 'Física');
    await cuadros(tester, 8);
    expect(st.visibles.every((p) => p.area == 'Física'), isTrue);
    expect(st.visibles, isNotEmpty);
    final astro = st.visibles.first;
    await tester.tap(find.byTooltip('Favorita ${astro.nombre}'));
    await cuadros(tester, 4);
    final pref = await SharedPreferences.getInstance();
    expect(pref.getStringList(ExploraProfesionesScreen.claveFavoritas), contains(astro.nombre));
    // Detalle
    await tester.tap(find.text(astro.nombre).first);
    await cuadros(tester, 12);
    final d = tester.state<DetalleProfesionScreenState>(find.byType(DetalleProfesionScreen));
    await tester.ensureVisible(find.byTooltip('Herramienta ${astro.herramientas[1].$2}'));
    await tester.tap(find.byTooltip('Herramienta ${astro.herramientas[1].$2}'));
    await cuadros(tester, 4);
    expect(d.herramienta, 1);
    d.vivirDia();
    await cuadros(tester, 70, 100);
    expect(d.momento, astro.dia.length - 1);
    expect(d.viviendoDia, isFalse);
    final (_, _, correcta, _) = astro.reto;
    d.responder((correcta + 1) % 3);
    await tester.pump();
    expect(find.textContaining('Inténtalo otra vez'), findsOneWidget);
    d.responder(correcta);
    await tester.pump();
    expect(find.textContaining('Reto superado'), findsOneWidget);
    d.voltear();
    await cuadros(tester, 8);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Museo: salas, visita con sello y ¿Quién soy?', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: PersonasTransformanScreen()));
      await cuadros(tester, 12);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    final st = tester.state<PersonasTransformanScreenState>(find.byType(PersonasTransformanScreen));
    expect(st.vista, 'entrada');
    await tester.tap(find.byTooltip('Entrar al museo'));
    await cuadros(tester, 10);
    expect(st.vista, 'vestibulo');
    await tester.tap(find.byTooltip('Ir a la Sala Química'));
    await cuadros(tester, 10);
    expect(st.sala, 'Química');
    await tester.ensureVisible(find.byTooltip('Mario Molina'));
    await cuadros(tester, 4);
    await tester.tap(find.byTooltip('Mario Molina'));
    await cuadros(tester, 10);
    expect(find.byType(DetallePersonajeScreen), findsOneWidget);
    // Máquina del tiempo: 3 viajes y el reto para ganar el sello
    final d = tester.state<DetallePersonajeScreenState>(find.byType(DetallePersonajeScreen));
    expect(find.textContaining(d.actual.anio), findsWidgets);
    d.irAlReto();
    await cuadros(tester, 4);
    expect(d.enReto, isFalse, reason: 'El reto se abre hasta hacer los 3 viajes');
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byIcon(Icons.fast_forward_rounded));
      await cuadros(tester, 8);
    }
    expect(d.vistos, {0, 1, 2});
    await tester.tap(find.text('Ir al reto del sello'));
    await cuadros(tester, 4);
    final mala = d.datos.opciones[1];
    await tester.tap(find.text(mala));
    await cuadros(tester, 4);
    expect(d.ganado, isFalse);
    expect(find.textContaining('vuelve a intentarlo'), findsOneWidget);
    await tester.tap(find.text(d.datos.opciones.first));
    await cuadros(tester, 6);
    expect(find.textContaining('SELLO DE VISITANTE'), findsOneWidget);
    expect(find.textContaining('Puedes estudiar'), findsOneWidget);
    await cuadros(tester, 30, 100);
    final pref = await SharedPreferences.getInstance();
    expect(pref.getStringList('personas_visitadas'), contains('Mario Molina'));
    await tester.tap(find.byTooltip('Volver al museo'));
    await cuadros(tester, 10);
    expect(st.visitadas, contains('Mario Molina'));
    expect(find.text('VISITADO'), findsOneWidget);
    // ¿Quién soy?
    await tester.pumpWidget(const MaterialApp(home: QuienSoyScreen(semilla: 3)));
    await cuadros(tester, 8);
    final q = tester.state<QuienSoyScreenState>(find.byType(QuienSoyScreen));
    for (var i = 0; i < q.preguntas.length; i++) {
      q.elegir(q.preguntas[q.actual].correcta);
      await cuadros(tester, 3);
      q.siguiente();
      await cuadros(tester, 3);
    }
    expect(q.terminado, isTrue);
    expect(q.aciertos, q.preguntas.length);
    await cuadros(tester, 10);
    expect(find.textContaining('¡Acertaste'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Test de intereses y Mis descubrimientos funcionan con el nuevo fondo', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: TestInteresesScreen()));
      await cuadros(tester, 8);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(const MaterialApp(home: TestInteresesScreen()));
    await cuadros(tester, 8);
    for (var i = 0; i < preguntasIntereses.length; i++) {
      final texto = preguntasIntereses[i].respuestas.first.texto;
      await tester.ensureVisible(find.text(texto));
      await tester.tap(find.text(texto));
      await cuadros(tester, 4);
      final boton = find.text(i == preguntasIntereses.length - 1 ? 'Ver mis resultados' : 'Siguiente');
      await tester.ensureVisible(boton);
      await tester.tap(boton);
      await cuadros(tester, 8);
    }
    expect(find.byType(ResultadoInteresesScreen), findsOneWidget);
    expect(find.text('Ver profesiones para ti'), findsOneWidget);
    final guardado = jsonDecode((await SharedPreferences.getInstance()).getString('resultado_test_intereses')!) as Map;
    expect((guardado['estrellas'] as List).length, preguntasIntereses.length);
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: MisDescubrimientosScreen()));
      await cuadros(tester, 12);
      expect(tester.takeException(), isNull, reason: '$s');
    }
  });

  test('La banda del taller: aciertos, errores, caídas y fin del turno', () {
    final m = ModeloBanda(elegirProfesionesBanda({'Física'}, math.Random(1)));
    expect(m.profesionesJuego.length, 3);
    expect(m.profesionesJuego.map((p) => p.area).toSet().length, 3);
    expect(m.profesionesJuego.first.area, 'Física');
    m.empezar();
    for (var i = 0; i < 20 && m.herramientas.isEmpty; i++) {
      m.avanzar(0.05);
    }
    expect(m.herramientas, isNotEmpty);
    final h = m.herramientas.first;
    m.llevar(h, h.duena);
    expect(m.puntos, 10);
    expect(m.aciertos, 1);
    for (var i = 0; i < 200 && m.herramientas.isEmpty; i++) {
      m.avanzar(0.05);
    }
    final h2 = m.herramientas.first;
    final mala = [0, 1, 2].firstWhere((i) => !m.profesionesJuego[i].herramientas.any((x) => x.$2 == h2.nombre));
    m.llevar(h2, mala);
    expect(m.vidas, 2);
    // Las que nadie toma se caen al final de la banda.
    while (m.jugando) {
      m.avanzar(0.05);
    }
    expect(m.terminado, isTrue);
    expect(m.gano, isFalse);
    expect(m.vidas, 0);
  });

  testWidgets('La banda del taller: se ve en todos los tamaños y se puede jugar', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: JuegoBandaTallerScreen(paraTi: {'Química'})));
      await cuadros(tester, 6);
      expect(find.text('LA BANDA DEL TALLER'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    await tester.tap(find.byTooltip('¡Jugar!'));
    await cuadros(tester, 10);
    final st = tester.state<JuegoBandaTallerScreenState>(find.byType(JuegoBandaTallerScreen));
    expect(st.modelo.jugando, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Mis logros: el diploma se entrega al terminar las 3 paradas', (tester) async {
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(const MaterialApp(home: MisDescubrimientosScreen()));
    await cuadros(tester, 10);
    final st = tester.state<MisDescubrimientosScreenState>(find.byType(MisDescubrimientosScreen));
    expect(st.logros!.diplomaListo, isFalse);
    await tester.ensureVisible(find.byTooltip('Ver mi diploma'));
    await tester.pump();
    await tester.tap(find.byTooltip('Ver mi diploma'));
    await cuadros(tester, 6);
    expect(find.textContaining('Ya casi tienes tu diploma'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    SharedPreferences.setMockInitialValues({
      'resultado_test_intereses': jsonEncode({
        'resultados': [
          {'area': 'Física', 'puntos': 6},
          {'area': 'Biología', 'puntos': 4},
        ],
        'estrellas': ['Física', 'Biología', 'Física'],
      }),
      ExploraProfesionesScreen.claveFavoritas: ['Astrofísica', 'Ingeniería Forestal', 'Robótica'],
      'personas_visitadas': ['Marie Curie'],
    });
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: MisDescubrimientosScreen()));
      await cuadros(tester, 10);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    final st2 = tester.state<MisDescubrimientosScreenState>(find.byType(MisDescubrimientosScreen));
    expect(st2.logros!.diplomaListo, isTrue);
    expect(st2.logros!.profesionesDiploma.map((p) => p.nombre), ['Astrofísica', 'Ingeniería Forestal', 'Robótica']);
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(MaterialApp(home: DiplomaScreen(logros: st2.logros!, nombre: 'Ana Sofía', fecha: DateTime(2027, 1, 26))));
      await cuadros(tester, 6);
      expect(find.text('DIPLOMA ESTELAR'), findsOneWidget);
      expect(find.text('Ana Sofía'), findsOneWidget);
      expect(find.text('26-01-2027'), findsOneWidget);
      expect(find.byTooltip('Descargar'), findsOneWidget);
      expect(find.byTooltip('Imprimir'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: '$s');
    }
  });

  testWidgets('Última misión: el cuestionario final guarda las respuestas', (tester) async {
    for (final s in _tamanos) {
      pantalla(tester, s);
      await tester.pumpWidget(const MaterialApp(home: PostestScreen()));
      await cuadros(tester, 6);
      expect(tester.takeException(), isNull, reason: '$s');
    }
    final st = tester.state<PostestScreenState>(find.byType(PostestScreen));
    await st.siguiente();
    await tester.pump();
    for (var i = 0; i < preguntasSus.length + preguntasInteres.length; i++) {
      st.responder(4);
      await st.siguiente();
      await tester.pump();
    }
    st.elegirProfesion('Astrofísica');
    await st.siguiente();
    st.elegirGusto('Caminar por el museo');
    await st.siguiente();
    await cuadros(tester, 4);
    expect(find.text('¡Gracias por contarnos!'), findsOneWidget);
    final d = jsonDecode((await SharedPreferences.getInstance()).getString(clavePostest)!) as Map;
    expect((d['sus'] as List).length, 10);
    expect((d['interes'] as List).length, 5);
    expect(d['susPuntaje'], 50.0);
    expect(d['profesion'], 'Astrofísica');
    expect(d['gusto'], 'Caminar por el museo');
    expect(puntajeSus([5, 1, 5, 1, 5, 1, 5, 1, 5, 1]), 100);
  });
}
