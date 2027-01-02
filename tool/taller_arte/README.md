# Dibujos de las profesiones del taller

Genera, para cada una de las 30 profesiones, las 4 viñetas de «Un día en su trabajo»,
el fondo de «Equipa a Zati» y a Zati con su atuendo propio.

- `spec.py`: qué lugar, objetos y atuendo lleva cada profesión.
- `props.py` y `fondos.py`: los objetos y lugares dibujados en SVG.

```bash
python3 render.py /ruta/salida     # escribe los SVG y lista.json
node shot.js /ruta/salida          # los convierte a PNG con Playwright
```

Después se convierten a WebP (viñetas 480×480, fondos 1200×675, Zati 340×505)
y se copian a `assets/images/taller/prof/`.
