import bpy, sys, json, math, os
from mathutils import Vector
SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'museo_blender.py')
OUTDIR = sys.argv[sys.argv.index('--') + 1]
s = open(SRC).read()
s = s[:s.index("sc.render.engine = 'CYCLES'")]
s = s.replace("    HOT.append((CUR[0], 'p:' + archivo, pts))", "    HOT.append((CUR[0], 'p:' + archivo, pts)); CUADROS.append((CUR[0], archivo, nombre, (x, y, 2.45), normal))")
sys.argv = ['x', '--', OUTDIR + '/tmp.png', 'recorrido']
G = {'CUADROS': [], '__name__': '__main__'}
exec(compile(s, SRC, 'exec'), G)
CUADROS = G['CUADROS']; W, D, H = G['W'], G['D'], G['H']
sc = bpy.context.scene
# fuera luces y cámaras
for o in list(bpy.data.objects):
    if o.type in ('LIGHT', 'CAMERA'): bpy.data.objects.remove(o, do_unlink=True)
# todo a malla (aplica modificadores y textos)
bpy.ops.object.select_all(action='DESELECT')
for o in bpy.data.objects:
    o.hide_set(False); o.hide_render = False; o.select_set(True)
bpy.context.view_layer.objects.active = bpy.data.objects[0]
for o in bpy.data.objects:
    if o.type == 'FONT':
        o.data.resolution_u = 2; o.data.extrude = 0.0; o.data.bevel_depth = 0.0
bpy.ops.object.convert(target='MESH')
for o in bpy.data.objects:
    if o.type == 'MESH' and len(o.data.polygons) > 3000:
        dm = o.modifiers.new('d', 'DECIMATE'); dm.ratio = 0.35
        bpy.context.view_layer.objects.active = o; bpy.ops.object.modifier_apply(modifier='d')
# obstáculos 2D (en coordenadas de three: x, z = -y)
obs = []
for o in bpy.data.objects:
    if o.type != 'MESH' or not o.data.vertices: continue
    vs = [o.matrix_world @ v.co for v in o.data.vertices]
    z0, z1 = min(v.z for v in vs), max(v.z for v in vs)
    if z1 < 0.15 or z0 > 1.7: continue
    x0, x1 = min(v.x for v in vs), max(v.x for v in vs); y0, y1 = min(v.y for v in vs), max(v.y for v in vs)
    if (x1 - x0) > 40 or (y1 - y0) > 40: continue
    obs.append([round(x0, 3), round(-y1, 3), round(x1, 3), round(-y0, 3)])
# unir por material
grupos = {}
for o in bpy.data.objects:
    if o.type != 'MESH': continue
    m = o.data.materials[0].name if o.data.materials else 'none'
    grupos.setdefault(m, []).append(o)
for m, lst in grupos.items():
    if len(lst) < 2: continue
    bpy.ops.object.select_all(action='DESELECT')
    for o in lst: o.select_set(True)
    bpy.context.view_layer.objects.active = lst[0]
    bpy.ops.object.join()
    lst[0].name = 'm_' + m
print('OBJETOS', len(bpy.data.objects))
oy0 = 6.2
salas = [{'nombre': n, 'color': c, 'y0': -(oy0 + i * (D + 0.2)), 'y1': -(oy0 + i * (D + 0.2) + D)} for i, (n, c) in enumerate(G['SALAS'])]
cu = [{'sala': int(v[4:]), 'id': a, 'nombre': n, 'pos': [p[0], p[2], -p[1]], 'normal': [nm[0], nm[2], -nm[1]]} for v, a, n, p, nm in CUADROS]
json.dump({'obstaculos': obs, 'cuadros': cu, 'salas': salas, 'W': W, 'D': D, 'H': H}, open(OUTDIR + '/museo.json', 'w'), ensure_ascii=False)
bpy.ops.export_scene.gltf(filepath=OUTDIR + '/museo.glb', export_format='GLB', export_apply=True, export_image_format='JPEG', export_lights=False, export_cameras=False, export_draco_mesh_compression_enable=False, export_normals=True)
