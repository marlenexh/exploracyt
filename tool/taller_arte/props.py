# Librería de dibujos (SVG) para las escenas de las profesiones.
import random, math
DEFS = '''<defs>
<filter id="sb" x="-30%" y="-30%" width="160%" height="160%"><feDropShadow dx="0" dy="3" stdDeviation="3" flood-color="#000" flood-opacity=".28"/></filter>
<filter id="glow" x="-50%" y="-50%" width="200%" height="200%"><feGaussianBlur stdDeviation="4"/></filter>
<linearGradient id="vid" x1="0" x2="1"><stop offset="0" stop-color="#e3f4ff" stop-opacity=".55"/><stop offset=".5" stop-color="#fff" stop-opacity=".85"/><stop offset="1" stop-color="#cbe6f7" stop-opacity=".5"/></linearGradient>
<linearGradient id="met" x1="0" x2="1"><stop offset="0" stop-color="#8a97a3"/><stop offset=".45" stop-color="#eef2f5"/><stop offset="1" stop-color="#7b8793"/></linearGradient>
<linearGradient id="mad" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#c58d55"/><stop offset="1" stop-color="#8e5a2c"/></linearGradient>
<linearGradient id="pant" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#1d2b3a"/><stop offset="1" stop-color="#0d1620"/></linearGradient>
<radialGradient id="brillo"><stop offset="0" stop-color="#fff" stop-opacity=".9"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></radialGradient>
</defs>'''

def g(x, y, s, body, sombra=True):
    return f'<g transform="translate({x},{y}) scale({s})" {"filter=\"url(#sb)\"" if sombra else ""}>{body}</g>'

# ---------------- objetos (dibujados en una caja de 100x100) ----------------
def micro(c='#f3f3f1'):
    return f'''<rect x="18" y="86" width="64" height="12" rx="5" fill="{c}" stroke="#bbb"/>
<path d="M60 86 C72 70 74 44 60 26" stroke="{c}" stroke-width="12" fill="none" stroke-linecap="round"/>
<path d="M60 86 C72 70 74 44 60 26" stroke="#c9c9c6" stroke-width="2" fill="none"/>
<rect x="26" y="58" width="40" height="6" rx="2" fill="#222"/><rect x="34" y="55" width="22" height="3" fill="#bfe3f5"/>
<rect x="38" y="30" width="12" height="22" rx="3" fill="url(#met)"/><rect x="41" y="50" width="6" height="7" fill="#888"/>
<rect x="34" y="8" width="11" height="26" rx="3" fill="#2a2a2a" transform="rotate(-20 40 20)"/>
<circle cx="70" cy="60" r="6" fill="#333"/><circle cx="70" cy="60" r="3" fill="url(#met)"/>
<circle cx="46" cy="74" r="4" fill="#fff6c8" filter="url(#glow)"/>'''

def matraz(col='#3fbf6a'):
    return f'''<path d="M40 8 h20 v6 h-3 v22 l26 46 q4 10 -8 10 h-50 q-12 0 -8 -10 l26 -46 v-22 h-3z" fill="url(#vid)" stroke="#9fc3d8" stroke-width="2"/>
<path d="M27 66 h46 l8 16 q3 8 -7 8 h-48 q-10 0 -7 -8z" fill="{col}" opacity=".85"/>
<circle cx="44" cy="76" r="3" fill="#fff" opacity=".7"/><circle cx="54" cy="70" r="2" fill="#fff" opacity=".7"/>
<rect x="45" y="12" width="3" height="40" fill="#fff" opacity=".6"/>'''

def tubos(cols=('#e53935', '#fbc02d', '#43a047', '#7e57c2')):
    t = '<rect x="6" y="56" width="88" height="8" rx="2" fill="url(#mad)"/><rect x="6" y="88" width="88" height="8" rx="2" fill="url(#mad)"/><rect x="8" y="56" width="6" height="40" fill="#8e5a2c"/><rect x="86" y="56" width="6" height="40" fill="#8e5a2c"/>'
    for i, c in enumerate(cols):
        x = 20 + i * 18
        t += f'<rect x="{x}" y="14" width="12" height="72" rx="6" fill="url(#vid)" stroke="#9fc3d8" stroke-width="1.5"/><rect x="{x+1.5}" y="{46 - i*6}" width="9" height="{38 + i*6}" rx="4.5" fill="{c}" opacity=".9"/>'
    return t

def petri(col='#f2c14e'):
    return f'''<ellipse cx="50" cy="60" rx="42" ry="16" fill="#d9eef8" stroke="#9fc3d8" stroke-width="2"/>
<ellipse cx="50" cy="56" rx="38" ry="13" fill="#f6e7b4"/>
{"".join(f'<circle cx="{28+k*9}" cy="{52+(k%3)*3}" r="{2.5+(k%2)*1.5}" fill="{col}"/>' for k in range(6))}
<ellipse cx="50" cy="50" rx="42" ry="16" fill="url(#vid)" opacity=".6"/>'''

