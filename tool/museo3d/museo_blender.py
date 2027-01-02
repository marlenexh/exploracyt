import bpy, math, os, sys
from mathutils import Vector

IMG = '/home/user/exploracyt/assets/images/museo/'
FONT = '/tmp/claude-0/s/878652791545/scratchpad/bocetos/paradas/'
args = sys.argv[sys.argv.index('--') + 1:]
OUT, MODO = args[0], args[1]          # MODO: '0'..'5' (sala) o 'plano'

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
R90 = math.radians(90)

def mat(name, color, rough=0.5, metal=0.0, emit=None, emit_str=0.0, img=None, trans=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value = (*color, 1)
    b.inputs['Roughness'].default_value = rough; b.inputs['Metallic'].default_value = metal
    if trans: b.inputs['Transmission Weight'].default_value = trans
    if emit:
        b.inputs['Emission Color'].default_value = (*emit, 1); b.inputs['Emission Strength'].default_value = emit_str
    if img:
        t = m.node_tree.nodes.new('ShaderNodeTexImage'); t.image = bpy.data.images.load(img)
        m.node_tree.links.new(t.outputs['Color'], b.inputs['Base Color'])
    return m

def box(loc, size, m, bevel=0.0):
    bpy.ops.mesh.primitive_cube_add(location=loc); o = bpy.context.object
    o.scale = (size[0]/2, size[1]/2, size[2]/2); bpy.ops.object.transform_apply(scale=True)
    if bevel:
        bv = o.modifiers.new('b', 'BEVEL'); bv.width = bevel; bv.segments = 3
    o.data.materials.append(m); return o

def cyl(loc, r, h, m, verts=48, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cylinder_add(location=loc, radius=r, depth=h, vertices=verts, rotation=rot)
    o = bpy.context.object; o.data.materials.append(m); bpy.ops.object.shade_smooth(); return o

def esfera(loc, r, m):
    bpy.ops.mesh.primitive_uv_sphere_add(radius=r, location=loc, segments=40, ring_count=20)
    o = bpy.context.object; o.data.materials.append(m); bpy.ops.object.shade_smooth(); return o

def text(s, loc, size, m, rot, font='LilitaOne-Regular.ttf'):
    bpy.ops.object.text_add(location=loc, rotation=rot); o = bpy.context.object
    o.data.body = s; o.data.size = size; o.data.align_x = 'CENTER'; o.data.align_y = 'CENTER'; o.data.extrude = 0.01
    f = os.path.join(FONT, font)
    if os.path.exists(f): o.data.font = bpy.data.fonts.load(f)
    o.data.materials.append(m); return o

def mezcla(c, t): return tuple(c[i] * (1 - t) + 1.0 * t for i in range(3))

# ---------- materiales comunes ----------
piso = bpy.data.materials.new('piso'); piso.use_nodes = True
nt = piso.node_tree; bs = nt.nodes['Principled BSDF']
tc = nt.nodes.new('ShaderNodeTexCoord'); mp = nt.nodes.new('ShaderNodeMapping'); mp.inputs['Scale'].default_value = (0.6, 3.0, 1)
br = nt.nodes.new('ShaderNodeTexBrick'); br.offset = 0.5
br.inputs['Color1'].default_value = (0.40, 0.23, 0.12, 1); br.inputs['Color2'].default_value = (0.52, 0.31, 0.16, 1)
br.inputs['Mortar'].default_value = (0.18, 0.1, 0.05, 1); br.inputs['Mortar Size'].default_value = 0.01
nt.links.new(tc.outputs['Generated'], mp.inputs['Vector']); nt.links.new(mp.outputs['Vector'], br.inputs['Vector'])
nt.links.new(br.outputs['Color'], bs.inputs['Base Color']); bs.inputs['Roughness'].default_value = 0.3

oro = mat('oro', (1.0, 0.72, 0.25), 0.28, 1.0)
blanco = mat('blanco', (0.95, 0.95, 0.94), 0.4)
techo = mat('techo', (0.96, 0.94, 0.9), 0.9)
vidrio = mat('vidrio', (0.92, 0.97, 1.0), 0.02, trans=1.0)
metal = mat('metal', (0.8, 0.8, 0.82), 0.2, 1.0)
oscuro = mat('oscuro', (0.06, 0.05, 0.1), 0.5)
madera = mat('madera', (0.36, 0.2, 0.1), 0.45)
cuerda = mat('cuerda', (0.6, 0.05, 0.08), 0.6)
placa = mat('placa', (0.98, 0.97, 0.93), 0.5)
tinta = mat('tinta', (0.12, 0.08, 0.2), 0.5)
amar = mat('amar', (1, 0.86, 0.35), 0.4, emit=(1, 0.82, 0.3), emit_str=0.6)
cielo = mat('cielo', (1, 1, 1), 0.5, emit=(0.88, 0.93, 1.0), emit_str=1.0)

SALAS = [('Biología', (0.26, 0.63, 0.28)), ('Química', (0.98, 0.50, 0.05)), ('Física', (0.12, 0.50, 0.9)),
         ('Electrónica', (0.95, 0.72, 0.1)), ('Computación e IA', (0.52, 0.18, 0.66))]
P = [[('aristoteles', 'Aristóteles'), ('charles_darwin', 'Charles Darwin'), ('gregor_mendel', 'Gregor Mendel'),
      ('louis_pasteur', 'Louis Pasteur'), ('alexander_fleming', 'Alexander Fleming'), ('rosalind_franklin', 'Rosalind Franklin')],
     [('robert_boyle', 'Robert Boyle'), ('antoine_lavoisier', 'Antoine Lavoisier'), ('dmitri_mendeleyev', 'Dmitri Mendeléyev'),
      ('marie_curie', 'Marie Curie'), ('linus_pauling', 'Linus Pauling'), ('mario_molina', 'Mario Molina')],
     [('galileo_galilei', 'Galileo Galilei'), ('isaac_newton', 'Isaac Newton'), ('michael_faraday', 'Michael Faraday'),
      ('nikola_tesla', 'Nikola Tesla'), ('albert_einstein', 'Albert Einstein'), ('niels_bohr', 'Niels Bohr')],
     [('daniel_gabriel_fahrenheit', 'D. G. Fahrenheit'), ('andre_marie_ampere', 'André-Marie Ampère'), ('georg_simon_ohm', 'Georg Simon Ohm'),
      ('thomas_a_edison', 'Thomas A. Edison'), ('john_ambrose_fleming', 'John Ambrose Fleming'), ('jack_s_kilby', 'Jack S. Kilby')],
     [('charles_babbage', 'Charles Babbage'), ('ada_lovelace', 'Ada Lovelace'), ('grace_hopper', 'Grace Hopper'),
      ('alan_turing', 'Alan Turing'), ('john_mccarthy', 'John McCarthy'), ('tim_berners_lee', 'Tim Berners-Lee')]]
NUEVOS = '/tmp/claude-0/s/878652791545/scratchpad/retratos_nuevos/'

W, D, H = 8.0, 8.0, 4.4   # ancho (x), fondo (y), alto
HOT = []   # (vista, id, [puntos 3D])
CUR = ['']

def objeto(idx, o):
    x, y = o
    z = 1.08
    if idx == 0:   # microscopio
        g = mat('mv', (0.2, 0.55, 0.25), 0.3)
        box((x, y, z + 0.03), (0.34, 0.24, 0.06), g, 0.01)
        box((x, y + 0.08, z + 0.25), (0.06, 0.06, 0.42), g, 0.01)
        t = cyl((x, y + 0.02, z + 0.42), 0.04, 0.3, metal, rot=(math.radians(-25), 0, 0))
        box((x, y - 0.02, z + 0.2), (0.22, 0.16, 0.02), metal)
    elif idx == 1:  # matraz con líquido
        esfera((x, y, z + 0.18), 0.17, vidrio); cyl((x, y, z + 0.42), 0.04, 0.26, vidrio)
        esfera((x, y, z + 0.14), 0.13, mat('liq', (0.1, 0.8, 0.4), 0.1, emit=(0.1, 0.9, 0.4), emit_str=1.5))
        cyl((x + 0.24, y, z + 0.16), 0.06, 0.3, vidrio); cyl((x + 0.24, y, z + 0.08), 0.05, 0.14, mat('liq2', (0.95, 0.3, 0.6), 0.1, emit=(1, 0.3, 0.6), emit_str=1.2))
    elif idx == 2:  # telescopio
        cyl((x, y, z + 0.42), 0.07, 0.62, mat('tub', (0.15, 0.2, 0.6), 0.25, 0.6), rot=(math.radians(60), 0, math.radians(30)))
        for a in (0, 120, 240):
            r = math.radians(a)
            cyl((x + 0.1 * math.cos(r), y + 0.1 * math.sin(r), z + 0.17), 0.012, 0.38, metal, rot=(0.3 * math.sin(r), -0.3 * math.cos(r), 0))
    elif idx == 3:  # foco
        esfera((x, y, z + 0.3), 0.15, mat('bulbo', (1, 0.95, 0.7), 0.05, emit=(1, 0.85, 0.4), emit_str=8))
        cyl((x, y, z + 0.11), 0.07, 0.16, metal)
    elif idx == 4:  # computadora antigua
        box((x, y, z + 0.22), (0.44, 0.38, 0.4), mat('beige', (0.85, 0.8, 0.68), 0.5), 0.03)
        box((x, y - 0.195, z + 0.25), (0.32, 0.01, 0.24), mat('pant', (0.1, 0.7, 0.4), 0.2, emit=(0.1, 0.9, 0.4), emit_str=1.5))
        box((x, y - 0.32, z + 0.03), (0.42, 0.16, 0.04), mat('tecl', (0.8, 0.76, 0.64), 0.5), 0.01)
    else:           # cohete
        c = mat('coh', (0.95, 0.95, 0.97), 0.3)
        cyl((x, y, z + 0.3), 0.08, 0.46, c)
        bpy.ops.mesh.primitive_cone_add(radius1=0.08, depth=0.18, location=(x, y, z + 0.62)); bpy.context.object.data.materials.append(mat('rojo', (0.85, 0.1, 0.1), 0.3))
        for a in (0, 120, 240):
            r = math.radians(a); box((x + 0.09 * math.cos(r), y + 0.09 * math.sin(r), z + 0.12), (0.04, 0.04, 0.16), mat('rojo2', (0.85, 0.1, 0.1), 0.3))
        esfera((x, y - 0.075, z + 0.38), 0.03, mat('vent', (0.3, 0.7, 1), 0.1))

# objetos realistas del centro de cada sala (microscopio, mesa de química, telescopio,
# foco de Edison y computadora antigua)
exec(open('/home/user/exploracyt/tool/museo3d/objetos_reales.py').read())

def cuadro(x, y, rotz, normal, archivo, nombre, colorm):
    fw, fh = 1.25, 1.56
    if abs(normal[0]):
        pts = [(x, y + sy * (fw/2 + 0.11), z) for sy in (-1, 1) for z in (2.45 + fh/2 + 0.11, 1.12)]
    else:
        pts = [(x + sx * (fw/2 + 0.11), y, z) for sx in (-1, 1) for z in (2.45 + fh/2 + 0.11, 1.12)]
    HOT.append((CUR[0], 'p:' + archivo, pts))
    box((x, y, 2.45), (0.12, fw + 0.22, fh + 0.22) if abs(normal[0]) else (fw + 0.22, 0.12, fh + 0.22), oro, 0.035)
    ruta = IMG + archivo + '.webp'
    if not os.path.exists(ruta): ruta = NUEVOS + archivo + '.webp'
    p = mat('ret_' + archivo, (1, 1, 1), 0.6, img=ruta if os.path.exists(ruta) else None)
    off = Vector(normal) * 0.065
    bpy.ops.mesh.primitive_plane_add(size=1, location=(x + off.x, y + off.y, 2.45), rotation=(R90, 0, rotz))
    o = bpy.context.object; o.scale = (fw, fh, 1); o.data.materials.append(p)
    off2 = Vector(normal) * 0.04
    box((x + off2.x, y + off2.y, 1.3), (0.04, 1.25, 0.3) if abs(normal[0]) else (1.25, 0.04, 0.3), placa, 0.01)
    off3 = Vector(normal) * 0.07
    text(nombre, (x + off3.x, y + off3.y, 1.3), 0.13, tinta, (R90, 0, rotz))
    # foco de riel
    lp = Vector((x, y, H - 0.4)) + Vector(normal) * 1.1
    bpy.ops.object.light_add(type='SPOT', location=lp); s = bpy.context.object
    s.data.energy = 110; s.data.spot_size = math.radians(50); s.data.spot_blend = 0.6; s.data.color = (1.0, 0.9, 0.76)
    s.rotation_euler = (Vector((x, y, 2.3)) - lp).to_track_quat('-Z', 'Y').to_euler()

def toro(loc, R, r, m, seg=48, rot=(R90, 0, 0)):
    bpy.ops.mesh.primitive_torus_add(location=loc, major_radius=R, minor_radius=r, major_segments=seg, minor_segments=12, rotation=rot)
    o = bpy.context.object; o.data.materials.append(m); bpy.ops.object.shade_smooth(); return o

def hoja(x, y, ancho, alto, m, marco, abre, estilo):
    """Hoja de puerta abierta pegada al muro del pasillo (gira 90 grados)."""
    lado = 1 if abre > 0 else -1
    cx = x + lado * 0.2
    box((cx, y + ancho/2, alto/2), (0.06, ancho, alto), m, 0.01)
    box((cx + lado * 0.035, y + ancho/2, alto/2), (0.02, ancho + 0.06, alto + 0.06), marco)
    return cx

def puerta(idx, ox, yy, fuerte, con_hojas):
    """Puerta clásica de museo: marco de mármol con cornisa y dos hojas de madera con tableros."""
    col = SALAS[idx][1]
    marmol = mat('marmol', (0.8, 0.75, 0.68), 0.35)
    sgn = -1 if yy > 0 else 1
    f = yy + sgn * 0.12           # cara del muro hacia la sala
    # jambas y dintel con moldura
    for x in (-1.05, 1.05):
        box((ox + x, f, 1.45), (0.3, 0.1, 2.9), marmol, 0.02)
        box((ox + x, f + sgn * 0.03, 0.12), (0.36, 0.14, 0.24), marmol, 0.02)
    box((ox, f, 3.0), (2.4, 0.12, 0.25), marmol, 0.02)
    box((ox, f + sgn * 0.04, 3.2), (2.7, 0.2, 0.12), marmol, 0.02)
    box((ox, f + sgn * 0.02, 3.36), (2.2, 0.14, 0.2), marmol, 0.02)
    # placa con el nombre de la sala siguiente o actual
    oro2 = mat('oroP', (1.0, 0.75, 0.3), 0.3, 1.0)
    box((ox, f + sgn * 0.05, 3.0), (0.9, 0.04, 0.16), oro2, 0.01)
    return  # vano abierto, sin hojas de puerta
    madera_p = mat('madPuerta%d' % idx, tuple(0.75 * w + 0.25 * c * 0.6 for w, c in zip((0.42, 0.24, 0.12), col)), 0.4)
    tablero = mat('tabPuerta%d' % idx, tuple(0.75 * w + 0.25 * c * 0.5 for w, c in zip((0.32, 0.17, 0.08), col)), 0.4)
    vid = mat('vidPuerta', (0.78, 0.88, 0.95), 0.08, 0.3)
    for s2 in (-1, 1):
        # hoja abierta, pegada al muro dentro de la sala
        cx = ox + s2 * 1.4
        y0 = f + sgn * 0.08
        box((cx, y0, 1.42), (0.86, 0.06, 2.8), madera_p, 0.015)
        box((cx, y0 + sgn * 0.035, 1.95), (0.6, 0.02, 1.2), vid)
        for zz in (1.95,):
            box((cx, y0 + sgn * 0.04, zz), (0.64, 0.015, 0.05), madera_p); box((cx, y0 + sgn * 0.04, zz), (0.05, 0.015, 1.24), madera_p)
        box((cx, y0 + sgn * 0.035, 0.7), (0.6, 0.02, 0.8), tablero, 0.01)
        esfera((ox + s2 * 1.05, y0 + sgn * 0.07, 1.25), 0.04, oro2)

TECHOS = None
def a_techos(o):
    global TECHOS
    if TECHOS is None:
        TECHOS = bpy.data.collections.new('Techos'); sc.collection.children.link(TECHOS)
    for c in o.users_collection: c.objects.unlink(o)
    TECHOS.objects.link(o); return o

def vestibulo(oy, Dv=6.0):
    """Entrada del museo: fachada, recepción, mapa y vano hacia la primera sala."""
    crema = mat('crema', (0.93, 0.88, 0.78), 0.8)
    piedra = mat('piedra', (0.8, 0.75, 0.68), 0.4)
    verde = mat('maceta', (0.2, 0.55, 0.22), 0.6); barro = mat('barro', (0.6, 0.3, 0.15), 0.6)
    box((0, oy + Dv/2, -0.05), (W, Dv + 0.2, 0.1), mat('marmolPiso', (0.85, 0.82, 0.78), 0.2))
    box((-W/2 - 0.1, oy + Dv/2, H/2), (0.2, Dv + 0.4, H), crema); box((W/2 + 0.1, oy + Dv/2, H/2), (0.2, Dv + 0.4, H), crema)
    yy = oy - 0.1   # muro de la fachada con la entrada principal
    box((-2.45, yy, H/2), (3.1, 0.2, H), crema); box((2.45, yy, H/2), (3.1, 0.2, H), crema); box((0, yy, H - 0.6), (1.8, 0.2, 1.2), crema)
    for x in (-1.05, 1.05):
        for sg in (-1, 1): box((x, yy + sg * 0.14, 1.45), (0.3, 0.1, 2.9), piedra, 0.02)
    for sg in (-1, 1): box((0, yy + sg * 0.15, 3.05), (2.6, 0.12, 0.3), piedra, 0.02)
    # fachada: columnas, frontón y letrero
    for x in (-3.6, -1.6, 1.6, 3.6):
        cyl((x, yy - 0.5, H/2), 0.22, H, piedra)
    box((0, yy - 0.5, H + 0.15), (W + 0.6, 1.2, 0.3), piedra, 0.03)
    bpy.ops.mesh.primitive_cone_add(vertices=3, radius1=W/2 + 0.5, depth=1.2, location=(0, yy - 0.5, H + 0.75), rotation=(R90, 0, 0))
    o = bpy.context.object; o.scale = (1, 0.35, 1); o.data.materials.append(piedra)
    box((0, yy - 1.12, 3.75), (5.2, 0.06, 0.55), mat('letreroM', (0.2, 0.12, 0.35), 0.4), 0.02)
    text('MUSEO', (0, yy - 1.16, 3.86), 0.26, amar, (R90, 0, 0))
    text('Personas que transforman el mundo', (0, yy - 1.16, 3.62), 0.16, amar, (R90, 0, 0), 'Fredoka.ttf')
    for k in range(3): box((0, yy - 0.9 - k * 0.35, 0.06 - k * 0.12 - 0.06), (3.4 + k * 0.6, 0.35, 0.12), piedra)
    # exterior: pasto
    box((0, oy + 20, -0.42), (80, 90, 0.1), mat('pasto', (0.3, 0.55, 0.25), 0.9))
    # techo del vestíbulo
    a_techos(box((0, oy + Dv/2, H), (W + 0.4, Dv + 0.4, 0.2), techo))
    # recepción
    box((-2.4, oy + 2.2, 0.55), (2.0, 0.7, 1.1), madera, 0.03); box((-2.4, oy + 2.2, 1.12), (2.1, 0.8, 0.05), piedra)
    box((-2.4, oy + 1.84, 0.55), (1.6, 0.02, 0.5), mat('recep', (0.52, 0.18, 0.66), 0.5))
    text('Información', (-2.4, oy + 1.82, 0.55), 0.13, amar, (R90, 0, 0), 'Fredoka.ttf')
    # mapa del recorrido en el muro del fondo (lado derecho)
    my = oy + Dv - 0.06
    box((2.45, my, 2.35), (2.7, 0.05, 1.7), mat('mapaFondo', (0.15, 0.1, 0.3), 0.5), 0.02)
    text('Recorrido', (2.45, my - 0.04, 2.95), 0.22, amar, (R90, 0, 0))
    for k, (nm, col) in enumerate(SALAS):
        cx = 2.45 + (k - 2) * 0.5
        box((cx, my - 0.04, 2.35), (0.42, 0.03, 0.42), mat('mapa%d' % k, col, 0.4))
        text(str(k + 1), (cx, my - 0.07, 2.35), 0.22, blanco, (R90, 0, 0))
        text(nm.split(' ')[0], (cx, my - 0.07, 1.95), 0.075, amar, (R90, 0, 0), 'Fredoka.ttf')
        HOT.append(('vestibulo', 'sala:%d' % k, [(cx + sx * 0.23, my, z) for sx in (-1, 1) for z in (1.85, 2.58)]))
    HOT.append(('vestibulo', 'sala:0', [(sx * 0.9, oy + Dv + 0.1, z) for sx in (-1, 1) for z in (0.0, 3.0)]))
    HOT.append(('entrada', 'entrar', [(sx * 0.95, oy - 0.1, z) for sx in (-1, 1) for z in (0.0, 3.0)]))
    # plantas
    for (x, y) in ((-3.4, oy + 0.6), (3.4, oy + 0.6), (-3.4, oy + Dv - 0.7), (3.4, oy + Dv - 0.7)):
        cyl((x, y, 0.3), 0.28, 0.6, barro); esfera((x, y, 1.05), 0.45, verde); esfera((x + 0.1, y, 1.45), 0.3, verde)
    # letrero sobre el vano hacia la Sala Biología (lado del vestíbulo)
    box((0, oy + Dv - 0.06, 3.9), (4.0, 0.08, 0.5), mat('cartIni', tuple(v * 0.55 for v in SALAS[0][1]), 0.4), 0.03)
    text('Comienza aquí: Sala ' + SALAS[0][0], (0, oy + Dv - 0.12, 3.9), 0.2, amar, (R90, 0, 0))
    bpy.ops.object.light_add(type='AREA', location=(0, oy + Dv/2, H - 0.05)); a = bpy.context.object
    a.data.energy = 550; a.data.size = 5; a.data.size_y = Dv - 1; a.data.shape = 'RECTANGLE'
    a_techos(box((0, oy + Dv/2, H - 0.11), (3.0, Dv - 1.5, 0.02), cielo))
    for (x, y) in ((-2.4, oy + 2.2), (W/2 - 1.2, oy + 3.0), (0, oy + 1.0)):
        bpy.ops.object.light_add(type='POINT', location=(x, y, 3.4)); bpy.context.object.data.energy = 160; bpy.context.object.data.color = (1, 0.92, 0.8)
    return oy + Dv + 0.2

def sala(idx, ox=0.0, oy=0.0, con_techo=True, pasillo=True, frente=True, fondo=True):
    nombre, col = SALAS[idx]
    CUR[0] = 'sala%d' % idx
    if fondo:
        HOT.append((CUR[0], 'siguiente', [(ox + sx * 0.9, oy + D + 0.1, z) for sx in (-1, 1) for z in (0.0, 3.0)]))
    else:
        HOT.append((CUR[0], 'fin', [(ox + sx * 0.85, oy + D - 0.1, z) for sx in (-1, 1) for z in (1.95, 2.95)]))
    pintura = mat('pint%d' % idx, mezcla(col, 0.62), 0.85)
    fuerte = mat('fuerte%d' % idx, col, 0.55)
    cartel = mat('cart%d' % idx, tuple(v * 0.55 for v in col), 0.4)
    gente = P[idx]
    # piso
    box((ox, oy + D/2, -0.05), (W, D + 0.2, 0.1), piso)
    # muros: izquierdo, derecho, fondo (con arco a la siguiente sala), frente (con arco de entrada)
    box((ox - W/2 - 0.1, oy + D/2, H/2), (0.2, D + 0.4, H), pintura)
    box((ox + W/2 + 0.1, oy + D/2, H/2), (0.2, D + 0.4, H), pintura)
    for yy in (oy + D + 0.1, oy - 0.1):
        es_fondo = yy > oy + D/2
        if not es_fondo and not frente: continue
        if es_fondo and not fondo:
            box((ox, yy, H/2), (W + 0.4, 0.2, H), pintura)
            continue
        if not (es_fondo and not pasillo):   # en el recorrido, el muro del fondo lo pone la sala siguiente
            box((ox - 2.45, yy, H/2), (3.1, 0.2, H), pintura); box((ox + 2.45, yy, H/2), (3.1, 0.2, H), pintura)
            box((ox, yy, H - 0.6), (1.8, 0.2, 1.2), pintura)
        else:   # forro del color de esta sala sobre el muro compartido
            box((ox - 2.45, yy - 0.115, H/2), (3.1, 0.02, H), pintura); box((ox + 2.45, yy - 0.115, H/2), (3.1, 0.02, H), pintura)
            box((ox, yy - 0.115, H - 0.6), (1.8, 0.02, 1.2), pintura)
        puerta(idx, ox, yy, fuerte, False)
        if es_fondo and not pasillo:
            text('Sigue: Sala ' + SALAS[idx + 1][0], (ox, yy - 0.2, 3.0), 0.085, tinta, (R90, 0, 0))
        if not es_fondo and not pasillo:
            # placa del lado de afuera (la ve quien viene de la sala anterior)
            text('Sala ' + nombre, (ox, yy - 0.2 + 0.4, 3.0), 0.085, tinta, (R90, 0, math.pi))
    # zócalo y cornisa
    for (cx, cy, sx, sy) in ((ox - W/2 + 0.02, oy + D/2, 0.06, D), (ox + W/2 - 0.02, oy + D/2, 0.06, D)):
        box((cx, cy, 0.4), (sx, sy, 0.8), fuerte); box((cx, cy, 0.82), (sx + 0.01, sy, 0.04), oro)
        box((cx, cy, H - 0.18), (sx + 0.2, sy, 0.14), blanco)
    for sgn in (-1, 1):
        box((ox + sgn * 2.45, oy + D - 0.02, 0.4), (3.1, 0.06, 0.8), fuerte); box((ox + sgn * 2.45, oy + D - 0.02, 0.82), (3.1, 0.07, 0.04), oro)
        if frente:   # también en el muro de la entrada (el que queda atrás al entrar)
            box((ox + sgn * 2.45, oy + 0.03, 0.4), (3.1, 0.06, 0.8), fuerte); box((ox + sgn * 2.45, oy + 0.03, 0.82), (3.1, 0.07, 0.04), oro)
            box((ox + sgn * 2.45, oy + 0.03, H - 0.18), (3.1, 0.2, 0.14), blanco)
    # techo con tragaluz
    if con_techo:
        a_techos(box((ox - 2.6, oy + D/2, H), (2.8, D + 0.4, 0.2), techo)); a_techos(box((ox + 2.6, oy + D/2, H), (2.8, D + 0.4, 0.2), techo))
        a_techos(box((ox, oy + D/2, H + 0.5), (2.4, D + 0.4, 0.05), cielo))
    # letrero de la sala sobre el arco del fondo
    box((ox, oy + D - 0.06, 3.95), (4.6, 0.08, 0.6), cartel, 0.03); box((ox, oy + D - 0.03, 3.95), (4.76, 0.04, 0.76), oro, 0.02)
    text('Sala ' + nombre, (ox, oy + D - 0.12, 3.95), 0.34, amar, (R90, 0, 0))
    if not fondo:
        box((ox, oy + D - 0.1, 2.45), (1.7, 0.06, 1.0), cartel, 0.03)
        text('¡Terminaste el recorrido!', (ox, oy + D - 0.15, 2.6), 0.15, amar, (R90, 0, 0))
        text('Regresa a la entrada', (ox, oy + D - 0.15, 2.3), 0.11, amar, (R90, 0, 0), 'Fredoka.ttf')
    if con_techo and pasillo:
        # pasillo iluminado detrás del arco, hacia la siguiente sala
        box((ox, oy + D + 1.4, -0.05), (2.4, 2.6, 0.1), piso)
        box((ox, oy + D + 2.6, H/2), (3.0, 0.2, H), mat('pas', mezcla(SALAS[(idx + 1) % len(SALAS)][1], 0.55), 0.8))
        box((ox - 1.2, oy + D + 1.4, H/2), (0.2, 2.6, H), pintura); box((ox + 1.2, oy + D + 1.4, H/2), (0.2, 2.6, H), pintura)
        text('Siguiente: Sala ' + SALAS[(idx + 1) % len(SALAS)][0], (ox, oy + D + 2.48, 1.9), 0.16, tinta, (R90, 0, 0))
        bpy.ops.object.light_add(type='POINT', location=(ox, oy + D + 1.4, 3.2)); bpy.context.object.data.energy = 120
    # distribución de cuadros repartida por el cuarto, en orden de fecha:
    # muro de la entrada (izq.), mitad del muro izquierdo, junto a la puerta
    # siguiente (izq.), junto a la puerta siguiente (der.), mitad del muro
    # derecho y muro de la entrada (der.)
    slots = [('F', -2.45), ('L', D / 2), ('B', -2.45), ('B', 2.45), ('R', D / 2), ('F', 2.45)]
    for k, (arch, nom) in enumerate(gente):
        lado, v = slots[k]
        if lado == 'L': cuadro(ox - W/2 + 0.06, oy + v, R90, (1, 0, 0), arch, nom, fuerte)
        elif lado == 'R': cuadro(ox + W/2 - 0.06, oy + v, -R90, (-1, 0, 0), arch, nom, fuerte)
        elif lado == 'F': cuadro(ox + v, oy + 0.06, math.pi, (0, 1, 0), arch, nom, fuerte)
        else: cuadro(ox + v, oy + D - 0.06, 0, (0, -1, 0), arch, nom, fuerte)
    if len(gente) == 3:   # el muro del fondo derecho lleva una vitrina de pared con texto
        box((ox + 2.45, oy + D - 0.1, 2.45), (1.5, 0.1, 1.8), cartel, 0.03)
        text('¿Quién soy?', (ox + 2.45, oy + D - 0.17, 2.7), 0.26, amar, (R90, 0, 0))
        text('Juega aquí', (ox + 2.45, oy + D - 0.17, 2.25), 0.18, amar, (R90, 0, 0), 'Fredoka.ttf')
    # vitrina central con el objeto de la sala
    c = (ox, oy + D/2 - 0.6)
    box((c[0], c[1], 0.5), (0.85, 0.85, 1.0), blanco, 0.03); box((c[0], c[1], 1.02), (0.88, 0.88, 0.04), oro)
    box((c[0], c[1], 1.45), (0.76, 0.76, 0.8), vidrio)
    objeto_real(idx, c)
    bpy.ops.object.light_add(type='POINT', location=(c[0], c[1], 1.75)); bpy.context.object.data.energy = 12
    # tapete del color de la sala
    box((c[0], c[1], 0.005), (2.6, 2.6, 0.01), fuerte)
    # postes con cordón
    for sgn in (-1, 1):
        xs = ox + sgn * (W/2 - 0.9)
        for i in range(5):
            y = oy + 1.0 + i * 1.5
            cyl((xs, y, 0.45), 0.03, 0.9, oro); esfera((xs, y, 0.92), 0.05, oro)
            if i < 4: cyl((xs, y + 0.75, 0.78), 0.018, 1.5, cuerda, 12, (R90, 0, 0))
    # luz general
    bpy.ops.object.light_add(type='AREA', location=(ox, oy + D/2, H - 0.05)); a = bpy.context.object
    a.data.energy = 280; a.data.size = 2.2; a.data.size_y = D - 1; a.data.shape = 'RECTANGLE'

w = bpy.data.worlds.new('w'); sc.world = w; w.use_nodes = True; w.node_tree.nodes['Background'].inputs['Strength'].default_value = 0.2
bpy.ops.object.camera_add(); cam = bpy.context.object; sc.camera = cam

if MODO in ('recorrido', 'vista', 'app'):
    oy0 = vestibulo(0.0)
    n = len(SALAS)
    for i in range(n):
        sala(i, 0.0, oy0 + i * (D + 0.2), con_techo=(MODO != 'vista'), pasillo=False, frente=True, fondo=(i < n - 1))
    largo = oy0 + n * (D + 0.2)
    bpy.ops.object.light_add(type='SUN', location=(0, 0, 30)); s0 = bpy.context.object; s0.data.energy = 4; s0.rotation_euler = (math.radians(40), 0, math.radians(-30))
    w.node_tree.nodes['Background'].inputs['Color'].default_value = (0.55, 0.75, 1.0, 1)
    w.node_tree.nodes['Background'].inputs['Strength'].default_value = 1.0
    if TECHOS is not None and MODO == 'vista': TECHOS.hide_render = True
    # cámaras para recorrer: una en cada entrada
    for i in range(n):
        bpy.ops.object.camera_add(location=(0, oy0 + i * (D + 0.2) + 0.4, 1.6)); c = bpy.context.object
        c.name = 'Camara_%d_%s' % (i + 1, SALAS[i][0].split(' ')[0]); c.data.lens = 18
        c.rotation_euler = (Vector((0, oy0 + i * (D + 0.2) + D, 1.7)) - c.location).to_track_quat('-Z', 'Y').to_euler()
    bpy.ops.object.camera_add(location=(1.6, 0.5, 1.6)); c = bpy.context.object; c.name = 'Camara_vestibulo'; c.data.lens = 18
    c.rotation_euler = (Vector((0.5, 6, 1.8)) - c.location).to_track_quat('-Z', 'Y').to_euler()
    VISTA = os.environ.get('CAM', '')
    if MODO == 'recorrido' and VISTA:
        sc.camera = bpy.data.objects[VISTA]
    if MODO == 'app':
        V = os.environ['VISTA']
        if V == 'entrada':
            cam.location = (0, -8.2, 1.7); cam.data.lens = 19; tgt = Vector((0, 4, 2.2))
        elif V == 'vestibulo':
            cam.location = (0.3, 0.35, 1.7); cam.data.lens = 16; tgt = Vector((0.6, 6, 1.75))
        else:
            k = int(V[4:]); oyk = oy0 + k * (D + 0.2)
            cam.location = (0, oyk + 0.2, 2.05); cam.data.lens = 16; tgt = Vector((0, oyk + D, 1.65))
        sc.camera = cam
        sc.render.resolution_x, sc.render.resolution_y = 1800, 900
    elif MODO == 'recorrido':
        cam.name = 'Camara_entrada'; cam.location = (0, -6.0, 1.6); cam.data.lens = 20
        tgt = Vector((0, 4, 1.8))
    else:
        cam.location = (-22, -10, 26); cam.data.lens = 30
        tgt = Vector((0, largo * 0.45, 0))
    sc.render.resolution_x, sc.render.resolution_y = 1600, 1000
elif MODO == 'plano':
    # 6 cuartos en dos filas, unidos por sus arcos, vistos desde arriba en perspectiva
    pos = [(-1, 0), (0, 0), (1, 0), (-0.5, 1), (0.5, 1)]
    for i, (cx, fila) in enumerate(pos):
        sala(i, ox=cx * (W + 0.4), oy=fila * (D + 0.4) - D, con_techo=False)
    bpy.ops.object.light_add(type='SUN', location=(0, 0, 30)); s = bpy.context.object; s.data.energy = 5; s.rotation_euler = (math.radians(35), 0, math.radians(20))
    cam.location = (0, -19, 25); cam.data.lens = 26; w.node_tree.nodes['Background'].inputs['Strength'].default_value = 1.0
    tgt = Vector((0, 0.5, 0))
    sc.render.resolution_x, sc.render.resolution_y = 1600, 1100
elif MODO.startswith('p'):
    idx = int(MODO[1:]); sala(idx)
    cam.location = (0.0, D - 3.8, 1.9); cam.data.lens = 22
    tgt = Vector((0, D, 2.1))
    sc.render.resolution_x, sc.render.resolution_y = 1200, 900
else:
    idx = int(MODO); sala(idx)
    cam.location = (0.0, 0.1, 2.45); cam.data.lens = 15.5
    tgt = Vector((0, D, 1.85))
    sc.render.resolution_x, sc.render.resolution_y = 1600, 900
cam.rotation_euler = (tgt - cam.location).to_track_quat('-Z', 'Y').to_euler()

cam.rotation_euler = (tgt - cam.location).to_track_quat('-Z', 'Y').to_euler()
if MODO == 'app':
    import json
    from bpy_extras.object_utils import world_to_camera_view
    bpy.context.view_layer.update()
    out = []
    for vista, ident, pts in HOT:
        if vista != os.environ['VISTA']: continue
        pr = [world_to_camera_view(sc, cam, Vector(q)) for q in pts]
        if any(q.z <= 0 for q in pr): continue
        xs = [q.x for q in pr]; ys = [1 - q.y for q in pr]
        out.append({'id': ident, 'l': round(min(xs), 4), 't': round(min(ys), 4), 'r': round(max(xs), 4), 'b': round(max(ys), 4)})
    json.dump(out, open(OUT.replace('.png', '.json'), 'w'), indent=1)
sc.render.engine = 'CYCLES'; sc.cycles.device = 'CPU'; sc.cycles.samples = int(os.environ.get('SAMPLES', 96))
sc.cycles.use_denoising = False; sc.cycles.sample_clamp_indirect = 3; sc.cycles.max_bounces = 6
sc.render.resolution_percentage = int(os.environ.get('PCT', 100))
sc.view_settings.view_transform = 'AgX'; sc.view_settings.look = 'AgX - Medium High Contrast'
sc.render.filepath = OUT
if os.environ.get('BLEND'):
    bpy.ops.file.pack_all(); bpy.ops.wm.save_as_mainfile(filepath=OUT.replace('.png', '.blend'))
bpy.ops.render.render(write_still=True)
