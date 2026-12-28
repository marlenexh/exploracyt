import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/data/qui_topics.dart';
import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/quimica/q4_cocina.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema4.dart';

import 'mundo_temas_util.dart';

void correr(ModeloCocinaComunitaria m, double segundos) {
  for (var t = 0.0; t < segundos; t += 0.05) {
    m.avanzar(0.05);
    final e = m.evento;
    if (e != null) m.responder(e.opciones.first);
  }
}

Ingrediente buscar(ModeloCocinaComunitaria m, String id) => m.items.firstWhere((i) => i.tipo.id == id && !i.echado && !i.deshidratado,
    orElse: () => throw StateError(
        "falta $id en turno ${m.turno}: ${m.items.map((i) => "${i.tipo.id}@${i.lugar}${i.echado ? "X" : ""}${i.deshidratado ? "D" : ""}").join(" ")}"));

/// Guarda cada ingrediente que quedó en la mesa donde se conserva.
void guardar(ModeloCocinaComunitaria m) {
  for (final i in m.items.toList()) {
    if (i.echado) {
      m.mover(i, 'basura');
      continue;
    }
    if (i.lugar != 'mesa') continue;
    final destinos = i.tipo.perecedero
        ? ['refri', 'congelador']
        : (i.tipo.seco ? ['alacena'] : (i.tipo.id == 'platano' ? ['deshidratador', 'refri', 'alacena'] : ['refri', 'alacena']));
    for (final d in destinos) {
      if (i.lugar == 'mesa') m.mover(i, d);
    }
  }
}

/// Juega el turno actual sin errores.
void jugarTurno(ModeloCocinaComunitaria m) {
  final turno = m.turno;
  for (var k = 0; k < 2; k++) {
    final o = m.ollas[k];
    for (final id in [...o.faltan]) {
      final i = buscar(m, id);
      if (i.tipo.lavar) m.mover(i, 'tabla');
      m.mover(i, 'olla$k');
    }
    expect(o.completa, isTrue, reason: o.receta!.nombre);
    m.elegirMetodo(k, o.receta!.metodo);
  }
  while (m.ollas.any((o) => o.cocinando && o.coccion < 0.9)) {
    correr(m, 0.5);
  }
  for (var k = 0; k < 2; k++) {
    if (!m.ollas[k].servida) m.servir(k);
  }
  expect(m.ollas.every((o) => o.servida), isTrue);
  guardar(m);
  m.siguienteTurno();
  while (m.turno == turno && !m.terminado) {
    correr(m, 0.5);
  }
}

