// Generado a partir de las vistas del museo hechas en Blender.
// Cada zona está en fracciones de la imagen (0 = izquierda/arriba, 1 = derecha/abajo).

/// Zona de una vista del museo que se puede tocar.
class ZonaMuseo {
  const ZonaMuseo(this.id, this.l, this.t, this.r, this.b);

  /// 'entrar', 'siguiente', 'fin', 'sala:0', 'mapa:k' o 'p:archivo' (un retrato).
  final String id;
  final double l, t, r, b;
}

const vistasMuseo = <String, List<ZonaMuseo>>{
  'entrada': [
    ZonaMuseo('entrar', 0.4375, 0.3997, 0.5625, 0.7137),
  ],
  'vestibulo': [
    ZonaMuseo('mapa:0', 0.5491, 0.3953, 0.585, 0.4874),
    ZonaMuseo('mapa:1', 0.588, 0.3958, 0.6236, 0.4875),
    ZonaMuseo('mapa:2', 0.6266, 0.3963, 0.6619, 0.4876),
    ZonaMuseo('mapa:3', 0.6648, 0.3968, 0.6999, 0.4877),
    ZonaMuseo('mapa:4', 0.7027, 0.3973, 0.7375, 0.4878),
    ZonaMuseo('sala:0', 0.382, 0.3438, 0.5227, 0.7198),
  ],
  'sala0': [
    ZonaMuseo('siguiente', 0.449, 0.3773, 0.551, 0.6461),
    ZonaMuseo('p:aristoteles', 0.026, 0.2149, 0.1681, 0.6374),
    ZonaMuseo('p:charles_darwin', 0.195, 0.3035, 0.2609, 0.5766),
    ZonaMuseo('p:gregor_mendel', 0.3153, 0.3437, 0.402, 0.5487),
    ZonaMuseo('p:louis_pasteur', 0.598, 0.3437, 0.6847, 0.5487),
    ZonaMuseo('p:alexander_fleming', 0.7391, 0.3035, 0.805, 0.5766),
    ZonaMuseo('p:rosalind_franklin', 0.8319, 0.2149, 0.974, 0.6374),
  ],
  'sala1': [
    ZonaMuseo('siguiente', 0.449, 0.3773, 0.551, 0.6461),
    ZonaMuseo('p:robert_boyle', 0.026, 0.2149, 0.1681, 0.6374),
    ZonaMuseo('p:antoine_lavoisier', 0.195, 0.3035, 0.2609, 0.5766),
    ZonaMuseo('p:dmitri_mendeleyev', 0.3153, 0.3437, 0.402, 0.5487),
    ZonaMuseo('p:marie_curie', 0.598, 0.3437, 0.6847, 0.5487),
    ZonaMuseo('p:linus_pauling', 0.7391, 0.3035, 0.805, 0.5766),
    ZonaMuseo('p:mario_molina', 0.8319, 0.2149, 0.974, 0.6374),
  ],
  'sala2': [
    ZonaMuseo('siguiente', 0.449, 0.3773, 0.551, 0.6461),
    ZonaMuseo('p:galileo_galilei', 0.026, 0.2149, 0.1681, 0.6374),
    ZonaMuseo('p:isaac_newton', 0.195, 0.3035, 0.2609, 0.5766),
    ZonaMuseo('p:michael_faraday', 0.3153, 0.3437, 0.402, 0.5487),
    ZonaMuseo('p:nikola_tesla', 0.598, 0.3437, 0.6847, 0.5487),
    ZonaMuseo('p:albert_einstein', 0.7391, 0.3035, 0.805, 0.5766),
    ZonaMuseo('p:niels_bohr', 0.8319, 0.2149, 0.974, 0.6374),
  ],
  'sala3': [
    ZonaMuseo('siguiente', 0.449, 0.3773, 0.551, 0.6461),
    ZonaMuseo('p:daniel_gabriel_fahrenheit', 0.026, 0.2149, 0.1681, 0.6374),
    ZonaMuseo('p:andre_marie_ampere', 0.195, 0.3035, 0.2609, 0.5766),
    ZonaMuseo('p:georg_simon_ohm', 0.3153, 0.3437, 0.402, 0.5487),
    ZonaMuseo('p:thomas_a_edison', 0.598, 0.3437, 0.6847, 0.5487),
    ZonaMuseo('p:john_ambrose_fleming', 0.7391, 0.3035, 0.805, 0.5766),
    ZonaMuseo('p:jack_s_kilby', 0.8319, 0.2149, 0.974, 0.6374),
  ],
  'sala4': [
    ZonaMuseo('fin', 0.4506, 0.3797, 0.5494, 0.4728),
    ZonaMuseo('p:charles_babbage', 0.026, 0.2149, 0.1681, 0.6374),
    ZonaMuseo('p:ada_lovelace', 0.195, 0.3035, 0.2609, 0.5766),
    ZonaMuseo('p:grace_hopper', 0.3153, 0.3437, 0.402, 0.5487),
    ZonaMuseo('p:alan_turing', 0.598, 0.3437, 0.6847, 0.5487),
    ZonaMuseo('p:john_mccarthy', 0.7391, 0.3035, 0.805, 0.5766),
    ZonaMuseo('p:tim_berners_lee', 0.8319, 0.2149, 0.974, 0.6374),
  ],
};