def pantalla(tipo, col='#4fc3f7'):
    s = ''
    if tipo == 'codigo':
        for k in range(7):
            s += f'<rect x="{8 + (k%3)*6}" y="{8+k*9}" width="{30 + (k*13)%40}" height="4" rx="2" fill="{["#4fc3f7","#ffd54f","#a5d6a7","#f48fb1"][k%4]}"/>'
    elif tipo == 'grafica':
        for k in range(6):
            h = [20, 34, 28, 46, 40, 56][k]
            s += f'<rect x="{10+k*13}" y="{70-h}" width="9" height="{h}" rx="2" fill="{["#4fc3f7","#81c784","#ffb74d"][k%3]}"/>'
        s += '<polyline points="12,52 26,40 40,44 54,26 68,30 82,14" fill="none" stroke="#fff" stroke-width="2.5"/>'
    elif tipo == 'red':
        pts = [(18, 20), (18, 40), (18, 60), (50, 14), (50, 38), (50, 62), (82, 38)]
        for a in pts[:3]:
            for b in pts[3:6]: s += f'<line x1="{a[0]}" y1="{a[1]}" x2="{b[0]}" y2="{b[1]}" stroke="#80deea" stroke-width="1.2"/>'
        for b in pts[3:6]: s += f'<line x1="{b[0]}" y1="{b[1]}" x2="82" y2="38" stroke="#80deea" stroke-width="1.2"/>'
        for x, y in pts: s += f'<circle cx="{x}" cy="{y}" r="5" fill="#ff80ab"/>'
    elif tipo == 'adn':
        for k in range(12):
            y = 8 + k * 5.5; dx = 18 * math.sin(k * 0.7)
            s += f'<line x1="{50-dx}" y1="{y}" x2="{50+dx}" y2="{y}" stroke="#fff" stroke-width="1.2" opacity=".6"/><circle cx="{50-dx}" cy="{y}" r="3" fill="#4fc3f7"/><circle cx="{50+dx}" cy="{y}" r="3" fill="#f06292"/>'
    elif tipo == 'juego':
        s += '<rect x="0" y="0" width="100" height="74" fill="#6ec6ff"/><rect x="0" y="58" width="100" height="16" fill="#66bb6a"/><rect x="30" y="40" width="22" height="6" fill="#8d6e63"/><rect x="64" y="30" width="22" height="6" fill="#8d6e63"/>'
        s += '<rect x="14" y="44" width="10" height="14" rx="3" fill="#ff7043"/><circle cx="19" cy="40" r="5" fill="#ffcc80"/><circle cx="74" cy="24" r="4" fill="#ffd54f"/>'
    elif tipo == 'escudo':
        s += '<path d="M50 8 l28 10 v20 q0 22 -28 32 q-28 -10 -28 -32 v-20z" fill="#43a047"/><path d="M38 38 l9 9 l17 -18" stroke="#fff" stroke-width="6" fill="none" stroke-linecap="round"/>'
    elif tipo == 'tabla':
        for r in range(6):
            for k in range(4): s += f'<rect x="{8+k*22}" y="{8+r*10}" width="20" height="8" fill="{"#90caf9" if r == 0 else "#eceff1"}"/>'
    elif tipo == 'circuito':
        s += '<path d="M14 20 h30 v20 h20 v-14 h22 M14 56 h40 v-16 M64 40 v22 h22" stroke="#69f0ae" stroke-width="2.5" fill="none"/>' + ''.join(f'<circle cx="{x}" cy="{y}" r="3.5" fill="#ffd54f"/>' for x, y in ((14, 20), (44, 40), (86, 26), (14, 56), (86, 62)))
    elif tipo == 'rayosx':
        s += '<rect width="100" height="74" fill="#0b1a26"/><ellipse cx="34" cy="40" rx="15" ry="26" fill="#9ab" opacity=".55"/><ellipse cx="66" cy="40" rx="15" ry="26" fill="#9ab" opacity=".55"/>' + ''.join(f'<path d="M22 {20+k*9} q28 6 56 0" stroke="#dde" stroke-width="2" fill="none" opacity=".7"/>' for k in range(5)) + '<circle cx="70" cy="46" r="7" fill="none" stroke="#ff5252" stroke-width="2.5"/>'
    elif tipo == 'personaje':
        s += '<rect width="100" height="74" fill="#fff8e1"/><circle cx="50" cy="24" r="12" fill="#ffcc80" stroke="#5d4037" stroke-width="2"/><rect x="38" y="36" width="24" height="24" rx="6" fill="#7e57c2" stroke="#5d4037" stroke-width="2"/><path d="M20 66 q14 -10 24 0" stroke="#90a4ae" stroke-width="2" fill="none"/><rect x="70" y="50" width="20" height="16" fill="none" stroke="#90a4ae" stroke-width="1.5"/>'
    elif tipo == 'clima':
        s += '<circle cx="26" cy="26" r="12" fill="#ffd54f"/><path d="M48 40 q4 -14 18 -10 q12 -6 18 8 q10 2 6 12 h-42 q-8 -4 0 -10z" fill="#eceff1"/>' + ''.join(f'<line x1="{54+k*8}" y1="52" x2="{50+k*8}" y2="62" stroke="#4fc3f7" stroke-width="2.5"/>' for k in range(4))
    elif tipo == 'simulacion':
        s += '<polyline points="8,60 20,50 30,54 42,34 54,38 66,18 80,22 92,10" fill="none" stroke="#ffd54f" stroke-width="3"/><path d="M60 52 l10 -22 l10 22z" fill="#eceff1"/><rect x="66" y="52" width="8" height="10" fill="#ff7043"/>'
    elif tipo == 'planos':
        s += '<rect width="100" height="74" fill="#1565c0"/>' + ''.join(f'<line x1="{k*10}" y1="0" x2="{k*10}" y2="74" stroke="#fff" stroke-width=".4" opacity=".4"/>' for k in range(11)) + '<rect x="16" y="14" width="40" height="30" fill="none" stroke="#fff" stroke-width="2"/><rect x="56" y="14" width="26" height="46" fill="none" stroke="#fff" stroke-width="2"/><circle cx="36" cy="29" r="4" fill="none" stroke="#ffd54f" stroke-width="2"/>'
    elif tipo == 'alerta':
        s += '<rect width="100" height="74" fill="#2b0d10"/><path d="M50 10 l30 52 h-60z" fill="#ff5252"/><rect x="47" y="28" width="6" height="18" fill="#fff"/><circle cx="50" cy="52" r="3.5" fill="#fff"/>'
    elif tipo == 'calificaciones':
        s += '<rect width="100" height="74" fill="#f1f8e9"/>' + ''.join(f'<rect x="10" y="{10+k*12}" width="50" height="7" rx="2" fill="#c5e1a5"/><text x="70" y="{17+k*12}" font-size="9" font-family="Arial" font-weight="bold" fill="#33691e">{[10,9,8,10,9][k]}</text>' for k in range(5))
    elif tipo == 'humedad':
        s += '<rect width="100" height="74" fill="#e0f7fa"/><path d="M30 14 q14 20 0 34 q-14 -14 0 -34z" fill="#29b6f6"/><rect x="52" y="20" width="36" height="8" rx="4" fill="#b2ebf2"/><rect x="52" y="20" width="24" height="8" rx="4" fill="#00acc1"/><text x="52" y="48" font-size="12" font-family="Arial" font-weight="bold" fill="#006064">68%</text>'
    elif tipo == 'nano':
        for r in range(5):
            for k in range(7): s += f'<circle cx="{12+k*13+(r%2)*6}" cy="{12+r*12}" r="5" fill="{"#80cbc4" if (r+k)%3 else "#ffab91"}"/>'
    return f'<g transform="translate(14,10) scale(.72)"><rect width="100" height="74" fill="url(#pant)"/>{s}</g>'

