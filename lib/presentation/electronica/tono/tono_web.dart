import 'package:web/web.dart' as web;

import '../../../main.dart' show store;

web.AudioContext? _ctx;

/// Hace sonar un tono como un zumbador (onda cuadrada suave).
void sonarTono(double frecuencia, {int ms = 300}) {
  if (!store.sonido) return;
  try {
    final ctx = _ctx ??= web.AudioContext();
    if (ctx.state == 'suspended') ctx.resume();
    final osc = ctx.createOscillator();
    final vol = ctx.createGain();
    osc.type = 'square';
    osc.frequency.value = frecuencia;
    final t = ctx.currentTime;
    final fin = t + ms / 1000;
    vol.gain.setValueAtTime(0.0001, t);
    vol.gain.exponentialRampToValueAtTime(0.08, t + 0.015);
    vol.gain.setValueAtTime(0.08, fin - 0.04);
    vol.gain.exponentialRampToValueAtTime(0.0001, fin);
    osc.connect(vol);
    vol.connect(ctx.destination);
    osc.start(t);
    osc.stop(fin + 0.02);
  } catch (_) {}
}
