# Objetos realistas del centro de cada sala. Usa mat/box/cyl/esfera/text del script del museo.
import bpy, bmesh, math
from mathutils import Vector

def torno(perfil, loc, m, seg=40, nombre='torno'):
    """Sólido de revolución a partir de un perfil [(radio, z), ...]."""
    me = bpy.data.meshes.new(nombre); bm = bmesh.new()
    anillos = []
    for r, z in perfil:
        fila = []
        for k in range(seg):
            a = 2 * math.pi * k / seg
            fila.append(bm.verts.new((r * math.cos(a), r * math.sin(a), z)))
        anillos.append(fila)
    for i in range(len(anillos) - 1):
        for k in range(seg):
            a, b = anillos[i][k], anillos[i][(k + 1) % seg]
            c, d = anillos[i + 1][(k + 1) % seg], anillos[i + 1][k]
            try: bm.faces.new((a, b, c, d))
            except ValueError: pass
    if perfil[0][0] > 0.0005: bm.faces.new(anillos[0][::-1])
    if perfil[-1][0] > 0.0005: bm.faces.new(anillos[-1])
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
    bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new(nombre, me); bpy.context.collection.objects.link(o)
    o.location = loc; me.materials.append(m)
    for p in me.polygons: p.use_smooth = True
    return o

def tubo(puntos, r, m, nombre='tubo'):
    """Cable o barra curva que pasa por los puntos."""
    cu = bpy.data.curves.new(nombre, 'CURVE'); cu.dimensions = '3D'; cu.bevel_depth = r; cu.bevel_resolution = 3
    sp = cu.splines.new('BEZIER'); sp.bezier_points.add(len(puntos) - 1)
    for bp, p in zip(sp.bezier_points, puntos):
        bp.co = p; bp.handle_left_type = bp.handle_right_type = 'AUTO'
    cu.resolution_u = 8
    o = bpy.data.objects.new(nombre, cu); bpy.context.collection.objects.link(o); o.data.materials.append(m); return o

def rot_obj(o, rx=0, ry=0, rz=0): o.rotation_euler = (rx, ry, rz); return o

def vidrio_mat(nombre='vidrioLab', color=(0.93, 0.97, 1.0)):
    return mat(nombre, color, 0.02, trans=1.0)

def liquido(nombre, color, brillo=0.35):
    return mat(nombre, color, 0.08, emit=color, emit_str=brillo)