def pc(tipo='codigo'):
    return f'''<rect x="8" y="4" width="84" height="64" rx="5" fill="#2f3b45"/>{pantalla(tipo)}
<rect x="44" y="68" width="12" height="14" fill="#4a5863"/><rect x="28" y="82" width="44" height="6" rx="3" fill="#4a5863"/>
<rect x="18" y="90" width="64" height="7" rx="2" fill="#cfd8dc"/>'''

def laptop(tipo='codigo'):
    return f'''<rect x="12" y="10" width="76" height="52" rx="4" fill="#37474f"/><g transform="translate(-2,-2) scale(1.05)">{pantalla(tipo)}</g>
<path d="M4 64 h92 l-6 12 h-80z" fill="#b0bec5"/><rect x="40" y="66" width="20" height="3" rx="1.5" fill="#78909c"/>'''

def celular(tipo='juego'):
    return f'<rect x="30" y="4" width="40" height="84" rx="7" fill="#263238"/><g transform="translate(34,12) scale(.32,.88)">{pantalla(tipo).replace("translate(14,10) scale(.72)","scale(1)")}</g><circle cx="50" cy="82" r="2.5" fill="#90a4ae"/>'

def pizarron(texto='E = mc²', verde=True):
    fondo = '#2e5d43' if verde else '#fafafa'; tinta = '#f5f5f5' if verde else '#1e3a8a'
    return f'''<rect x="2" y="6" width="96" height="66" rx="3" fill="#8d6e63"/><rect x="6" y="10" width="88" height="58" fill="{fondo}"/>
<text x="50" y="36" text-anchor="middle" font-family="Comic Sans MS, Arial" font-size="13" fill="{tinta}">{texto}</text>
<path d="M14 50 q14 -8 26 0 t26 0 t22 0" stroke="{tinta}" stroke-width="1.5" fill="none" opacity=".7"/><rect x="60" y="68" width="16" height="4" fill="#eee"/>'''

def robot_brazo(col='#ff8f00'):
    return f'''<rect x="20" y="84" width="40" height="12" rx="3" fill="#455a64"/><circle cx="40" cy="80" r="10" fill="#607d8b"/>
<rect x="34" y="40" width="12" height="42" rx="6" fill="{col}" transform="rotate(20 40 80)"/><circle cx="54" cy="42" r="8" fill="#607d8b"/>
<rect x="50" y="20" width="10" height="34" rx="5" fill="{col}" transform="rotate(70 54 42)"/><circle cx="84" cy="32" r="6" fill="#607d8b"/>
<path d="M86 32 l10 -8 M86 32 l10 8" stroke="#37474f" stroke-width="4" stroke-linecap="round"/>'''

def protoboard(led='#ff1744'):
    holes = ''.join(f'<circle cx="{10+k*6}" cy="{46+r*6}" r="1.2" fill="#9e9e9e"/>' for k in range(14) for r in range(5))
    return f'''<rect x="4" y="40" width="92" height="40" rx="3" fill="#f5f5f5" stroke="#bdbdbd"/>{holes}
<path d="M30 52 C30 30 50 30 50 52" stroke="#2962ff" stroke-width="2" fill="none"/><rect x="58" y="46" width="12" height="5" fill="#d7ccc8"/>
<circle cx="76" cy="40" r="6" fill="{led}"/><circle cx="76" cy="40" r="12" fill="{led}" opacity=".35" filter="url(#glow)"/><line x1="74" y1="46" x2="74" y2="52" stroke="#999" stroke-width="1.5"/>'''

def multimetro():
    return '''<rect x="22" y="8" width="56" height="84" rx="8" fill="#fbc02d"/><rect x="28" y="14" width="44" height="22" rx="2" fill="#c5e1a5"/>
<text x="50" y="31" text-anchor="middle" font-family="Courier New" font-weight="bold" font-size="14" fill="#1b5e20">5.0V</text>
<circle cx="50" cy="58" r="13" fill="#333"/><rect x="48" y="45" width="4" height="12" fill="#fff"/>
<path d="M40 92 q-20 6 -30 -8" stroke="#e53935" stroke-width="3" fill="none"/><path d="M60 92 q20 6 30 -8" stroke="#222" stroke-width="3" fill="none"/>'''

def panel_solar():
    cells = ''.join(f'<rect x="{10+k*20}" y="{20+r*14}" width="18" height="12" fill="#1a3d7c" stroke="#8fb3ff" stroke-width=".8"/>' for k in range(4) for r in range(3))
    return f'<g transform="skewX(-14)"><rect x="8" y="18" width="84" height="46" fill="#cfd8dc"/>{cells}</g><rect x="40" y="64" width="6" height="28" fill="#78909c"/><rect x="28" y="90" width="30" height="6" fill="#78909c"/><circle cx="82" cy="10" r="6" fill="#ffd54f"/>'

def antena():
    return '''<path d="M50 4 L28 96 M50 4 L72 96" stroke="#b71c1c" stroke-width="3"/>''' + ''.join(f'<line x1="{50-22*k/9}" y1="{4+92*k/9}" x2="{50+22*k/9}" y2="{4+92*k/9}" stroke="#eceff1" stroke-width="2"/>' for k in range(1, 10)) + '''
<rect x="40" y="22" width="8" height="16" fill="#eceff1"/><rect x="54" y="30" width="8" height="16" fill="#eceff1"/>
<path d="M60 14 q8 -6 14 2 M64 8 q12 -8 20 4" stroke="#29b6f6" stroke-width="2.5" fill="none"/><circle cx="50" cy="4" r="3" fill="#f44336"/>'''

def fibra():
    return '''<circle cx="40" cy="60" r="28" fill="#ffca28" stroke="#f57f17" stroke-width="3"/><circle cx="40" cy="60" r="10" fill="#f57f17"/>
<path d="M66 50 C80 40 86 30 96 24" stroke="#fff59d" stroke-width="3" fill="none"/><circle cx="96" cy="24" r="4" fill="#fff" filter="url(#glow)"/>
<path d="M60 70 C78 74 86 66 96 70" stroke="#80d8ff" stroke-width="3" fill="none"/><circle cx="96" cy="70" r="4" fill="#e1f5fe" filter="url(#glow)"/>'''

