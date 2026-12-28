import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/componentes.dart';
import 'package:explora_ciencia/presentation/biology/temas/fabrica.dart';
import 'package:explora_ciencia/presentation/fisica/fisica_screen.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  testWidgets('Las tarjetas se abren en grande, se responde y se avanza a la siguiente', (tester) async {
    for (final s in const [Size(844, 390), Size(1280, 800)]) {
      pantalla(tester, s);
      final w = tarjetas(
        'tarj_prueba',
        seccion: 'Datos curiosos',
        titulo: 'Misterios magnéticos',
        color: Colors.orange,
        textoZati: 'Toca cada tarjeta.',
        grupos: const [
          GrupoTarjetas('¿Sabías que…?', Color(0xFFFF8F00), Icons.lightbulb_rounded, [
            TarjetaInfo(Icons.landscape_rounded, 'La magnetita', 'Es un imán natural que los griegos encontraron en Magnesia.'),
            TarjetaInfo(Icons.explore_rounded, 'La primera brújula', 'Los chinos inventaron la brújula hace más de 2 000 años.'),
            TarjetaInfo(Icons.train_rounded, 'Trenes que flotan', 'Los trenes maglev flotan sobre imanes.'),
            TarjetaInfo(Icons.whatshot_rounded, 'El calor', 'Si calientas mucho un imán, pierde su magnetismo.'),
          ]),
        ],
        mensajeFinal: '¡El magnetismo es sorprendente!',
      );
      await resolverCon(tester, temasFis[1]!, 'tarj_prueba', w, () async {
        final st = tester.state<PantallaTarjetasState>(find.byType(PantallaTarjetas));
        await tester.tap(find.text('La magnetita').first);
        await cuadros(tester, 6);
        expect(st.abierta, isNotNull);
        expect(find.textContaining('Magnesia'), findsOneWidget);
        expect(find.text('¿Ya lo sabías?'), findsOneWidget);
        // Responde todas: cada respuesta abre la siguiente sin ver
        for (var k = 0; k < 4; k++) {
          await tester.tap(find.textContaining(k.isEven ? '¡No lo sabía!' : '¡Ya lo sabía!'));
          await cuadros(tester, 6);
        }
        expect(st.vistas, 4);
        expect(st.abierta, isNull);
        expect(find.textContaining('4 de 4'), findsOneWidget);
        expect(find.textContaining('2 datos nuevos'), findsOneWidget);
      });
    }
  });
}
