# Museo 3D

Fuentes del museo que se recorre caminando en la parada «Personas que transforman».
La app carga `assets/museo3d/index.html`, que dibuja el museo con three.js.

## Cómo se vuelve a generar

1. **Modelo (Blender 4.x, con numpy):** `museo_blender.py` arma el museo y
   `museo_glb.py` lo exporta a `museo.glb` y `museo.json` (cuadros, salas y
   obstáculos para no atravesar paredes):

   ```bash
   blender -b -P museo_glb.py -- CARPETA_DE_SALIDA
   ```

   En `museo_blender.py`, `IMG` y `FONT` apuntan a los retratos
   (`assets/images/museo/`) y a las fuentes (`assets/fonts/`).

2. **Comprimir el modelo:**

   ```bash
   npx @gltf-transform/cli optimize museo.glb museo_opt.glb --compress meshopt --texture-compress webp --texture-size 512 --simplify false --join false --instance false --palette false
   ```

3. **Datos:** `assets/museo3d/museo_datos.js` define `window.MUSEO_INFO`
   (el contenido de `museo.json`) y `window.MUSEO_GLB` (`museo_opt.glb` en base64).

4. **Visor:** con `three@0.170.0` y `esbuild` instalados en esta carpeta:

   ```bash
   npx esbuild src/main.js --bundle --minify --format=iife --target=es2020 --legal-comments=none --outfile=../../assets/museo3d/museo3d.js
   cp src/index.html ../../assets/museo3d/
   ```