def satelite():
    return '''<rect x="40" y="38" width="22" height="26" rx="3" fill="url(#met)"/><rect x="4" y="42" width="32" height="18" fill="#1a3d7c" stroke="#8fb3ff"/>
<rect x="66" y="42" width="32" height="18" fill="#1a3d7c" stroke="#8fb3ff"/><line x1="36" y1="51" x2="40" y2="51" stroke="#aaa" stroke-width="3"/><line x1="62" y1="51" x2="66" y2="51" stroke="#aaa" stroke-width="3"/>
<path d="M51 38 l0 -12 m-8 -4 q8 -8 16 0" stroke="#cfd8dc" stroke-width="2.5" fill="none"/>'''

def cohete():
    return '''<path d="M50 4 q18 18 16 56 h-32 q-2 -38 16 -56z" fill="#f5f5f5" stroke="#b0bec5"/><circle cx="50" cy="32" r="7" fill="#4fc3f7" stroke="#607d8b" stroke-width="2"/>
<path d="M34 50 l-14 22 h14z M66 50 l14 22 h-14z" fill="#e53935"/><path d="M40 60 q10 30 20 0" fill="#ff9800"/><path d="M44 62 q6 20 12 0" fill="#ffeb3b"/>'''

def ala():
    lines = ''.join(f'<path d="M0 {20+k*12} C30 {20+k*12} 40 {14+k*12 - (6 if k < 3 else -6)} 100 {20+k*12}" stroke="#b3e5fc" stroke-width="1.5" fill="none"/>' for k in range(6))
    return lines + '<path d="M16 52 C30 38 74 38 92 50 C74 56 34 58 16 52z" fill="url(#met)" stroke="#78909c"/>'

def telescopio():
    return '''<g transform="rotate(-28 50 50)"><rect x="8" y="40" width="74" height="16" rx="4" fill="#d4a24c"/><rect x="80" y="36" width="12" height="24" rx="3" fill="#b07a2a"/><rect x="2" y="44" width="8" height="8" fill="#333"/><rect x="30" y="38" width="6" height="20" fill="#5d4037"/></g>
<path d="M50 60 L30 96 M50 60 L70 96 M50 60 L52 96" stroke="#5d4037" stroke-width="4"/>'''

def galaxia():
    arms = ''.join(f'<ellipse cx="50" cy="50" rx="{40-k*6}" ry="{16-k*2}" fill="none" stroke="{["#b39ddb","#9575cd","#ce93d8","#f8bbd0","#fff"][k]}" stroke-width="{3-k*.4}" opacity=".8" transform="rotate({k*28} 50 50)"/>' for k in range(5))
    return arms + '<circle cx="50" cy="50" r="8" fill="#fff8e1" filter="url(#glow)"/><circle cx="50" cy="50" r="4" fill="#fff"/>'

def iman():
    return '''<path d="M20 20 v40 a30 30 0 0 0 60 0 v-40 h-18 v40 a12 12 0 0 1 -24 0 v-40z" fill="#e53935"/><rect x="20" y="14" width="18" height="12" fill="#cfd8dc"/><rect x="62" y="14" width="18" height="12" fill="#cfd8dc"/>
<path d="M29 10 q0 -8 0 -8 M71 10 v-8" stroke="#90a4ae" stroke-width="2"/>''' + ''.join(f'<circle cx="{34+k*8}" cy="{8-abs(k-2)*2}" r="1.6" fill="#555"/>' for k in range(5))

def laser(col='#ff1744'):
    return f'''<rect x="4" y="50" width="30" height="16" rx="3" fill="#37474f"/><rect x="30" y="54" width="6" height="8" fill="#90a4ae"/>
<line x1="36" y1="58" x2="96" y2="40" stroke="{col}" stroke-width="3"/><line x1="36" y1="58" x2="96" y2="40" stroke="{col}" stroke-width="9" opacity=".3" filter="url(#glow)"/>
<rect x="60" y="40" width="4" height="26" fill="#bbdefb" opacity=".8" transform="rotate(20 62 53)"/>'''

def atomo():
    orb = ''.join(f'<ellipse cx="50" cy="50" rx="42" ry="14" fill="none" stroke="#80deea" stroke-width="2" transform="rotate({k*60} 50 50)"/>' for k in range(3))
    return orb + '<circle cx="50" cy="50" r="9" fill="#ef5350"/><circle cx="55" cy="46" r="6" fill="#42a5f5"/><circle cx="92" cy="50" r="4" fill="#ffee58"/><circle cx="29" cy="14" r="4" fill="#ffee58"/><circle cx="29" cy="86" r="4" fill="#ffee58"/>'

def criostato():
    return '''<rect x="30" y="20" width="40" height="70" rx="8" fill="url(#met)" stroke="#78909c"/><rect x="36" y="30" width="28" height="20" rx="3" fill="#0d47a1"/>
<text x="50" y="44" text-anchor="middle" font-family="Courier New" font-size="9" font-weight="bold" fill="#80d8ff">-273°</text>
<path d="M50 6 v14" stroke="#90a4ae" stroke-width="5"/>''' + ''.join(f'<path d="M{24+k*18} {86-k*4} l4 -6 l4 6 l-4 6z" fill="#e1f5fe" opacity=".9"/>' for k in range(4))

def arbol_pino(col='#2e7d32'):
    return f'<rect x="45" y="70" width="10" height="26" fill="#6d4c41"/><path d="M50 4 l26 34 h-12 l18 22 h-14 l16 18 h-68 l16 -18 h-14 l18 -22 h-12z" fill="{col}"/><path d="M50 4 l26 34 h-12 l18 22 h-14 l16 18 h-34z" fill="#000" opacity=".12"/>'

def arbol(col='#43a047'):
    return f'<rect x="44" y="56" width="12" height="40" fill="#795548"/><circle cx="50" cy="38" r="28" fill="{col}"/><circle cx="32" cy="48" r="18" fill="{col}"/><circle cx="68" cy="48" r="18" fill="{col}"/><circle cx="58" cy="30" r="12" fill="#fff" opacity=".12"/>'

def tronco_cinta():
    return '<rect x="30" y="4" width="40" height="92" fill="#795548"/>' + ''.join(f'<path d="M{34+k*8} 8 v84" stroke="#5d4037" stroke-width="1.5" opacity=".6"/>' for k in range(4)) + '<rect x="26" y="46" width="48" height="8" rx="2" fill="#fdd835"/>' + ''.join(f'<line x1="{30+k*5}" y1="46" x2="{30+k*5}" y2="{50 if k%2 else 52}" stroke="#333" stroke-width="1"/>' for k in range(9))

