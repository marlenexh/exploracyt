import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import props, fondos, spec
OUT = sys.argv[1]; os.makedirs(OUT, exist_ok=True)
ZATI = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'assets', 'zati.png')

def escena(lugar, params, objs, W, H):
    body = fondos.F[lugar](W, H, **params)
    for nombre, args, x, y, s in objs:
        if W > 900 and x < 900:   # fondos anchos: coordenadas pensadas para 640
            pass
        body += props.g(x, y, s, props.P[nombre](*args))
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">{props.DEFS}{body}</svg>'

# ---------------- atuendos de Zati ----------------
W, H = 1021, 1516
TORSO = 'M449 870 Q630 820 817 855 L870 1275 Q650 1310 430 1290 Z'
def atuendo(a):
    c = a['color']; base = a['base']; atras = ''; frente = ''
    if base in ('bata', 'medica'):
        frente += f'<path d="{TORSO}" fill="#fdfdfd" stroke="#b0bec5" stroke-width="10"/><path d="M540 860 L635 1010 L735 850" stroke="#b0bec5" stroke-width="12" fill="none"/><line x1="635" y1="1010" x2="640" y2="1290" stroke="#cfd8dc" stroke-width="8"/>'
        frente += f'<rect x="690" y="1090" width="110" height="80" rx="10" fill="none" stroke="#b0bec5" stroke-width="8"/><rect x="715" y="1070" width="14" height="60" rx="5" fill="{c}"/><rect x="740" y="1075" width="14" height="55" rx="5" fill="#fbc02d"/>'
        frente += f'<path d="M449 870 Q630 820 817 855 L825 905 Q630 870 445 920 Z" fill="{c}" opacity=".9"/>'
        if base == 'medica':
            frente += '<path d="M560 880 Q560 1080 640 1100 Q720 1080 720 880" stroke="#37474f" stroke-width="16" fill="none"/><path d="M640 1100 V1170" stroke="#37474f" stroke-width="16"/><circle cx="640" cy="1190" r="30" fill="#cfd8dc" stroke="#546e7a" stroke-width="10"/>'
    elif base == 'campo':
        frente += f'<path d="{TORSO}" fill="{c}" stroke="#00000033" stroke-width="8"/><line x1="640" y1="850" x2="645" y2="1290" stroke="#00000055" stroke-width="10"/>'
        for x in (520, 720): frente += f'<rect x="{x-65}" y="1050" width="130" height="95" rx="12" fill="#00000030"/><rect x="{x-65}" y="1050" width="130" height="28" rx="8" fill="#00000040"/>'
    elif base == 'casco':
        frente += f'<path d="{TORSO}" fill="{c}"/><path d="M438 1040 Q640 1010 850 1030 L856 1075 Q640 1055 434 1085Z" fill="#fff59d"/><path d="M430 1170 Q640 1140 862 1160 L866 1205 Q640 1185 428 1215Z" fill="#fff59d"/><line x1="640" y1="850" x2="645" y2="1290" stroke="#00000055" stroke-width="10"/>'
    elif base == 'espacial':
        frente += f'<path d="{TORSO}" fill="#f5f5f5" stroke="#90a4ae" stroke-width="10"/><rect x="540" y="980" width="200" height="110" rx="16" fill="#37474f"/>'
        frente += ''.join(f'<circle cx="{585+k*55}" cy="1035" r="20" fill="{col}"/>' for k, col in enumerate(('#e53935', '#43a047', '#fdd835')))
        frente += f'<circle cx="490" cy="1000" r="40" fill="{c}"/><path d="M400 845 Q640 790 880 840 L885 900 Q640 850 395 905Z" fill="#b0bec5"/>'
    elif base == 'tecnologia':
        frente += f'<path d="{TORSO}" fill="{c}" opacity=".92"/><path d="M560 850 L610 1000 M720 850 L670 1000" stroke="#fff" stroke-width="10"/>'
        frente += '<rect x="575" y="990" width="130" height="110" rx="14" fill="#fff" stroke="#90a4ae" stroke-width="6"/><rect x="595" y="1010" width="42" height="42" rx="6" fill="#64b5f6"/><rect x="645" y="1015" width="45" height="10" fill="#90a4ae"/><rect x="645" y="1040" width="35" height="10" fill="#90a4ae"/>'
    elif base == 'limpio':
        frente += f'<path d="{TORSO}" fill="#fafafa" stroke="#cfd8dc" stroke-width="10"/><path d="M640 850 V1290" stroke="#e0e0e0" stroke-width="8"/><rect x="560" y="1000" width="160" height="30" rx="10" fill="{c}"/>'
        atras += '<ellipse cx="640" cy="480" rx="430" ry="440" fill="#f5f5f5" stroke="#cfd8dc" stroke-width="12"/>'
        frente += '<rect x="780" y="590" width="210" height="150" rx="60" fill="#e3f2fd" stroke="#90caf9" stroke-width="8"/><path d="M800 640 h170 M800 680 h170" stroke="#bbdefb" stroke-width="6"/>'
    s = a['sombrero']
    casco = lambda col: f'<path d="M380 280 A255 150 0 0 1 890 280 Z" fill="{col}"/><rect x="330" y="265" width="610" height="48" rx="24" fill="{col}" stroke="#00000033" stroke-width="6"/><rect x="615" y="140" width="40" height="140" rx="14" fill="#ffffff55"/>'
    if s and s.startswith('casco'):
        col = {'casco_verde': '#558b2f', 'casco_naranja': '#fb8c00', 'casco_blanco': '#fafafa', 'casco_amarillo': '#fdd835', 'casco_azul': '#1e88e5', 'casco_verde_claro': '#26a69a'}[s]
        frente += casco(col)
    elif s == 'explorador':
        frente += '<ellipse cx="635" cy="270" rx="400" ry="60" fill="#c8a675"/><path d="M430 270 Q440 110 635 105 Q830 110 840 270 Z" fill="#e0c38f"/><rect x="432" y="225" width="406" height="38" fill="#2e7d32"/>'
    elif s in ('cofia', 'redecilla', 'capucha'):
        col = {'cofia': '#f8bbd0', 'redecilla': '#ffffff', 'capucha': '#fafafa'}[s]
        frente += f'<path d="M400 300 Q400 110 640 100 Q880 110 880 300 Q640 250 400 300Z" fill="{col}" stroke="#00000022" stroke-width="8"/>'
        if s == 'redecilla':
            frente += ''.join(f'<path d="M{430+k*50} 290 Q{460+k*50} 170 {500+k*50} 120" stroke="#cfd8dc" stroke-width="4" fill="none"/>' for k in range(8))
    elif s == 'mascarilla':
        frente += '<path d="M780 600 Q880 560 985 600 L980 720 Q880 760 785 720 Z" fill="#81d4fa" stroke="#4fc3f7" stroke-width="6"/><path d="M790 650 Q880 630 975 650 M790 690 Q880 670 975 690" stroke="#b3e5fc" stroke-width="6" fill="none"/><path d="M780 610 L620 560 M785 710 L640 700" stroke="#e1f5fe" stroke-width="8"/>'
    elif s == 'lentes':
        frente += '<line x1="420" y1="255" x2="860" y2="255" stroke="#455a64" stroke-width="18"/>' + ''.join(f'<rect x="{x-75}" y="210" width="150" height="90" rx="40" fill="#81d4faaa" stroke="#455a64" stroke-width="16"/>' for x in (545, 730))
    elif s == 'lupa_cabeza':
        frente += '<path d="M400 300 Q640 180 880 300" stroke="#37474f" stroke-width="26" fill="none"/><circle cx="830" cy="360" r="70" fill="#b3e5fcaa" stroke="#37474f" stroke-width="16"/>'
    elif s and s.startswith('gorra'):
        col = {'gorra_verde': '#2e7d32', 'gorra_rosa': '#ec407a', 'gorra_verde_claro': '#7cb342'}[s]
        frente += f'<path d="M420 290 Q420 120 640 110 Q860 120 870 290 Z" fill="{col}"/><path d="M820 280 Q960 270 1010 310 Q900 330 800 310 Z" fill="{col}" stroke="#00000033" stroke-width="6"/><circle cx="640" cy="115" r="18" fill="{col}" stroke="#00000033" stroke-width="4"/>'
    elif s in ('audifonos', 'audifonos_grandes'):
        k = 1.25 if s == 'audifonos_grandes' else 1
        frente += f'<path d="M300 480 Q320 120 640 120 Q960 120 975 480" stroke="#37474f" stroke-width="{40*k}" fill="none"/>' + ''.join(f'<rect x="{x-55*k}" y="{420}" width="{110*k}" height="{150*k}" rx="{45*k}" fill="{c}" stroke="#263238" stroke-width="10"/>' for x in (300, 975))
    elif s == 'gafete':
        pass
    elif s in ('sudadera', 'capucha_oscura'):
        col = c if s == 'sudadera' else '#263238'
        atras += f'<path d="M260 700 Q180 260 640 180 Q1020 240 990 700 Q640 900 260 700Z" fill="{col}"/>'
        frente += f'<path d="M440 860 Q640 930 830 850 L870 1275 Q650 1310 430 1290 Z" fill="{col}"/><path d="M600 900 v80 M680 900 v80" stroke="#fff" stroke-width="8"/>'
    if base == 'espacial' and a.get('burbuja', True) and a['nombre'].startswith('traje'):
        atras += '<circle cx="633" cy="500" r="449" fill="#90caf933"/>'
        frente += '<circle cx="633" cy="500" r="449" fill="none" stroke="#ffffffdd" stroke-width="22"/><path d="M330 330 A380 380 0 0 1 560 140" stroke="#ffffffaa" stroke-width="28" fill="none"/>'
    item = props.g(700, 820, 2.6, props.P[a['item']]())
    return (f'<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="{W}" height="{H}" viewBox="0 0 {W} {H}">{props.DEFS}'
            f'{atras}<image href="file://{ZATI}" width="{W}" height="{H}"/>{frente}{item}</svg>')

trabajos = []
for nombre, d in spec.S.items():
    sl = d['slug']
    lugar, params, objs = d['equipa']
    trabajos.append((f'{sl}_fondo', escena(lugar, params, objs, 1600, 900), 1600, 900))
    for i, (lugar, params, objs) in enumerate(d['v']):
        trabajos.append((f'{sl}_v{i+1}', escena(lugar, params, objs, 640, 640), 640, 640))
    trabajos.append((f'{sl}_zati', atuendo(d['atuendo']), W, H))
for n, svg, w, h in trabajos:
    open(os.path.join(OUT, n + '.svg'), 'w').write(svg)
json.dump([[n, w, h] for n, _, w, h in trabajos], open(os.path.join(OUT, 'lista.json'), 'w'))
print(len(trabajos))
