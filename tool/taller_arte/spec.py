# Por profesión: fondo de "Equipa a Zati", 4 viñetas y atuendo de Zati.
# Viñeta: (lugar, {params}, [(objeto, (args), x, y, escala)])
S = {}
def P(nombre, slug, equipa, v, atuendo): S[nombre] = dict(slug=slug, equipa=equipa, v=v, atuendo=atuendo)

P('Biología', 'biologia', ('bosque', {}, [('mariposa', (), 1150, 120, 1.0), ('lupa', (), 1180, 70, 2.8)]), [
  ('bosque', {}, [('camara_trampa', (), 330, 250, 2.6)]),
  ('bosque', {'dia': False}, [('mariposa', (), 300, 120, 1.6), ('mariposa', ('#7e57c2', '#4fc3f7'), 470, 230, 1.2), ('bitacora', (), 420, 430, 1.6)]),
  ('lab', {'pared': '#e8f5e9', 'azulejo': '#c8e6c9'}, [('micro', (), 330, 250, 2.4), ('arbol', ('#66bb6a',), 520, 330, 0.9)]),
  ('oficina', {'pared': '#f1f8e9'}, [('laptop', ('grafica',), 300, 320, 2.0), ('arbol_pino', (), 520, 250, 1.1)])],
  dict(base='campo', color='#2e7d32', sombrero='explorador', item='lupa', nombre='sombrero de explorador y lupa'))
P('Ingeniería Biomédica', 'biomedica', ('hospital', {'pared': '#e1f5fe'}, [('monitor_cardiaco', (), 1180, 70, 2.8)]), [
  ('hospital', {}, [('monitor_cardiaco', (), 320, 240, 2.5)]),
  ('taller', {'pared': '#e0f7fa'}, [('impresora3d', (), 320, 250, 2.5)]),
  ('hospital', {'pared': '#ede7f6'}, [('protesis', (), 360, 220, 2.5), ('estetoscopio', (), 500, 380, 1.1)]),
  ('oficina', {'pared': '#e0f2f1'}, [('pc', ('planos',), 300, 250, 2.4)])],
  dict(base='medica', color='#0097a7', sombrero=None, item='protesis', nombre='bata médica con una prótesis'))
P('Ingeniería Forestal', 'forestal', ('sierra', {}, [('arbol_pino', (), 1180, 70, 2.8)]), [
  ('sierra', {}, [('arbol_pino', ('#1b5e20',), 300, 200, 2.0), ('arbol_pino', (), 460, 260, 1.5)]),
  ('bosque', {}, [('tronco_cinta', (), 360, 200, 2.6)]),
  ('comunidad', {}, [('plantula', (), 300, 330, 1.6), ('personas', (3,), 420, 330, 2.0)]),
  ('oficina', {'pared': '#efebe9'}, [('mapa', (), 300, 240, 2.8)])],
  dict(base='campo', color='#558b2f', sombrero='casco_verde', item='plantula', nombre='casco forestal y un arbolito'))
P('Microbiología e Inmunología', 'microbiologia', ('lab', {'pared': '#fce4ec', 'azulejo': '#f8bbd0'}, [('petri', (), 1180, 70, 2.8)]), [
  ('lab', {'pared': '#fce4ec', 'azulejo': '#f8bbd0'}, [('guantes', ('#4fc3f7',), 330, 260, 2.2), ('lupa', (), 520, 250, 1.0)]),
  ('lab', {'pared': '#f3e5f5', 'azulejo': '#e1bee7'}, [('petri', (), 320, 330, 2.8)]),
  ('lab', {'pared': '#fce4ec', 'azulejo': '#f8bbd0'}, [('micro', ('#fafafa',), 300, 240, 2.2), ('bacterias', (), 480, 120, 1.4)]),
  ('lab', {'pared': '#e8eaf6', 'azulejo': '#c5cae9'}, [('jarabe', (), 320, 270, 1.8), ('virus', (), 480, 160, 1.3)])],
  dict(base='bata', color='#d81b60', sombrero='cofia', item='petri', nombre='bata, cofia y placa de Petri'))
