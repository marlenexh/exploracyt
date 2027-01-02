import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/vocacion/arte_profesion.dart';
import 'package:explora_ciencia/presentation/vocacion/profesiones_datos.dart';

void main() {
  test('cada profesión del taller tiene sus propios dibujos, sin repetirse', () {
    final carpetas = <String>{};
    final atuendos = <String>{};
    for (final p in profesiones) {
      final a = arteDe(p.nombre);
      expect(a, isNotNull, reason: 'sin dibujos: ${p.nombre}');
      expect(carpetas.add(a!.carpeta), isTrue, reason: 'carpeta repetida: ${a.carpeta}');
      expect(atuendos.add(a.uniforme), isTrue, reason: 'atuendo repetido: ${a.uniforme}');
      for (final f in [a.fondo, a.zati, for (var i = 0; i < 4; i++) a.vineta(i)]) {
        expect(File(f).existsSync(), isTrue, reason: 'falta $f');
      }
    }
    expect(carpetas.length, arteProfesiones.length);
  });
}