def plantula():
    return '''<path d="M20 70 h60 l-8 26 h-44z" fill="#a1887f"/><ellipse cx="50" cy="70" rx="30" ry="6" fill="#5d4037"/>
<path d="M50 70 v-34" stroke="#388e3c" stroke-width="4"/><path d="M50 50 q-24 -4 -28 -22 q22 0 28 22z" fill="#66bb6a"/><path d="M50 40 q22 -6 26 -24 q-22 2 -26 24z" fill="#43a047"/>'''

def mariposa(c1='#ff7043', c2='#ffca28'):
    return f'<path d="M50 50 q-30 -40 -42 -10 q0 22 42 10z" fill="{c1}"/><path d="M50 50 q30 -40 42 -10 q0 22 -42 10z" fill="{c1}"/><path d="M50 52 q-24 30 -34 10 q4 -12 34 -10z" fill="{c2}"/><path d="M50 52 q24 30 34 10 q-4 -12 -34 -10z" fill="{c2}"/><rect x="48" y="30" width="4" height="40" rx="2" fill="#3e2723"/><path d="M50 30 q-6 -12 -10 -14 M50 30 q6 -12 10 -14" stroke="#3e2723" stroke-width="1.5" fill="none"/>'

def camara_trampa():
    return '<rect x="40" y="0" width="20" height="100" fill="#6d4c41"/><rect x="26" y="34" width="48" height="40" rx="6" fill="#556b2f"/><circle cx="50" cy="54" r="11" fill="#222"/><circle cx="50" cy="54" r="6" fill="#4fc3f7"/><circle cx="66" cy="42" r="3" fill="#f44336"/><rect x="26" y="50" width="48" height="4" fill="#3e4a1f"/>'

def frasco_agua():
    return '<rect x="30" y="18" width="40" height="76" rx="8" fill="url(#vid)" stroke="#9fc3d8" stroke-width="2"/><rect x="33" y="44" width="34" height="47" rx="5" fill="#4fc3f7" opacity=".75"/><rect x="28" y="10" width="44" height="12" rx="3" fill="#1e88e5"/><rect x="36" y="56" width="28" height="16" fill="#fff"/><text x="50" y="68" text-anchor="middle" font-size="8" font-family="Arial" font-weight="bold" fill="#1565c0">RÍO</text>'

def contenedores():
    out = ''
    for k, (c, t) in enumerate((('#43a047', 'Orgánico'), ('#1e88e5', 'Papel'), ('#fbc02d', 'Plástico'))):
        x = 4 + k * 32
        out += f'<path d="M{x} 30 h28 l-3 64 h-22z" fill="{c}"/><rect x="{x-2}" y="24" width="32" height="8" rx="2" fill="{c}" stroke="#0003"/><text x="{x+14}" y="62" text-anchor="middle" font-size="6.5" font-family="Arial" font-weight="bold" fill="#fff">{t}</text>'
    return out

def mapa():
    return '''<path d="M6 20 l28 -8 l32 8 l28 -8 v68 l-28 8 l-32 -8 l-28 8z" fill="#fff3e0" stroke="#bcaaa4" stroke-width="2"/>
<path d="M34 12 v68 M66 20 v68" stroke="#d7ccc8" stroke-width="1.5"/><path d="M14 56 q14 -20 30 -6 t34 -12" stroke="#4fc3f7" stroke-width="3" fill="none"/>
<circle cx="30" cy="36" r="10" fill="#a5d6a7"/><circle cx="70" cy="64" r="12" fill="#a5d6a7"/><path d="M62 30 q0 -12 8 -12 q8 0 8 12 q0 6 -8 16 q-8 -10 -8 -16z" fill="#e53935"/><circle cx="70" cy="30" r="3" fill="#fff"/>'''

def protesis():
    return '<rect x="40" y="6" width="20" height="26" rx="8" fill="#cfd8dc"/><rect x="45" y="32" width="10" height="40" fill="url(#met)"/><circle cx="50" cy="32" r="7" fill="#546e7a"/><path d="M44 72 h12 l4 18 h26 q6 0 6 6 h-52z" fill="#37474f"/>'

def impresora3d():
    return '<rect x="8" y="10" width="84" height="84" rx="4" fill="none" stroke="#546e7a" stroke-width="5"/><rect x="8" y="26" width="84" height="5" fill="#78909c"/><rect x="40" y="22" width="18" height="14" rx="2" fill="#ff7043"/><path d="M49 36 v10" stroke="#ff7043" stroke-width="2"/><rect x="24" y="78" width="52" height="8" fill="#90a4ae"/><path d="M38 78 v-18 h22 v18" fill="#4fc3f7"/>'

def monitor_cardiaco():
    return '<rect x="10" y="14" width="80" height="58" rx="6" fill="#263238"/><rect x="16" y="20" width="68" height="40" fill="#0b1a12"/><polyline points="18,42 34,42 40,30 46,54 52,42 82,42" stroke="#69f0ae" stroke-width="2.5" fill="none"/><text x="70" y="30" font-size="9" font-family="Arial" font-weight="bold" fill="#69f0ae">72</text><rect x="46" y="72" width="8" height="20" fill="#546e7a"/><rect x="34" y="90" width="32" height="6" rx="3" fill="#546e7a"/>'

def frasco_mermelada(col='#c62828'):
    return f'<rect x="26" y="26" width="48" height="66" rx="10" fill="url(#vid)" stroke="#9fc3d8" stroke-width="2"/><rect x="29" y="40" width="42" height="49" rx="7" fill="{col}"/><rect x="24" y="16" width="52" height="14" rx="3" fill="#e0e0e0"/><path d="M24 16 q26 -10 52 0" fill="#ef9a9a"/><rect x="34" y="56" width="32" height="18" fill="#fffde7"/><circle cx="50" cy="65" r="5" fill="{col}"/>'

def termometro():
    return '<rect x="42" y="6" width="16" height="72" rx="8" fill="#fafafa" stroke="#90a4ae" stroke-width="2"/><rect x="47" y="30" width="6" height="50" fill="#e53935"/><circle cx="50" cy="84" r="12" fill="#e53935" stroke="#90a4ae" stroke-width="2"/>' + ''.join(f'<line x1="58" y1="{14+k*8}" x2="{64 if k%2 else 68}" y2="{14+k*8}" stroke="#607d8b" stroke-width="1.5"/>' for k in range(8))