P('Ciencias Ambientales', 'ambientales', ('rio', {}, [('frasco_agua', (), 1180, 70, 2.8)]), [
  ('rio', {}, [('frasco_agua', (), 380, 260, 2.2)]),
  ('lab', {'pared': '#e0f7fa', 'azulejo': '#b2ebf2'}, [('frasco_agua', (), 300, 280, 1.8), ('matraz', ('#4fc3f7',), 460, 280, 1.7)]),
  ('aula', {}, [('contenedores', (), 300, 380, 2.2)]),
  ('oficina', {'pared': '#e0f2f1'}, [('pc', ('grafica',), 300, 250, 2.4), ('reciclaje', (), 520, 120, 1.0)])],
  dict(base='campo', color='#00897b', sombrero='gorra_verde', item='frasco_agua', nombre='chaleco de campo y frasco de muestras'))
P('Química', 'quimica', ('lab', {'pared': '#ede7f6', 'azulejo': '#d1c4e9'}, [('tubos', (), 1180, 70, 2.8)]), [
  ('lab', {'pared': '#ede7f6', 'azulejo': '#d1c4e9'}, [('guantes', ('#fff59d',), 340, 280, 2.0), ('matraz', ('#ab47bc',), 520, 300, 1.3)]),
  ('lab', {'pared': '#f3e5f5', 'azulejo': '#e1bee7'}, [('matraz', ('#e91e63',), 280, 250, 2.0), ('matraz', ('#2196f3',), 450, 250, 2.0)]),
  ('lab', {'pared': '#ede7f6', 'azulejo': '#d1c4e9'}, [('balanza', (), 320, 300, 2.6)]),
  ('lab', {'pared': '#fff8e1', 'azulejo': '#ffecb3'}, [('bitacora', (), 310, 320, 2.4), ('tubos', (), 440, 180, 1.4)])],
  dict(base='bata', color='#7b1fa2', sombrero='lentes', item='matraz', nombre='bata, lentes de seguridad y un matraz'))
P('Ingeniería Química', 'ing_quimica', ('fabrica', {'pared': '#e0e0e0'}, [('tanque', ('#ffb74d',), 1180, 70, 2.8)]), [
  ('fabrica', {}, [('tanque', ('#ffb74d',), 290, 230, 2.2), ('tanque', ('#81c784',), 460, 250, 1.8)]),
  ('fabrica', {'pared': '#ffe0b2'}, [('reactor', (), 330, 220, 2.6)]),
  ('lab', {'pared': '#fff3e0', 'azulejo': '#ffe0b2'}, [('matraz', ('#ff7043',), 300, 280, 1.8), ('lupa', (), 460, 280, 1.6)]),
  ('fabrica', {'pared': '#e0f7fa'}, [('reciclaje', (), 340, 250, 2.4)])],
  dict(base='casco', color='#ef6c00', sombrero='casco_naranja', item='reactor', nombre='casco naranja y un reactor de control'))
P('Química de alimentos', 'quimica_alimentos', ('cocina_ind', {}, [('frasco_mermelada', (), 1180, 70, 2.8)]), [
  ('cocina_ind', {}, [('frasco_mermelada', (), 330, 250, 2.4)]),
  ('cocina_ind', {}, [('mermelada_olla', (), 300, 300, 2.2), ('termometro', (), 500, 180, 1.4)]),
  ('lab', {'pared': '#fff8e1', 'azulejo': '#ffecb3'}, [('micro', (), 300, 250, 2.2), ('petri', ('#ff8a65',), 470, 380, 1.3)]),
  ('cocina_ind', {}, [('etiqueta', (), 340, 190, 2.8)])],
  dict(base='bata', color='#f57c00', sombrero='redecilla', item='frasco_mermelada', nombre='bata, redecilla y frasco de mermelada'))
P('Química farmacéutica', 'farmaceutica', ('farmacia', {}, [('pastillas', (), 1180, 70, 2.8)]), [
  ('farmacia', {}, [('guantes', ('#e1f5fe',), 330, 280, 2.2)]),
  ('lab', {'pared': '#e8f5e9', 'azulejo': '#c8e6c9'}, [('jarabe', (), 300, 250, 2.2), ('matraz', ('#8d4e1e',), 470, 280, 1.5)]),
  ('lab', {'pared': '#e3f2fd', 'azulejo': '#bbdefb'}, [('micro', (), 330, 250, 2.3)]),
  ('farmacia', {}, [('pastillas', (), 300, 250, 2.4), ('personas', (1, ('#8e24aa',)), 480, 280, 1.6)])],
  dict(base='bata', color='#43a047', sombrero='mascarilla', item='jarabe', nombre='bata, cubrebocas y un jarabe'))