void main() {
  setUpAll(fuentes);

  test('Integradora: estructura', () {
    expect(quiTema4.misiones.map((m) => m.subtitulo), quiTopics[4]!.missions);
    final i = quiTema4.misiones[2];
    expect(i.subtitulo, 'La cocina comunitaria');
    expect(i.intro, startsWith('¡Explorador! Hoy prepararemos una deliciosa comida para nuestra comunidad.'));
    expect(i.pasos.map((p) => p.id), ['q4_int_juego', 'q4_m3_video', 'q4_int_quiz']);
  });

  test('Cocina: reglas de preparación, cocción y almacenamiento', () {
    final m = ModeloCocinaComunitaria()..empezar();
    expect(m.turnoActual.nombre, 'Desayuno');
    final pollo = buscar(m, 'pollo');
    // Lo que no lleva la receta no entra a la olla
    m.mover(pollo, 'olla0');
    expect(m.ollas[0].dentro, isEmpty);
    // El jitomate se lava antes de usarse
    final jit = buscar(m, 'jitomate');
    m.mover(jit, 'olla0');
    expect(m.aviso, contains('lava'));
    m.mover(jit, 'tabla');
    m.mover(jit, 'olla0');
    expect(m.ollas[0].dentro, [jit]);
    // El deshidratador no es para el pollo; el refri sí
    m.mover(pollo, 'deshidratador');
    expect(pollo.lugar, 'mesa');
    m.mover(pollo, 'refri');
    expect(pollo.lugar, 'refri');
    // Tirar algo bueno es desperdicio
    m.mover(buscar(m, 'pan'), 'basura');
    expect(m.desperdicio, 1);
    // Método equivocado y servir crudo cuentan como errores
    m.mover(buscar(m, 'huevo'), 'olla0');
    m.mover(buscar(m, 'huevo'), 'olla0');
    m.elegirMetodo(0, 'Hervir');
    expect(m.errores, 1);
    m.elegirMetodo(0, 'Freír');
    expect(m.ollas[0].cocinando, isTrue);
    m.servir(0);
    expect(m.errores, 2);
    // Si se deja en el fuego, se quema y se reponen los ingredientes comprando
    correr(m, 18);
    expect(m.ollas[0].dentro, isEmpty);
    expect(m.gastos, greaterThan(0));
  });

  test('Cocina: lo perecedero se echa a perder fuera del frío', () {
    final m = ModeloCocinaComunitaria()..empezar();
    final pescado = buscar(m, 'pescado');
    final pollo = buscar(m, 'pollo');
    m.mover(pollo, 'refri');
    for (var k = 0; k < 520; k++) {
      m.avanzar(0.05);
    }
    expect(pescado.frescura, lessThan(pollo.frescura));
    // Se fue la luz: respondemos mal y el refri deja de enfriar
    expect(m.evento?.id, 'luz');
    m.responder(m.evento!.opciones.last);
    expect(m.refriFalla, greaterThan(0));
    correr(m, 120);
    expect(pescado.echado, isTrue);
    expect(m.desperdicio, greaterThan(0));
    // Lo echado a perder no se guarda: solo a la basura
    m.mover(pescado, 'congelador');
    expect(pescado.lugar, isNot('congelador'));
    m.mover(pescado, 'basura');
    expect(m.items.contains(pescado), isFalse);
  });

  test('Cocina: partida completa de dos días guardando bien todo', () {
    final m = ModeloCocinaComunitaria()..empezar();
    guardar(m);
    while (!m.terminado) {
      jugarTurno(m);
      if (!m.terminado) guardar(m);
    }
    expect(m.servidos, turnosCocina.length * 2);
    expect(m.buenas, eventosCocina.length);
    expect(m.salud, 10);
    expect(m.estrellas, 3, reason: m.marcador);
    expect(m.tiempo, greaterThan(60));
  });

  test('Cocina: lo que se queda en la mesa se echa a perder en la noche', () {
    final m = ModeloCocinaComunitaria()..empezar();
    guardar(m);
    jugarTurno(m);
    jugarTurno(m);
    expect(m.turnoActual.nombre, 'Cena');
    final leche = Ingrediente(tiposIngrediente['leche']!, 999);
    m.items.add(leche);
    final antes = m.desperdicio;
    jugarTurno(m);
    // guardar() la puso en el refri: amanece bien
    expect(leche.echado, isFalse);
    expect(m.turnoActual.dia, 2);
    expect(m.aviso, contains('buen estado'));
    expect(m.desperdicio, antes);
  });

  test('Cocina: sin guardar, la noche echa a perder lo perecedero', () {
    final m = ModeloCocinaComunitaria()..empezar();
    guardar(m);
    jugarTurno(m);
    jugarTurno(m);
    final leche = Ingrediente(tiposIngrediente['leche']!, 999);
    m.items.add(leche);
    // Servimos la cena sin guardar la leche
    for (var k = 0; k < 2; k++) {
      final o = m.ollas[k];
      for (final id in [...o.faltan]) {
        m.mover(buscar(m, id), 'olla$k');
      }
      m.elegirMetodo(k, o.receta!.metodo);
    }
    correr(m, 12);
    for (var k = 0; k < 2; k++) {
      m.servir(k);
    }
    m.siguienteTurno();
    correr(m, 1);
    expect(leche.echado, isTrue);
    expect(m.aviso, contains('se echó a perder'));
  });

  testWidgets('Cocina: pantalla con acontecimientos', (tester) async {
    pantalla(tester, const Size(1280, 800));
    await tester.pumpWidget(lanzar(quiTema4, juegoCocinaComunitaria('q4_int_juego'), ProgresoJuego()));
    await cuadros(tester, 3);
    await tester.tap(find.text('¡Jugar!'));
    await cuadros(tester, 5);
    await cuadros(tester, 20);
    expect(find.textContaining('Platillos'), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