def jarabe():
    return '<rect x="30" y="30" width="40" height="64" rx="8" fill="#8d4e1e" opacity=".9"/><rect x="38" y="14" width="24" height="18" fill="#8d4e1e"/><rect x="36" y="6" width="28" height="10" rx="2" fill="#fafafa"/><rect x="34" y="48" width="32" height="28" fill="#fff"/><path d="M44 62 h12 M50 56 v12" stroke="#e53935" stroke-width="4"/><rect x="72" y="70" width="18" height="24" rx="2" fill="#e3f2fd" stroke="#90a4ae"/>'

def balanza():
    return '<rect x="12" y="62" width="76" height="30" rx="5" fill="#eceff1" stroke="#90a4ae" stroke-width="2"/><rect x="36" y="70" width="28" height="12" rx="2" fill="#c5e1a5"/><text x="50" y="80" text-anchor="middle" font-size="9" font-family="Courier New" font-weight="bold" fill="#1b5e20">12.5g</text><ellipse cx="50" cy="60" rx="34" ry="5" fill="url(#met)"/><path d="M40 58 q10 -14 20 0z" fill="#fff59d"/>'

def bitacora():
    return '<rect x="12" y="20" width="76" height="60" rx="3" fill="#fafafa" stroke="#bdbdbd"/><line x1="50" y1="20" x2="50" y2="80" stroke="#bdbdbd" stroke-width="2"/>' + ''.join(f'<line x1="{18 if k<5 else 56}" y1="{32+(k%5)*9}" x2="{44 if k<5 else 82}" y2="{32+(k%5)*9}" stroke="#90caf9" stroke-width="1.5"/>' for k in range(10)) + '<rect x="70" y="40" width="6" height="40" rx="2" fill="#ffb300" transform="rotate(30 73 60)"/>'

def tanque(col='#90a4ae'):
    return f'<rect x="20" y="16" width="60" height="70" rx="28" fill="{col}"/><rect x="20" y="30" width="60" height="6" fill="#0002"/><rect x="20" y="66" width="60" height="6" fill="#0002"/><rect x="28" y="84" width="8" height="12" fill="#546e7a"/><rect x="64" y="84" width="8" height="12" fill="#546e7a"/><circle cx="50" cy="50" r="9" fill="#fff"/><path d="M50 50 l5 -5" stroke="#e53935" stroke-width="2"/><path d="M80 40 h16 v-30" stroke="#78909c" stroke-width="6" fill="none"/>'

def reactor():
    return '<rect x="26" y="20" width="48" height="66" rx="10" fill="url(#met)" stroke="#607d8b"/><rect x="34" y="34" width="32" height="24" rx="4" fill="#ff7043" opacity=".85"/><path d="M40 50 q4 -10 8 0 q4 -12 8 0 q4 -8 6 0" stroke="#ffeb3b" stroke-width="2" fill="none"/><rect x="40" y="64" width="20" height="10" rx="2" fill="#263238"/><text x="50" y="72" text-anchor="middle" font-size="7" font-family="Courier New" fill="#ff8a65">80°C</text><path d="M50 20 v-14 h30" stroke="#78909c" stroke-width="5" fill="none"/>'

def jabones():
    out = ''
    for k, c in enumerate(('#f48fb1', '#80deea', '#c5e1a5')):
        out += f'<rect x="{8+k*30}" y="{50-k*4}" width="26" height="18" rx="6" fill="{c}" stroke="#0002"/>'
    return out + '<circle cx="30" cy="30" r="7" fill="url(#vid)" stroke="#b3e5fc"/><circle cx="50" cy="20" r="5" fill="url(#vid)" stroke="#b3e5fc"/><circle cx="70" cy="28" r="9" fill="url(#vid)" stroke="#b3e5fc"/>'

def reciclaje():
    return '<path d="M50 10 q20 28 0 46 q-20 -18 0 -46z" fill="#29b6f6"/>' + ''.join(f'<path d="M50 88 m{24*math.cos(a):.1f} {-20*math.sin(a):.1f} a24 20 0 0 1 {10*math.cos(a+1.6):.1f} {10*math.sin(a+1.6):.1f}" stroke="#43a047" stroke-width="6" fill="none"/>' for a in (0.4, 2.5, 4.6)) + '<circle cx="50" cy="74" r="20" fill="none" stroke="#43a047" stroke-width="5" stroke-dasharray="26 8"/>'

def personas(n=3, cols=('#ef5350', '#42a5f5', '#66bb6a', '#ffa726', '#ab47bc')):
    out = ''
    for k in range(n):
        x = 50 + (k - (n - 1) / 2) * (80 / max(n, 1))
        out += f'<circle cx="{x}" cy="40" r="10" fill="#ffcc80"/><path d="M{x-14} 96 v-26 q0 -16 14 -16 q14 0 14 16 v26z" fill="{cols[k % len(cols)]}"/>'
    return out

def candado(col='#fbc02d'):
    return f'<path d="M30 46 v-14 a20 20 0 0 1 40 0 v14" stroke="#90a4ae" stroke-width="9" fill="none"/><rect x="20" y="44" width="60" height="50" rx="8" fill="{col}"/><circle cx="50" cy="64" r="7" fill="#5d4037"/><rect x="47" y="66" width="6" height="14" fill="#5d4037"/>'

def virus():
    return '<circle cx="50" cy="50" r="24" fill="#8bc34a"/>' + ''.join(f'<line x1="{50+24*math.cos(a):.1f}" y1="{50+24*math.sin(a):.1f}" x2="{50+36*math.cos(a):.1f}" y2="{50+36*math.sin(a):.1f}" stroke="#689f38" stroke-width="4"/><circle cx="{50+38*math.cos(a):.1f}" cy="{50+38*math.sin(a):.1f}" r="4" fill="#cddc39"/>' for a in [k*math.pi/4 for k in range(8)]) + '<circle cx="42" cy="44" r="4" fill="#fff"/><circle cx="58" cy="44" r="4" fill="#fff"/><path d="M40 60 q10 -8 20 0" stroke="#33691e" stroke-width="3" fill="none"/>'