def objeto_real(idx, o):
    x, y = o
    z = 1.08
    cromo = mat('cromo', (0.9, 0.9, 0.92), 0.12, 1.0)
    negro = mat('esmalteNegro', (0.03, 0.03, 0.035), 0.35)
    if idx == 0:   # ---------- microscopio óptico ----------
        blanco_e = mat('esmalteBlanco', (0.92, 0.92, 0.9), 0.25)
        # base en forma de herradura y columna
        box((x, y + 0.02, z + 0.025), (0.26, 0.2, 0.05), blanco_e, 0.02)
        box((x, y + 0.075, z + 0.065), (0.12, 0.08, 0.04), blanco_e, 0.015)
        cyl((x, y - 0.02, z + 0.055), 0.03, 0.02, mat('luzMicro', (1, 0.97, 0.85), 0.1, emit=(1, 0.95, 0.8), emit_str=4))
        # brazo curvo
        tubo([(x, y + 0.09, z + 0.08), (x, y + 0.12, z + 0.2), (x, y + 0.1, z + 0.34), (x, y + 0.04, z + 0.42)], 0.028, blanco_e, 'brazo')
        # perillas de enfoque (gruesa y fina) a los dos lados
        for s in (-1, 1):
            cyl((x + s * 0.045, y + 0.11, z + 0.2), 0.034, 0.02, negro, 32, (0, math.radians(90), 0))
            cyl((x + s * 0.062, y + 0.11, z + 0.2), 0.02, 0.016, cromo, 24, (0, math.radians(90), 0))
        # platina con pinzas y laminilla
        box((x, y - 0.01, z + 0.15), (0.16, 0.15, 0.014), negro, 0.004)
        cyl((x, y - 0.01, z + 0.125), 0.022, 0.035, cromo, 24)   # condensador
        for s in (-1, 1):
            box((x + s * 0.045, y - 0.035, z + 0.159), (0.012, 0.07, 0.004), cromo)
        box((x, y - 0.03, z + 0.16), (0.11, 0.035, 0.003), vidrio_mat('vidrioLam'))
        cyl((x, y - 0.03, z + 0.1625), 0.008, 0.001, mat('muestra', (0.85, 0.3, 0.55), 0.4), 20)
        # revólver con 3 objetivos
        rv = cyl((x, y - 0.0, z + 0.33), 0.045, 0.03, cromo, 32)
        for k, col in enumerate(((0.9, 0.1, 0.1), (0.95, 0.8, 0.1), (0.1, 0.4, 0.9))):
            a = math.radians(90 + k * 120)
            ox, oy = x + 0.025 * math.cos(a), y + 0.025 * math.sin(a)
            largo = 0.05 + 0.012 * k
            cyl((ox, oy, z + 0.31 - largo / 2), 0.011, largo, cromo, 20)
            cyl((ox, oy, z + 0.31 - largo * 0.35), 0.0118, 0.005, mat('anillo%d' % k, col, 0.3), 20)
        # cabezal y tubo inclinado con ocular
        box((x, y + 0.02, z + 0.375), (0.07, 0.09, 0.06), blanco_e, 0.015)
        t = cyl((x, y + 0.045, z + 0.45), 0.022, 0.12, negro, 28, (math.radians(-30), 0, 0))
        cyl((x, y + 0.08, z + 0.51), 0.018, 0.04, cromo, 28, (math.radians(-30), 0, 0))
        cyl((x, y + 0.09, z + 0.528), 0.02, 0.008, negro, 28, (math.radians(-30), 0, 0))
    elif idx == 1:  # ---------- mesa de química ----------
        v = vidrio_mat()
        # matraz Erlenmeyer (con líquido verde)
        erl = [(0.0, 0), (0.1, 0), (0.108, 0.01), (0.1, 0.03), (0.03, 0.19), (0.026, 0.2), (0.026, 0.28), (0.031, 0.285), (0.031, 0.29)]
        torno(erl, (x - 0.14, y + 0.05, z), v, 48, 'erlenmeyer')
        torno([(0.0, 0.004), (0.094, 0.004), (0.1, 0.012), (0.094, 0.03), (0.06, 0.09), (0.0, 0.09)], (x - 0.14, y + 0.05, z), liquido('liqVerde', (0.15, 0.75, 0.35)), 48, 'liqErl')
        # matraz de bola sobre aro (líquido naranja)
        bx, by = x + 0.12, y + 0.09
        torno([(0.0, 0.0), (0.045, 0.006), (0.075, 0.04), (0.08, 0.08), (0.07, 0.12), (0.03, 0.15), (0.02, 0.16), (0.02, 0.26), (0.025, 0.265), (0.025, 0.27)], (bx, by, z + 0.03), v, 40, 'balon')
        esfera((bx, by, z + 0.095), 0.07, liquido('liqNaranja', (1.0, 0.45, 0.08)))
        toro((bx, by, z + 0.025), 0.05, 0.012, mat('corcho', (0.55, 0.38, 0.2), 0.8), 32, (0, 0, 0))
        # probeta graduada (líquido azul)
        px, py = x + 0.02, y - 0.1
        box((px, py, z + 0.006), (0.07, 0.07, 0.012), v, 0.01)
        torno([(0.0, 0.012), (0.018, 0.012), (0.018, 0.3), (0.022, 0.305), (0.02, 0.31)], (px, py, z), v, 32, 'probeta')
        torno([(0.0, 0.014), (0.0165, 0.014), (0.0165, 0.2), (0.0, 0.2)], (px, py, z), liquido('liqAzul', (0.1, 0.45, 0.95)), 32, 'liqProb')
        raya = mat('rayas', (0.15, 0.15, 0.2), 0.5)
        for k in range(9):
            box((px + 0.0, py - 0.0185, z + 0.04 + k * 0.028), (0.014 if k % 2 else 0.022, 0.001, 0.002), raya)
        # gradilla de madera con tubos de ensayo
        gx, gy = x + 0.19, y - 0.1
        mad = mat('maderaLab', (0.55, 0.33, 0.16), 0.5)
        box((gx, gy, z + 0.006), (0.2, 0.06, 0.012), mad, 0.004)
        box((gx, gy, z + 0.1), (0.2, 0.06, 0.012), mad, 0.004)
        for s in (-1, 1): box((gx + s * 0.095, gy, z + 0.053), (0.012, 0.06, 0.1), mad)
        for k, col in enumerate(((0.9, 0.15, 0.2), (0.95, 0.8, 0.1), (0.2, 0.75, 0.3), (0.5, 0.2, 0.8))):
            tx = gx - 0.066 + k * 0.044
            torno([(0.0, 0.0), (0.008, 0.002), (0.013, 0.012), (0.013, 0.16), (0.016, 0.165)], (tx, gy, z + 0.014), v, 24, 'tuboEns')
            torno([(0.0, 0.002), (0.0075, 0.004), (0.0115, 0.013), (0.0115, 0.07 + 0.015 * k), (0.0, 0.07 + 0.015 * k)], (tx, gy, z + 0.014), liquido('liqT%d' % k, col), 24, 'liqTubo')
        # mechero con flama azul
        mx, my = x - 0.02, y + 0.13
        torno([(0.0, 0.0), (0.04, 0.0), (0.04, 0.012), (0.012, 0.02), (0.01, 0.12), (0.012, 0.125), (0.0, 0.125)], (mx, my, z), cromo, 32, 'mechero')
        torno([(0.0, 0.0), (0.01, 0.01), (0.008, 0.05), (0.0, 0.08)], (mx, my, z + 0.125), mat('flama', (0.3, 0.55, 1.0), 0.1, emit=(0.35, 0.6, 1.0), emit_str=6), 24, 'flama')
        tubo([(mx + 0.04, my, z + 0.01), (mx + 0.12, my + 0.03, z + 0.004), (mx + 0.22, my - 0.02, z + 0.004)], 0.006, mat('manguera', (0.85, 0.35, 0.1), 0.5), 'manguera')
    elif idx == 2:  # ---------- telescopio refractor antiguo ----------
        laton = mat('laton', (0.85, 0.62, 0.3), 0.22, 1.0)
        mad = mat('maderaTel', (0.25, 0.12, 0.05), 0.5)
        cx, cy, cz = x, y, z + 0.36   # montura
        # trípode de madera
        for a in (90, 210, 330):
            r = math.radians(a)
            tubo([(cx, cy, cz - 0.02), (cx + 0.2 * math.cos(r), cy + 0.2 * math.sin(r), z + 0.005)], 0.012, mad, 'pata')
            box((cx + 0.2 * math.cos(r), cy + 0.2 * math.sin(r), z + 0.006), (0.03, 0.03, 0.012), laton)
        cyl((cx, cy, cz - 0.03), 0.035, 0.05, laton, 32)
        box((cx, cy, cz + 0.02), (0.05, 0.05, 0.05), laton, 0.008)
        # tubo de latón con anillos
        ang = math.radians(62)
        d = Vector((0, math.sin(ang) * 0, 0))
        perfil = [(0.0, -0.2), (0.022, -0.2), (0.022, -0.17), (0.03, -0.165), (0.03, 0.2), (0.036, 0.205), (0.036, 0.24), (0.034, 0.24), (0.0, 0.24)]
        t = torno(perfil, (cx, cy, cz + 0.06), laton, 40, 'tuboTel'); rot_obj(t, ang, 0, math.radians(70))
        for zz in (-0.08, 0.05, 0.16):
            a2 = torno([(0.0, zz - 0.008), (0.033, zz - 0.008), (0.033, zz + 0.008), (0.0, zz + 0.008)], (cx, cy, cz + 0.06), mad, 40, 'aroTel'); rot_obj(a2, ang, 0, math.radians(70))
        lente = torno([(0.0, 0.239), (0.032, 0.239), (0.0, 0.244)], (cx, cy, cz + 0.06), mat('lenteAzul', (0.2, 0.35, 0.6), 0.02, 0.6), 40, 'lente'); rot_obj(lente, ang, 0, math.radians(70))
        oc = torno([(0.0, -0.26), (0.012, -0.26), (0.012, -0.2), (0.0, -0.2)], (cx, cy, cz + 0.06), negro, 24, 'ocular'); rot_obj(oc, ang, 0, math.radians(70))
        # buscador pequeño
        bu = torno([(0.0, -0.06), (0.01, -0.06), (0.01, 0.08), (0.0, 0.08)], (cx, cy, cz + 0.06), laton, 20, 'buscador'); bu.rotation_euler = (ang, 0, math.radians(70)); bu.location = (cx + 0.01, cy - 0.04, cz + 0.11)
    elif idx == 3:  # ---------- foco de Edison con circuito ----------
        laton = mat('laton', (0.85, 0.62, 0.3), 0.22, 1.0)
        mad = mat('maderaEle', (0.5, 0.3, 0.14), 0.45)
        box((x, y, z + 0.015), (0.56, 0.3, 0.03), mad, 0.008)
        # portafoco y foco
        fx, fy = x - 0.12, y + 0.02
        torno([(0.0, 0.03), (0.045, 0.03), (0.045, 0.07), (0.03, 0.08), (0.0, 0.08)], (fx, fy, z), negro, 32, 'socket')
        rosca = [(0.0, 0.08)] + [(0.024 if k % 2 == 0 else 0.027, 0.08 + k * 0.006) for k in range(9)] + [(0.0, 0.134)]
        torno(rosca, (fx, fy, z), laton, 32, 'rosca')
        bulbo = [(0.0, 0.13), (0.026, 0.13), (0.03, 0.15), (0.06, 0.2), (0.075, 0.25), (0.072, 0.3), (0.055, 0.34), (0.025, 0.36), (0.0, 0.365)]
        torno(bulbo, (fx, fy, z), mat('vidrioFoco', (1.0, 0.97, 0.9), 0.02, trans=1.0), 48, 'bulbo')
        torno([(0.0, 0.13), (0.008, 0.13), (0.004, 0.22), (0.0, 0.22)], (fx, fy, z), mat('vidrioVastago', (0.95, 0.97, 1.0), 0.05, trans=1.0), 16, 'vastago')
        fil = mat('filamento', (1.0, 0.6, 0.2), 0.3, emit=(1.0, 0.55, 0.15), emit_str=25)
        pts = [(fx - 0.03, fy, z + 0.22)] + [(fx - 0.03 + k * 0.01, fy + (0.008 if k % 2 else -0.008), z + 0.255 + (0.012 if k % 2 else 0)) for k in range(7)] + [(fx + 0.03, fy, z + 0.22)]
        tubo(pts, 0.0022, fil, 'filamento')
        for s in (-1, 1): tubo([(fx + s * 0.004, fy, z + 0.2), (fx + s * 0.03, fy, z + 0.22)], 0.0012, cromo, 'soporte')
        # pila grande
        px, py = x + 0.13, y + 0.06
        torno([(0.0, 0.03), (0.05, 0.03), (0.052, 0.035), (0.052, 0.2), (0.05, 0.205), (0.0, 0.205)], (px, py, z), mat('pilaCuerpo', (0.08, 0.08, 0.1), 0.3), 40, 'pila')
        torno([(0.0, 0.08), (0.0525, 0.08), (0.0525, 0.16), (0.0, 0.16)], (px, py, z), mat('pilaEtiqueta', (0.95, 0.55, 0.05), 0.35), 40, 'etiqueta')
        cyl((px, py, z + 0.213), 0.016, 0.016, cromo, 24)
        box((px + 0.03, py, z + 0.211), (0.02, 0.012, 0.012), cromo)
        # interruptor de cuchilla
        sx, sy = x + 0.02, y - 0.08
        box((sx, sy, z + 0.04), (0.16, 0.06, 0.02), mat('pizarra', (0.15, 0.16, 0.18), 0.4), 0.004)
        for dx in (-0.055, 0.055): cyl((sx + dx, sy, z + 0.065), 0.01, 0.03, laton, 16)
        pal = box((sx - 0.005, sy, z + 0.11), (0.11, 0.012, 0.006), cromo); pal.rotation_euler = (0, math.radians(-35), 0)
        cyl((sx + 0.05, sy, z + 0.135), 0.009, 0.05, negro, 16)
        # cables rojo y negro
        rojo_c = mat('cableRojo', (0.85, 0.08, 0.06), 0.4); negro_c = mat('cableNegro', (0.05, 0.05, 0.05), 0.4)
        tubo([(px + 0.03, py, z + 0.22), (px + 0.08, py - 0.08, z + 0.12), (sx + 0.06, sy, z + 0.07)], 0.004, rojo_c, 'cable1')
        tubo([(sx - 0.055, sy, z + 0.07), (fx - 0.02, fy - 0.08, z + 0.04), (fx - 0.04, fy, z + 0.06)], 0.004, rojo_c, 'cable2')
        tubo([(px - 0.05, py, z + 0.05), (px - 0.12, py + 0.05, z + 0.035), (fx + 0.04, fy, z + 0.06)], 0.004, negro_c, 'cable3')
    else:           # ---------- computadora antigua ----------
        beige = mat('plasticoBeige', (0.82, 0.78, 0.66), 0.45)
        beige2 = mat('plasticoBeige2', (0.74, 0.7, 0.58), 0.5)
        # gabinete y monitor de tubo
        box((x, y + 0.05, z + 0.045), (0.42, 0.32, 0.09), beige, 0.012)
        box((x + 0.12, y - 0.111, z + 0.045), (0.12, 0.003, 0.012), mat('ranura', (0.1, 0.1, 0.1), 0.5))
        box((x - 0.15, y - 0.111, z + 0.05), (0.015, 0.003, 0.015), mat('ledVerde', (0.2, 1, 0.3), 0.3, emit=(0.2, 1, 0.3), emit_str=4))
        box((x, y + 0.06, z + 0.24), (0.34, 0.26, 0.3), beige, 0.03)        # frente del monitor
        box((x, y + 0.2, z + 0.23), (0.26, 0.16, 0.22), beige2, 0.04)        # parte de atrás (tubo)
        box((x, y - 0.072, z + 0.245), (0.27, 0.01, 0.21), mat('marcoPant', (0.2, 0.2, 0.2), 0.4), 0.02)
        p = bpy.ops.mesh.primitive_plane_add(size=1, location=(x, y - 0.079, z + 0.245), rotation=(math.radians(90), 0, 0)); pl = bpy.context.object
        pl.scale = (0.245, 0.185, 1); sd = pl.modifiers.new('s', 'SUBSURF'); sd.levels = 2; sd.subdivision_type = 'SIMPLE'
        pl.data.materials.append(mat('pantallaCRT', (0.02, 0.08, 0.04), 0.15, emit=(0.02, 0.12, 0.05), emit_str=1.5))
        verde = mat('textoCRT', (0.3, 1, 0.45), 0.3, emit=(0.3, 1, 0.45), emit_str=4)
        for k, linea in enumerate(('> HOLA, EXPLORADOR', '> 10 PRINT "CIENCIA"', '> RUN', '> _')):
            t = text(linea, (x - 0.105, y - 0.081, z + 0.31 - k * 0.04), 0.024, verde, (math.radians(90), 0, 0), 'Fredoka.ttf'); t.data.align_x = 'LEFT'
        # teclado con teclas
        kx, ky, kz = x, y - 0.26, z
        box((kx, ky, kz + 0.012), (0.4, 0.14, 0.024), beige, 0.008)
        tecla = mat('teclas', (0.9, 0.87, 0.78), 0.5); tecla2 = mat('teclasOscuras', (0.55, 0.52, 0.45), 0.5)
        for fila in range(4):
            for col in range(13):
                box((kx - 0.18 + col * 0.03, ky - 0.045 + fila * 0.028, kz + 0.03), (0.024, 0.022, 0.014), tecla2 if col in (0, 12) else tecla, 0.003)
        box((kx, ky - 0.06 + 0.0, kz + 0.03), (0.0, 0.0, 0.0), tecla)
        box((kx, ky - 0.073, kz + 0.03), (0.16, 0.018, 0.012), tecla, 0.003)  # barra espaciadora
        # disquete
        dx, dy = x + 0.27, y - 0.2
        box((dx, dy, z + 0.003), (0.09, 0.094, 0.004), mat('disquete', (0.1, 0.25, 0.7), 0.4), 0.002)
        box((dx, dy + 0.032, z + 0.006), (0.05, 0.03, 0.002), cromo)
        box((dx, dy - 0.02, z + 0.006), (0.07, 0.045, 0.002), mat('etiquetaDisq', (0.97, 0.97, 0.95), 0.6))
