import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:explora_ciencia/presentation/biology/tema1/progreso.dart';
import 'package:explora_ciencia/presentation/fisica/f4_cargas.dart';
import 'package:explora_ciencia/presentation/fisica/fis_tema4.dart';
import 'package:explora_ciencia/presentation/quimica/q4_manzana.dart';
import 'package:explora_ciencia/presentation/quimica/qui_tema4.dart';

import 'mundo_temas_util.dart';

void main() {
  setUpAll(fuentes);

  testWidgets('Física T4: cargas iguales se repelen y distintas se atraen', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(fisTema4, const CargasElectricas(actividad: 'f4_m1_cargas'), ProgresoJuego()));
    await cuadros(tester, 3);
    final st = tester.state<CargasElectricasState>(find.byType(CargasElectricas).last);
    expect(st.iguales, isTrue);
    st.acercar();
    await cuadros(tester, 30);
    expect(st.explicacion, contains('REPELEN'));
    st.cambiar(1);
    st.acercar();
    await cuadros(tester, 30);
    expect(st.explicacion, contains('ATRAEN'));
    expect(st.listo, isTrue);
  });

  testWidgets('Química T4: la manzana sin nada se oxida más que con limón o almíbar', (tester) async {
    pantalla(tester, const Size(844, 390));
    await tester.pumpWidget(lanzar(quiTema4, const LabManzanaOxidada(actividad: 'q4_m2_manzana'), ProgresoJuego()));
    await cuadros(tester, 3);
    final st = tester.state<LabManzanaOxidadaState>(find.byType(LabManzanaOxidada).last);
    for (var i = 0; i < 3; i++) {
      st.adelantar();
      await cuadros(tester, 30);
    }
    expect(st.listo, isTrue);
    expect(st.oxido(0), greaterThan(st.oxido(1)));
    expect(st.oxido(1), greaterThan(st.oxido(2)));
  });
}