P('Química Industrial', 'quimica_industrial', ('fabrica', {'pared': '#fff9c4'}, [('jabones', (), 1180, 70, 2.8)]), [
  ('fabrica', {'pared': '#fff9c4'}, [('casco_obj', (), 300, 270, 1.6), ('guantes', ('#ffca28',), 470, 280, 1.5)]),
  ('fabrica', {'pared': '#fce4ec'}, [('jabones', (), 320, 300, 2.5)]),
  ('fabrica', {'pared': '#e0e0e0'}, [('termometro', (), 300, 250, 2.0), ('tanque', (), 440, 260, 1.8)]),
  ('fabrica', {'pared': '#e0f2f1'}, [('reciclaje', (), 300, 240, 2.0), ('tanque', ('#4fc3f7',), 480, 290, 1.4)])],
  dict(base='casco', color='#c0ca33', sombrero='casco_blanco', item='jabones', nombre='casco blanco y jabones'))
P('Física', 'fisica', ('universidad', {}, [('atomo', (), 1180, 70, 2.8)]), [
  ('lab', {'pared': '#e3f2fd', 'azulejo': '#bbdefb'}, [('iman', (), 330, 260, 2.4)]),
  ('lab', {'pared': '#263238', 'azulejo': '#37474f'}, [('laser', (), 280, 260, 3.2)]),
  ('aula', {'pared': '#e3f2fd'}, [('pizarron', ('v = d / t',), 300, 250, 2.8)]),
  ('observatorio', {}, [('telescopio', (), 320, 280, 2.4)])],
  dict(base='bata', color='#1e88e5', sombrero=None, item='iman', nombre='bata azul y un imán'))