def control():
    return '<path d="M14 40 q36 -12 72 0 q14 8 8 30 q-6 16 -20 4 l-10 -10 h-28 l-10 10 q-14 12 -20 -4 q-6 -22 8 -30z" fill="#5c6bc0"/><rect x="26" y="46" width="14" height="4" fill="#fff"/><rect x="31" y="41" width="4" height="14" fill="#fff"/><circle cx="66" cy="44" r="4" fill="#ef5350"/><circle cx="74" cy="52" r="4" fill="#ffca28"/><circle cx="58" cy="52" r="4" fill="#66bb6a"/>'

def notas():
    return '<path d="M30 70 v-50 l44 -10 v50" stroke="#5e35b1" stroke-width="5" fill="none"/><ellipse cx="24" cy="72" rx="10" ry="8" fill="#5e35b1"/><ellipse cx="68" cy="62" rx="10" ry="8" fill="#5e35b1"/><path d="M30 30 l44 -10" stroke="#5e35b1" stroke-width="7"/><rect x="74" y="70" width="20" height="26" rx="4" fill="#37474f"/><circle cx="84" cy="80" r="5" fill="#90a4ae"/>'

def servidor():
    out = '<rect x="22" y="4" width="56" height="92" rx="4" fill="#263238"/>'
    for k in range(6):
        out += f'<rect x="26" y="{8+k*14}" width="48" height="11" rx="2" fill="#37474f"/><circle cx="32" cy="{13.5+k*14}" r="2" fill="{"#69f0ae" if k!=3 else "#ffca28"}"/><rect x="40" y="{12+k*14}" width="28" height="3" fill="#546e7a"/>'
    return out

def sensor():
    return '<rect x="40" y="40" width="20" height="56" fill="#cfd8dc"/><rect x="30" y="20" width="40" height="26" rx="4" fill="#00897b"/><circle cx="50" cy="33" r="6" fill="#b2dfdb"/><path d="M62 14 q10 -6 16 2 M66 8 q14 -8 22 4" stroke="#26a69a" stroke-width="2.5" fill="none"/><path d="M40 90 h20" stroke="#5d4037" stroke-width="10"/>'

def aspersor():
    gotas = ''.join(f'<path d="M{50+30*math.cos(a):.1f} {40-26*math.sin(a):.1f} q3 6 0 8 q-3 -2 0 -8z" fill="#29b6f6"/>' for a in [0.3 + k * 0.35 for k in range(8)])
    return '<rect x="46" y="44" width="8" height="52" fill="#78909c"/><rect x="38" y="36" width="24" height="10" rx="3" fill="#455a64"/>' + gotas

def lupa():
    return '<circle cx="42" cy="42" r="26" fill="url(#vid)" stroke="#5d4037" stroke-width="7"/><rect x="60" y="60" width="12" height="34" rx="5" fill="#5d4037" transform="rotate(-45 66 77)"/><path d="M28 34 q6 -10 16 -12" stroke="#fff" stroke-width="3" fill="none"/>'

def bacterias():
    out = '<circle cx="50" cy="50" r="46" fill="#fce4ec" stroke="#333" stroke-width="6"/>'
    r = random.Random(3)
    for k in range(9):
        x, y = 20 + r.random() * 60, 20 + r.random() * 60
        out += f'<rect x="{x:.0f}" y="{y:.0f}" width="14" height="6" rx="3" fill="#7cb342" transform="rotate({r.randint(0,180)} {x+7:.0f} {y+3:.0f})"/>'
    return out

def capas():
    cols = ('#ffab91', '#80cbc4', '#ce93d8', '#fff59d', '#90caf9')
    return ''.join(f'<path d="M10 {70-k*12} l40 -14 l40 14 l-40 14z" fill="{c}" stroke="#0003"/>' for k, c in enumerate(cols))

def pulmones():
    return '<path d="M46 14 v30 q-4 6 -10 8" stroke="#e57373" stroke-width="4" fill="none"/><path d="M54 14 v30 q4 6 10 8" stroke="#e57373" stroke-width="4" fill="none"/><path d="M36 34 q-26 6 -24 44 q2 14 18 12 q12 -2 12 -20 v-30z" fill="#f48fb1"/><path d="M64 34 q26 6 24 44 q-2 14 -18 12 q-12 -2 -12 -20 v-30z" fill="#f48fb1"/>'

def estetoscopio():
    return '<path d="M30 10 v30 q0 20 20 20 q20 0 20 -20 v-30" stroke="#37474f" stroke-width="5" fill="none"/><path d="M50 60 v14 q0 14 14 14" stroke="#37474f" stroke-width="5" fill="none"/><circle cx="70" cy="88" r="9" fill="url(#met)" stroke="#546e7a" stroke-width="2"/><circle cx="30" cy="8" r="4" fill="#546e7a"/><circle cx="70" cy="8" r="4" fill="#546e7a"/>'

def engranes():
    def eng(cx, cy, r, c):
        d = ''.join(f'<rect x="{cx-4}" y="{cy-r-6}" width="8" height="10" fill="{c}" transform="rotate({k*45} {cx} {cy})"/>' for k in range(8))
        return d + f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="{c}"/><circle cx="{cx}" cy="{cy}" r="{r*0.35}" fill="#eceff1"/>'
    return eng(36, 56, 20, '#78909c') + eng(70, 32, 14, '#ffb300')

def pista():
    return '<ellipse cx="50" cy="62" rx="46" ry="26" fill="#424242"/><ellipse cx="50" cy="62" rx="30" ry="14" fill="#8bc34a"/><ellipse cx="50" cy="62" rx="38" ry="20" fill="none" stroke="#fff" stroke-width="1.5" stroke-dasharray="6 5"/><rect x="74" y="50" width="16" height="10" rx="3" fill="#ff7043"/><circle cx="77" cy="61" r="3" fill="#222"/><circle cx="87" cy="61" r="3" fill="#222"/><rect x="78" y="44" width="8" height="6" fill="#4fc3f7"/>'

def carro():
    return '<path d="M10 60 q4 -22 26 -24 h24 q16 0 26 18 h4 q6 0 6 8 v8 h-86z" fill="#1e88e5"/><rect x="38" y="40" width="18" height="14" fill="#bbdefb"/><rect x="58" y="40" width="14" height="14" fill="#bbdefb"/><circle cx="28" cy="72" r="10" fill="#263238"/><circle cx="74" cy="72" r="10" fill="#263238"/><circle cx="28" cy="72" r="4" fill="#b0bec5"/><circle cx="74" cy="72" r="4" fill="#b0bec5"/>'