P('Astrofísica', 'astrofisica', ('observatorio', {}, [('galaxia', (), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#1a237e'}, [('pc', ('simulacion',), 300, 250, 2.4), ('estrellas_mapa', (), 480, 80, 1.2)]),
  ('observatorio', {'atardecer': True}, [('telescopio', (), 320, 280, 2.4)]),
  ('espacio', {}, [('galaxia', (), 310, 120, 3.0)]),
  ('observatorio', {}, [('bitacora', (), 310, 360, 2.0), ('estrellas_mapa', (), 350, 90, 2.2)])],
  dict(base='espacial', color='#3949ab', sombrero=None, item='telescopio', nombre='chamarra de astronomía y un telescopio'))
P('Física Cuántica', 'cuantica', ('lab', {'pared': '#1a1a2e', 'azulejo': '#25254a', 'frascos': ('#7c4dff', '#18ffff', '#ff4081', '#b388ff')}, [('atomo', (), 1180, 70, 2.8)]), [
  ('aula', {'pared': '#ede7f6'}, [('pizarron', ('ψ = a|0⟩ + b|1⟩',), 300, 250, 2.8)]),
  ('lab', {'pared': '#1a1a2e', 'azulejo': '#25254a'}, [('laser', ('#00e5ff',), 280, 270, 3.2)]),
  ('lab', {'pared': '#e1f5fe', 'azulejo': '#b3e5fc'}, [('criostato', (), 330, 220, 2.6)]),
  ('oficina', {'pared': '#e8eaf6'}, [('laptop', ('red',), 280, 320, 2.0), ('atomo', (), 480, 130, 1.3)])],
  dict(base='bata', color='#5e35b1', sombrero='lentes', item='atomo', nombre='bata morada, lentes y un átomo'))
P('Nanotecnología', 'nano', ('cuarto_limpio', {}, [('capas', (), 1180, 70, 2.8)]), [
  ('cuarto_limpio', {}, [('personas', (1, ('#fafafa',)), 360, 260, 2.6)]),
  ('cuarto_limpio', {}, [('pc', ('nano',), 300, 250, 2.4)]),
  ('cuarto_limpio', {}, [('capas', (), 320, 250, 2.6)]),
  ('oficina', {'pared': '#e0f2f1'}, [('laptop', ('nano',), 290, 320, 2.0), ('lupa', (), 480, 150, 1.2)])],
  dict(base='limpio', color='#00acc1', sombrero='capucha', item='capas', nombre='traje de cuarto limpio'))
P('Ingeniería Aeroespacial', 'aeroespacial', ('tunel', {}, [('cohete', (), 1180, 70, 2.8)]), [
  ('tunel', {}, [('ala', (), 250, 220, 3.6)]),
  ('oficina', {'pared': '#e3f2fd'}, [('pc', ('simulacion',), 300, 250, 2.4), ('cohete', (), 520, 160, 1.2)]),
  ('fabrica', {'pared': '#eceff1'}, [('satelite', (), 300, 220, 3.0)]),
  ('espacio', {}, [('satelite', (), 360, 110, 2.2), ('antena', (), 470, 330, 1.3)])],
  dict(base='espacial', color='#546e7a', sombrero=None, item='cohete', nombre='traje espacial y un cohete'))
P('Ingeniería Electrónica', 'electronica', ('taller', {'pared': '#e8f5e9'}, [('protoboard', (), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#e8f5e9'}, [('pc', ('circuito',), 300, 250, 2.4)]),
  ('taller', {'pared': '#fffde7'}, [('protoboard', ('#757575',), 280, 300, 3.0)]),
  ('taller', {'pared': '#e0f2f1'}, [('multimetro', (), 330, 230, 2.6)]),
  ('taller', {'pared': '#fff3e0'}, [('protoboard', ('#ff1744',), 280, 300, 3.0), ('confeti', (), 260, 60, 3.4)])],
  dict(base='tecnologia', color='#ff8f00', sombrero='lupa_cabeza', item='multimetro', nombre='lentes de aumento y un multímetro'))
P('Ingeniería Eléctrica', 'electrica', ('comunidad', {}, [('panel_solar', (), 1180, 70, 2.8)]), [
  ('taller', {'pared': '#fff8e1'}, [('casco_obj', ('#ffca28',), 300, 260, 1.6), ('guantes', ('#ff7043',), 470, 270, 1.6)]),
  ('fabrica', {'pared': '#fff9c4'}, [('multimetro', (), 300, 250, 2.0), ('foco_led', (), 470, 160, 1.5)]),
  ('universidad', {}, [('panel_solar', (), 300, 240, 3.0)]),
  ('oficina', {'pared': '#fffde7'}, [('pc', ('planos',), 300, 250, 2.4), ('casa', (), 520, 340, 1.0)])],
  dict(base='casco', color='#fbc02d', sombrero='casco_amarillo', item='foco_led', nombre='casco, guantes aislantes y un foco'))
P('Ingeniería Mecatrónica', 'mecatronica', ('fabrica', {'pared': '#e8eaf6'}, [('engranes', (), 1180, 70, 2.8)]), [
  ('taller', {'pared': '#e8eaf6'}, [('robot_brazo', ('#5c6bc0',), 300, 220, 3.0)]),
  ('taller', {'pared': '#eceff1'}, [('sensor', (), 320, 240, 2.0), ('engranes', (), 470, 280, 1.5)]),
  ('oficina', {'pared': '#e8eaf6'}, [('laptop', ('codigo',), 280, 320, 2.0), ('robot_brazo', ('#5c6bc0',), 470, 250, 1.4)]),
  ('fabrica', {'pared': '#e8eaf6'}, [('robot_brazo', ('#5c6bc0',), 300, 220, 2.4), ('jabones', (), 480, 390, 1.0)])],
  dict(base='casco', color='#3949ab', sombrero='casco_azul', item='engranes', nombre='casco azul y engranes'))
P('Robótica', 'robotica', ('taller', {'pared': '#fce4ec'}, [('robot_brazo', ('#e91e63',), 1180, 70, 2.8)]), [
  ('taller', {'pared': '#fce4ec'}, [('robot_brazo', ('#e91e63',), 300, 220, 3.0)]),
  ('taller', {'pared': '#f3e5f5'}, [('sensor', (), 320, 240, 2.0), ('lupa', (), 480, 260, 1.2)]),
  ('oficina', {'pared': '#fce4ec'}, [('pc', ('codigo',), 300, 250, 2.4)]),
  ('aula', {'pared': '#fce4ec'}, [('pista', (), 280, 280, 3.2)])],
  dict(base='tecnologia', color='#e91e63', sombrero='gorra_rosa', item='robot_brazo', nombre='gorra y un brazo robótico'))
P('Ingeniería en Telecomunicaciones', 'telecom', ('comunidad', {}, [('antena', (), 1180, 70, 2.8)]), [
  ('comunidad', {}, [('antena', (), 330, 120, 3.2)]),
  ('comunidad', {}, [('celular', ('clima',), 300, 220, 2.6), ('antena', (), 490, 200, 1.4)]),
  ('taller', {'pared': '#e0f2f1'}, [('fibra', (), 290, 250, 2.8)]),
  ('comunidad', {}, [('laptop', ('red',), 270, 330, 1.8), ('personas', (2,), 440, 330, 1.8)])],
  dict(base='casco', color='#00897b', sombrero='casco_verde_claro', item='antena', nombre='arnés, casco y una antena'))
P('Inteligencia artificial', 'ia', ('oficina', {'pared': '#fce4ec'}, [('pc', ('red',), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#f3e5f5'}, [('pc', ('tabla',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#fce4ec'}, [('laptop', ('personaje',), 280, 320, 2.0), ('lupa', (), 480, 200, 1.2)]),
  ('servidores', {}, [('pc', ('red',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#ede7f6'}, [('celular', ('personaje',), 300, 200, 2.6), ('confeti', (), 300, 50, 3.0)])],
  dict(base='tecnologia', color='#ad1457', sombrero='audifonos', item='celular', nombre='audífonos y un celular con IA'))
P('Ciencia de datos', 'datos', ('oficina', {'pared': '#e3f2fd'}, [('pc', ('grafica',), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#e1f5fe'}, [('pc', ('clima',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#e3f2fd'}, [('laptop', ('tabla',), 280, 320, 2.0), ('lupa', (), 470, 190, 1.3)]),
  ('oficina', {'pared': '#e8f5e9'}, [('pc', ('grafica',), 300, 250, 2.4)]),
  ('aula', {'pared': '#e3f2fd'}, [('pizarron', ('Patrones ↑', False), 280, 220, 2.6), ('personas', (3,), 360, 390, 1.4)])],
  dict(base='tecnologia', color='#1565c0', sombrero='gafete', item='laptop', nombre='gafete y una laptop con gráficas'))
P('Ingeniería en Sistemas Inteligentes', 'sistemas_inteligentes', ('invernadero', {}, [('sensor', (), 1180, 70, 2.8)]), [
  ('invernadero', {}, [('sensor', (), 340, 240, 2.4)]),
  ('invernadero', {}, [('laptop', ('humedad',), 280, 320, 2.0), ('aspersor', (), 470, 240, 1.5)]),
  ('oficina', {'pared': '#f1f8e9'}, [('pc', ('red',), 300, 250, 2.4), ('plantula', (), 520, 360, 0.9)]),
  ('invernadero', {}, [('aspersor', (), 320, 220, 2.4), ('plantula', (), 470, 360, 1.3)])],
  dict(base='campo', color='#7cb342', sombrero='gorra_verde_claro', item='sensor', nombre='chaleco y un sensor de humedad'))
P('Computación Biomédica', 'comp_biomedica', ('hospital', {'pared': '#e8eaf6'}, [('pc', ('adn',), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#e8eaf6'}, [('pc', ('adn',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#ede7f6'}, [('laptop', ('codigo',), 280, 320, 2.0), ('pc', ('adn',), 470, 150, 1.2)]),
  ('hospital', {'pared': '#e0f7fa'}, [('pc', ('rayosx',), 300, 250, 2.4), ('pulmones', (), 520, 160, 0.9)]),
  ('hospital', {}, [('personas', (3, ('#fafafa', '#4fc3f7', '#fafafa')), 320, 280, 2.2), ('estetoscopio', (), 500, 120, 1.0)])],
  dict(base='medica', color='#5e35b1', sombrero='audifonos', item='pulmones', nombre='bata médica y audífonos'))
P('Ciencias de la Computación', 'ciencias_comp', ('universidad', {}, [('libro', (), 1180, 70, 2.8)]), [
  ('aula', {'pared': '#e0f7fa'}, [('pizarron', ('si x > 0: ...',), 300, 250, 2.8)]),
  ('oficina', {'pared': '#e0f2f1'}, [('pc', ('codigo',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#fff8e1'}, [('laptop', ('grafica',), 280, 320, 2.0), ('termometro', (), 510, 200, 1.0)]),
  ('aula', {'pared': '#fffde7'}, [('personas', (4,), 280, 330, 2.6)])],
  dict(base='tecnologia', color='#00838f', sombrero='lentes', item='libro', nombre='lentes y un libro de algoritmos'))
P('Ingeniería de software', 'software', ('oficina', {'pared': '#fff3e0'}, [('laptop', ('codigo',), 1180, 70, 2.8)]), [
  ('oficina', {'pared': '#fff3e0'}, [('personas', (3,), 300, 300, 2.4)]),
  ('oficina', {'pared': '#e8f5e9'}, [('pc', ('codigo',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#fce4ec'}, [('laptop', ('alerta',), 280, 320, 2.0), ('virus', (), 480, 160, 1.2)]),
  ('casa_int', {}, [('celular', ('calificaciones',), 330, 200, 2.6)])],
  dict(base='tecnologia', color='#ef6c00', sombrero='sudadera', item='pc', nombre='sudadera de programación y una computadora'))
P('Ingeniería en Sistemas Computacionales', 'sistemas_comp', ('servidores', {}, [('servidor', (), 1180, 70, 2.8)]), [
  ('servidores', {}, [('servidor', (), 330, 200, 2.8)]),
  ('servidores', {}, [('candado', ('#ffca28',), 320, 250, 2.4)]),
  ('oficina', {'pared': '#e3f2fd'}, [('pc', ('tabla',), 300, 250, 2.4)]),
  ('aula', {'pared': '#eceff1'}, [('personas', (3,), 300, 330, 2.4)])],
  dict(base='tecnologia', color='#455a64', sombrero='gafete', item='servidor', nombre='gafete y un servidor'))
P('Informática', 'informatica', ('aula', {'pared': '#e8f5e9'}, [('pc', ('codigo',), 1180, 70, 2.8)]), [
  ('aula', {'pared': '#e8f5e9'}, [('pc', ('alerta',), 300, 250, 2.2), ('engranes', (), 500, 360, 0.9)]),
  ('aula', {'pared': '#e1f5fe'}, [('antena', (), 330, 160, 2.0), ('laptop', ('red',), 450, 360, 1.2)]),
  ('oficina', {'pared': '#e8f5e9'}, [('pc', ('calificaciones',), 300, 250, 2.4)]),
  ('aula', {'pared': '#fff8e1'}, [('laptop', ('calificaciones',), 270, 330, 1.8), ('personas', (2, ('#8d6e63', '#5c6bc0')), 440, 330, 1.8)])],
  dict(base='tecnologia', color='#2e7d32', sombrero='gorra_verde', item='caja_herr', nombre='gorra y caja de herramientas de computadora'))
P('Ciberseguridad', 'ciberseguridad', ('servidores', {}, [('pc', ('escudo',), 1180, 70, 2.8)]), [
  ('servidores', {}, [('pc', ('alerta',), 300, 250, 2.4)]),
  ('oficina', {'pared': '#1b2636'}, [('candado', ('#69f0ae',), 330, 250, 2.4)]),
  ('oficina', {'pared': '#e8f5e9'}, [('pc', ('escudo',), 300, 250, 2.4), ('virus', (), 500, 140, 0.9)]),
  ('aula', {'pared': '#e0f7fa'}, [('pizarron', ('Clave: ****', False), 280, 220, 2.6), ('candado', (), 500, 380, 0.9)])],
  dict(base='tecnologia', color='#263238', sombrero='capucha_oscura', item='candado', nombre='sudadera de ciberseguridad y un candado'))
P('Ingeniería en Desarrollo de Videojuegos', 'videojuegos', ('estudio_juegos', {}, [('control', (), 1180, 70, 2.8)]), [
  ('estudio_juegos', {}, [('pc', ('personaje',), 300, 250, 2.4)]),
  ('estudio_juegos', {}, [('pc', ('juego',), 300, 250, 2.4)]),
  ('estudio_juegos', {}, [('control', (), 320, 300, 2.6)]),
  ('estudio_juegos', {}, [('notas', (), 320, 250, 2.4)])],
  dict(base='tecnologia', color='#7c4dff', sombrero='audifonos_grandes', item='control', nombre='audífonos grandes y un control de videojuegos'))