def pastillas():
    return '<rect x="16" y="52" width="68" height="36" rx="4" fill="#e3f2fd" stroke="#90caf9"/>' + ''.join(f'<ellipse cx="{28+k*15}" cy="{62+(r*14)}" rx="6" ry="4" fill="{["#ef5350","#ffca28","#66bb6a","#42a5f5"][k]}"/>' for k in range(4) for r in range(2)) + '<rect x="40" y="14" width="22" height="34" rx="5" fill="#fff" stroke="#bdbdbd"/><path d="M45 31 h12 M51 25 v12" stroke="#43a047" stroke-width="4"/>'

def casa():
    return '<path d="M10 50 l40 -34 l40 34z" fill="#c62828"/><rect x="18" y="48" width="64" height="46" fill="#ffe0b2"/><rect x="42" y="66" width="16" height="28" fill="#6d4c41"/><rect x="24" y="58" width="12" height="12" fill="#81d4fa"/><rect x="64" y="58" width="12" height="12" fill="#81d4fa"/>'

def edificio():
    w = ''.join(f'<rect x="{24+k*14}" y="{16+r*14}" width="9" height="9" fill="#bbdefb"/>' for k in range(4) for r in range(5))
    return f'<rect x="18" y="8" width="64" height="88" fill="#546e7a"/>{w}<rect x="42" y="80" width="16" height="16" fill="#37474f"/>'

def foco_led(col='#ffeb3b'):
    return f'<circle cx="50" cy="40" r="26" fill="{col}" opacity=".35" filter="url(#glow)"/><path d="M34 40 a16 16 0 1 1 32 0 q0 10 -8 16 v8 h-16 v-8 q-8 -6 -8 -16z" fill="{col}"/><rect x="42" y="64" width="16" height="12" fill="#90a4ae"/><path d="M42 68 h16 M42 72 h16" stroke="#607d8b"/>'

def confeti():
    r = random.Random(7)
    return ''.join(f'<rect x="{r.random()*100:.0f}" y="{r.random()*100:.0f}" width="5" height="9" fill="{r.choice(["#ef5350","#ffca28","#66bb6a","#42a5f5","#ab47bc"])}" transform="rotate({r.randint(0,90)} 50 50)"/>' for _ in range(24))

def libro(col='#5c6bc0'):
    return f'<path d="M8 24 q22 -8 42 4 q20 -12 42 -4 v60 q-22 -8 -42 4 q-20 -12 -42 -4z" fill="#fafafa" stroke="#bdbdbd"/><path d="M50 28 v60" stroke="#bdbdbd" stroke-width="2"/>' + ''.join(f'<line x1="14" y1="{36+k*8}" x2="44" y2="{34+k*8}" stroke="{col}" stroke-width="1.5"/><line x1="56" y1="{34+k*8}" x2="86" y2="{36+k*8}" stroke="{col}" stroke-width="1.5"/>' for k in range(5))

def casco_obj(col='#ffca28'):
    return f'<path d="M14 66 a36 36 0 0 1 72 0z" fill="{col}"/><rect x="6" y="64" width="88" height="10" rx="4" fill="{col}" stroke="#0002"/><rect x="46" y="32" width="8" height="32" fill="#fff" opacity=".4"/>'

def guantes(col='#fbc02d'):
    return f'<path d="M20 90 v-40 q0 -8 6 -8 v-18 q0 -6 5 -6 q5 0 5 6 v14 v-20 q0 -6 5 -6 q5 0 5 6 v20 v-16 q0 -6 5 -6 q5 0 5 6 v36 q0 28 -20 32z" fill="{col}" stroke="#0003"/><path d="M56 90 v-40 q0 -8 6 -8 v-18 q0 -6 5 -6 q5 0 5 6 v14 v-20 q0 -6 5 -6 q5 0 5 6 v20 v-16 q0 -6 5 -6 q5 0 5 6 v36 q0 28 -20 32z" fill="{col}" stroke="#0003" transform="translate(4,0)"/>'

def estrellas_mapa():
    return ''.join(f'<circle cx="{x}" cy="{y}" r="3" fill="#fff"/>' for x, y in ((14, 30), (30, 14), (52, 26), (70, 12), (86, 34), (62, 50))) + '<polyline points="14,30 30,14 52,26 70,12 86,34 62,50 52,26" stroke="#fff" stroke-width="1" fill="none" opacity=".6"/>'

def mermelada_olla():
    return '<path d="M14 40 h72 v30 q0 22 -36 22 q-36 0 -36 -22z" fill="url(#met)" stroke="#607d8b" stroke-width="2"/><ellipse cx="50" cy="40" rx="36" ry="8" fill="#b71c1c"/><path d="M6 46 h10 M84 46 h10" stroke="#455a64" stroke-width="6"/><path d="M40 30 q4 -10 0 -18 M56 30 q4 -10 0 -18" stroke="#fff" stroke-width="2.5" fill="none" opacity=".7"/>'

def etiqueta():
    return '<rect x="20" y="6" width="60" height="88" rx="4" fill="#fff" stroke="#333" stroke-width="2"/><text x="50" y="22" text-anchor="middle" font-family="Arial" font-weight="900" font-size="9" fill="#000">Información</text><text x="50" y="32" text-anchor="middle" font-family="Arial" font-weight="900" font-size="9" fill="#000">nutrimental</text><rect x="24" y="36" width="52" height="3" fill="#000"/>' + ''.join(f'<rect x="26" y="{46+k*9}" width="{20+(k*7)%20}" height="3" fill="#555"/><rect x="62" y="{46+k*9}" width="10" height="3" fill="#555"/>' for k in range(5))

P = {k: v for k, v in globals().items() if callable(v) and k not in ('g', 'pantalla')}

def caja_herr():
    return '<rect x="10" y="40" width="80" height="50" rx="6" fill="#e53935"/><rect x="10" y="40" width="80" height="12" fill="#c62828"/><path d="M36 40 v-14 h28 v14" stroke="#455a64" stroke-width="6" fill="none"/><rect x="44" y="50" width="12" height="8" rx="2" fill="#eceff1"/><path d="M20 30 l14 8 M70 24 l-6 16" stroke="#90a4ae" stroke-width="5"/>'
P['caja_herr'] = caja_herr
