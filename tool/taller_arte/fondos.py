# Fondos (lugares) para las escenas. Se dibujan en W x H.
import random, math

def _cielo(W, H, a, b, id_):
    return f'<linearGradient id="{id_}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{a}"/><stop offset="1" stop-color="{b}"/></linearGradient><rect width="{W}" height="{H}" fill="url(#{id_})"/>'

def _piso(W, H, y, c1, c2, tabla=True):
    s = f'<rect y="{y}" width="{W}" height="{H-y}" fill="{c1}"/>'
    if tabla:
        for k in range(0, W, 80): s += f'<line x1="{k}" y1="{y}" x2="{k - (W/2 - k) * 0.6}" y2="{H}" stroke="{c2}" stroke-width="2" opacity=".5"/>'
    return s

def _ventana(x, y, w, h, cielo='#bde4ff'):
    return f'<rect x="{x-6}" y="{y-6}" width="{w+12}" height="{h+12}" rx="4" fill="#fff"/><rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{cielo}"/><line x1="{x+w/2}" y1="{y}" x2="{x+w/2}" y2="{y+h}" stroke="#fff" stroke-width="5"/><line x1="{x}" y1="{y+h/2}" x2="{x+w}" y2="{y+h/2}" stroke="#fff" stroke-width="5"/><path d="M{x+10} {y+h-10} l{w*0.3} -{h*0.5}" stroke="#fff" stroke-width="6" opacity=".35"/>'

def _repisa(x, y, w, frascos=('#ef5350', '#42a5f5', '#66bb6a', '#ffca28')):
    s = f'<rect x="{x}" y="{y}" width="{w}" height="10" fill="#a1887f"/>'
    for k, c in enumerate(frascos):
        fx = x + 14 + k * (w - 28) / max(len(frascos) - 1, 1) - 12
        s += f'<rect x="{fx}" y="{y-44}" width="24" height="44" rx="6" fill="{c}" opacity=".8"/><rect x="{fx+4}" y="{y-52}" width="16" height="10" fill="#cfd8dc"/>'
    return s

def _mesa(W, H, y, c='#eceff1', borde='#90a4ae'):
    return f'<rect x="0" y="{y}" width="{W}" height="20" fill="{c}"/><rect x="0" y="{y+20}" width="{W}" height="{H-y-20}" fill="{borde}" opacity=".6"/><rect x="0" y="{y}" width="{W}" height="4" fill="#fff" opacity=".6"/>'

def lab(W, H, pared='#e0f2f1', azulejo='#b2dfdb', frascos=None):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/>'
    for y in range(0, int(H * 0.62), 40):
        for x in range(0, W, 40): s += f'<rect x="{x+1}" y="{y+1}" width="38" height="38" fill="{azulejo}" opacity=".35"/>'
    s += _ventana(W * 0.62, H * 0.1, W * 0.28, H * 0.26) + _repisa(W * 0.06, H * 0.32, W * 0.42, frascos or ('#ef5350', '#42a5f5', '#66bb6a', '#ffca28'))
    return s + _mesa(W, H, H * 0.7)

def hospital(W, H, pared='#e3f2fd'):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/><rect y="{H*0.5}" width="{W}" height="{H*0.08}" fill="#90caf9" opacity=".5"/>'
    s += _ventana(W * 0.08, H * 0.1, W * 0.26, H * 0.28) + f'<rect x="{W*0.56}" y="{H*0.08}" width="{W*0.3}" height="{H*0.08}" rx="8" fill="#fff"/><path d="M{W*0.6} {H*0.12} h{W*0.04} M{W*0.62} {H*0.1} v{H*0.04}" stroke="#e53935" stroke-width="6"/>'
    s += f'<rect x="{W*0.62}" y="{H*0.56}" width="{W*0.34}" height="{H*0.08}" rx="6" fill="#fff"/><rect x="{W*0.62}" y="{H*0.62}" width="{W*0.34}" height="{H*0.1}" fill="#b0bec5"/>'
    return s + _piso(W, H, H * 0.72, '#cfd8dc', '#b0bec5', False)

def bosque(W, H, dia=True):
    s = _cielo(W, H, '#8fd3ff' if dia else '#ffb36b', '#e8f7ff' if dia else '#ffe3b0', 'cb')
    s += f'<circle cx="{W*0.82}" cy="{H*0.16}" r="{W*0.06}" fill="#fff59d"/><path d="M0 {H*0.55} L{W*0.25} {H*0.28} L{W*0.5} {H*0.5} L{W*0.72} {H*0.24} L{W} {H*0.5} V{H} H0z" fill="#7aa88c"/>'
    r = random.Random(int(W + H))
    for k in range(14):
        x = r.random() * W; y = H * (0.5 + r.random() * 0.2); sc = 0.8 + r.random() * 0.9
        s += f'<path d="M{x} {y-60*sc} l{26*sc} {60*sc} h{-52*sc}z" fill="{r.choice(["#2e7d32","#388e3c","#1b5e20"])}"/>'
    return s + f'<rect y="{H*0.74}" width="{W}" height="{H*0.26}" fill="#6aa84f"/><path d="M0 {H*0.74} q{W*0.5} -{H*0.05} {W} 0" fill="#7cb85e"/>'

def sierra(W, H):
    s = _cielo(W, H, '#a7d8ff', '#fffbe6', 'cs') + f'<path d="M0 {H*0.6} L{W*0.18} {H*0.22} L{W*0.36} {H*0.46} L{W*0.58} {H*0.14} L{W*0.8} {H*0.4} L{W} {H*0.3} V{H} H0z" fill="#5d8a6b"/>'
    s += f'<path d="M{W*0.58} {H*0.14} l{W*0.06} {H*0.08} l-{W*0.04} {H*0.02} l-{W*0.05} -{H*0.03}z" fill="#fff" opacity=".8"/>'
    r = random.Random(11)
    for k in range(22):
        x = r.random() * W; y = H * (0.45 + r.random() * 0.3)
        s += f'<path d="M{x} {y-40} l16 40 h-32z" fill="#2e6b3a"/>'
    return s + f'<rect y="{H*0.76}" width="{W}" height="{H*0.24}" fill="#8d6e63"/><path d="M0 {H*0.78} q{W*0.3} -{H*0.04} {W*0.6} 0 t{W*0.4} 0" stroke="#a1887f" stroke-width="10" fill="none"/>'

def rio(W, H):
    s = _cielo(W, H, '#90d5ff', '#e9f8ff', 'cr') + f'<path d="M0 {H*0.5} q{W*0.3} -{H*0.12} {W*0.6} -{H*0.02} t{W*0.4} -{H*0.06} V{H} H0z" fill="#7cb85e"/>'
    s += f'<path d="M{W*0.35} {H*0.5} q{W*0.2} {H*0.1} {W*0.05} {H*0.24} q-{W*0.1} {H*0.12} {W*0.15} {H*0.26} H{W*1.0} q-{W*0.2} -{H*0.1} -{W*0.15} -{H*0.26} q{W*0.1} -{H*0.14} -{W*0.3} -{H*0.24}z" fill="#4fc3f7"/>'
    for k in range(5): s += f'<path d="M{W*(0.55+k*0.06)} {H*(0.62+k*0.07)} q20 -6 40 0" stroke="#e1f5fe" stroke-width="3" fill="none"/>'
    return s + ''.join(f'<ellipse cx="{W*x}" cy="{H*y}" rx="{W*0.05}" ry="{H*0.025}" fill="#9e9e9e"/>' for x, y in ((0.3, 0.8), (0.92, 0.62), (0.4, 0.92)))

def invernadero(W, H):
    s = _cielo(W, H, '#c8f0d0', '#f4fff4', 'ci')
    for k in range(0, W + 1, int(W / 6)): s += f'<line x1="{k}" y1="0" x2="{k}" y2="{H*0.7}" stroke="#fff" stroke-width="5"/>'
    s += f'<path d="M0 {H*0.12} Q{W/2} -{H*0.1} {W} {H*0.12}" stroke="#fff" stroke-width="8" fill="none"/>'
    s += f'<rect y="{H*0.7}" width="{W}" height="{H*0.3}" fill="#6d4c41"/>'
    for k in range(9):
        x = W * (0.06 + k * 0.11)
        s += f'<path d="M{x} {H*0.72} q-14 -30 -26 -30 q14 12 26 30z M{x} {H*0.72} q14 -34 28 -34 q-14 14 -28 34z" fill="#43a047"/>'
    return s

def fabrica(W, H, pared='#cfd8dc'):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/>'
    for k in range(4): s += f'<rect x="{W*(0.05+k*0.24)}" y="{H*0.06}" width="{W*0.18}" height="{H*0.14}" fill="#e3f2fd" stroke="#90a4ae" stroke-width="4"/>'
    s += f'<path d="M0 {H*0.3} h{W}" stroke="#78909c" stroke-width="16"/><path d="M{W*0.1} {H*0.3} v{H*0.3} M{W*0.9} {H*0.3} v{H*0.34}" stroke="#78909c" stroke-width="12"/>'
    for k in range(3):
        x = W * (0.12 + k * 0.3)
        s += f'<rect x="{x}" y="{H*0.36}" width="{W*0.18}" height="{H*0.34}" rx="{W*0.06}" fill="#b0bec5" stroke="#78909c" stroke-width="3"/><rect x="{x}" y="{H*0.46}" width="{W*0.18}" height="10" fill="#0002"/>'
    return s + _piso(W, H, H * 0.72, '#90a4ae', '#607d8b') + f'<rect y="{H*0.72}" width="{W}" height="10" fill="#fbc02d"/>' + ''.join(f'<rect x="{k}" y="{H*0.72}" width="20" height="10" fill="#333"/>' for k in range(0, W, 40))

def cocina_ind(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#fff3e0"/>'
    for y in range(0, int(H * 0.66), 30):
        for x in range(0, W, 60): s += f'<rect x="{x + (y//30%2)*30}" y="{y}" width="58" height="28" fill="#ffe0b2" opacity=".6"/>'
    s += _repisa(W * 0.55, H * 0.3, W * 0.4, ('#c62828', '#ff8f00', '#7b1fa2', '#2e7d32'))
    return s + _mesa(W, H, H * 0.7, '#cfd8dc', '#90a4ae')

def farmacia(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#e8f5e9"/>'
    for r in range(3):
        s += f'<rect x="{W*0.05}" y="{H*(0.12+r*0.17)}" width="{W*0.9}" height="8" fill="#a5d6a7"/>'
        for k in range(10): s += f'<rect x="{W*(0.07+k*0.088)}" y="{H*(0.12+r*0.17)-30}" width="{W*0.06}" height="30" rx="3" fill="{["#fff","#e3f2fd","#fce4ec","#fff8e1"][(k+r)%4]}" stroke="#bdbdbd"/>'
    return s + f'<path d="M{W*0.86} {H*0.62} h30 M{W*0.86+15} {H*0.62-15} v30" stroke="#43a047" stroke-width="10"/>' + _mesa(W, H, H * 0.7, '#fafafa', '#a5d6a7')

def observatorio(W, H, atardecer=False):
    s = _cielo(W, H, '#1a1040' if not atardecer else '#3b2a6b', '#2d1b69' if not atardecer else '#ff8a65', 'co')
    r = random.Random(5)
    for k in range(70): s += f'<circle cx="{r.random()*W:.0f}" cy="{r.random()*H*0.6:.0f}" r="{r.random()*1.8+0.4:.1f}" fill="#fff" opacity="{0.4+r.random()*0.6:.2f}"/>'
    s += f'<path d="M{W*0.55} {H*0.7} v-{H*0.2} a{W*0.2} {W*0.2} 0 0 1 {W*0.4} 0 v{H*0.2}z" fill="#eceff1"/><rect x="{W*0.72}" y="{H*0.32}" width="{W*0.06}" height="{H*0.18}" fill="#263238"/>'
    return s + f'<path d="M0 {H*0.72} q{W*0.5} -{H*0.06} {W} 0 V{H} H0z" fill="#3e2a5a"/>'

def espacio(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#070b24"/>'
    r = random.Random(9)
    for k in range(110): s += f'<circle cx="{r.random()*W:.0f}" cy="{r.random()*H:.0f}" r="{r.random()*1.6+0.3:.1f}" fill="#fff" opacity="{0.3+r.random()*0.7:.2f}"/>'
    return s + f'<circle cx="{W*0.15}" cy="{H*1.15}" r="{W*0.55}" fill="#1e88e5"/><path d="M{W*-0.2} {H*0.9} q{W*0.3} -{H*0.1} {W*0.5} {H*0.02}" stroke="#66bb6a" stroke-width="30" fill="none" opacity=".8"/><circle cx="{W*0.15}" cy="{H*1.15}" r="{W*0.56}" fill="none" stroke="#80d8ff" stroke-width="8" opacity=".5"/>'

def tunel(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#263238"/><rect x="{W*0.05}" y="{H*0.15}" width="{W*0.9}" height="{H*0.6}" rx="20" fill="#37474f" stroke="#90a4ae" stroke-width="6"/>'
    for k in range(6): s += f'<circle cx="{W*0.14}" cy="{H*(0.24+k*0.09)}" r="10" fill="#546e7a"/>'
    return s + _piso(W, H, H * 0.8, '#455a64', '#263238', False)

def taller(W, H, pared='#ffe9c6'):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/><rect x="{W*0.05}" y="{H*0.08}" width="{W*0.55}" height="{H*0.42}" fill="#d7b98e"/>'
    for y in range(int(H * 0.1), int(H * 0.5), 18):
        for x in range(int(W * 0.07), int(W * 0.6), 18): s += f'<circle cx="{x}" cy="{y}" r="2" fill="#a1887f"/>'
    s += f'<path d="M{W*0.12} {H*0.14} v{H*0.14} M{W*0.2} {H*0.14} l{W*0.03} {H*0.12} M{W*0.3} {H*0.15} h{W*0.06} v{H*0.1}" stroke="#546e7a" stroke-width="6" fill="none"/><circle cx="{W*0.46}" cy="{H*0.24}" r="{W*0.04}" fill="none" stroke="#e65100" stroke-width="6"/>'
    s += _ventana(W * 0.68, H * 0.1, W * 0.24, H * 0.24)
    return s + f'<rect x="0" y="{H*0.7}" width="{W}" height="22" fill="url(#mad)"/><rect y="{H*0.7+22}" width="{W}" height="{H}" fill="#8d6e63"/>'

def oficina(W, H, pared='#ede7f6'):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/>' + _ventana(W * 0.08, H * 0.08, W * 0.4, H * 0.34, '#b3e5fc')
    for k in range(5): s += f'<rect x="{W*0.1 + k*W*0.075}" y="{H*0.42-H*0.04*(k%3+1)-H*0.08}" width="{W*0.05}" height="{H*0.04*(k%3+1)+H*0.08}" fill="#90a4ae" opacity=".55"/>'
    s += f'<rect x="{W*0.62}" y="{H*0.12}" width="{W*0.3}" height="{H*0.24}" fill="#fff" stroke="#b39ddb" stroke-width="4"/>' + ''.join(f'<rect x="{W*0.65}" y="{H*(0.16+k*0.05)}" width="{W*(0.1+0.04*k)}" height="{H*0.02}" fill="#ce93d8"/>' for k in range(4))
    s += f'<path d="M{W*0.55} {H*0.7} v-{H*0.1} q0 -{H*0.1} {W*0.03} -{H*0.1}" stroke="#2e7d32" stroke-width="4" fill="none"/><ellipse cx="{W*0.58}" cy="{H*0.5}" rx="{W*0.03}" ry="{H*0.04}" fill="#43a047"/>'
    return s + _mesa(W, H, H * 0.7, '#d7ccc8', '#8d6e63')

def servidores(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#0f1a2b"/>'
    for k in range(6):
        x = W * (0.02 + k * 0.165)
        s += f'<rect x="{x}" y="{H*0.08}" width="{W*0.14}" height="{H*0.66}" rx="6" fill="#1f2d40" stroke="#33475f" stroke-width="3"/>'
        for r in range(10): s += f'<rect x="{x+8}" y="{H*0.1+r*H*0.063}" width="{W*0.14-16}" height="{H*0.04}" fill="#27374d"/><circle cx="{x+16}" cy="{H*0.12+r*H*0.063}" r="3" fill="{"#69f0ae" if (r+k)%4 else "#40c4ff"}"/>'
    return s + _piso(W, H, H * 0.76, '#1b2636', '#2c3e55')

def aula(W, H, pared='#fff8e1'):
    s = f'<rect width="{W}" height="{H}" fill="{pared}"/><rect x="{W*0.1}" y="{H*0.08}" width="{W*0.8}" height="{H*0.4}" fill="#8d6e63"/><rect x="{W*0.12}" y="{H*0.1}" width="{W*0.76}" height="{H*0.36}" fill="#2e5d43"/>'
    s += f'<text x="{W*0.2}" y="{H*0.2}" font-family="Comic Sans MS, Arial" font-size="{W*0.04}" fill="#fff" opacity=".85">a² + b² = c²</text><path d="M{W*0.55} {H*0.38} l{W*0.2} -{H*0.2} v{H*0.2}z" stroke="#fff" stroke-width="3" fill="none" opacity=".8"/>'
    return s + _piso(W, H, H * 0.72, '#d7ccc8', '#bcaaa4')

def comunidad(W, H):
    s = _cielo(W, H, '#9ad8ff', '#fffde7', 'cc') + f'<path d="M0 {H*0.55} L{W*0.3} {H*0.3} L{W*0.6} {H*0.52} L{W*0.85} {H*0.34} L{W} {H*0.46} V{H} H0z" fill="#81b69a"/>'
    r = random.Random(4)
    for k in range(6):
        x = W * (0.05 + k * 0.16); y = H * (0.56 + (k % 2) * 0.05); c = r.choice(['#ef9a9a', '#ffe082', '#a5d6a7', '#90caf9', '#ffcc80'])
        s += f'<path d="M{x} {y} l{W*0.06} -{H*0.06} l{W*0.06} {H*0.06}z" fill="#8d4e3a"/><rect x="{x+W*0.01}" y="{y}" width="{W*0.1}" height="{H*0.08}" fill="{c}"/><rect x="{x+W*0.045}" y="{y+H*0.04}" width="{W*0.03}" height="{H*0.04}" fill="#6d4c41"/>'
    return s + f'<rect y="{H*0.72}" width="{W}" height="{H*0.28}" fill="#a1887f"/><rect y="{H*0.8}" width="{W}" height="{H*0.06}" fill="#8d6e63"/>'

def cuarto_limpio(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#fffde7"/>'
    for k in range(0, W, 80): s += f'<rect x="{k+8}" y="8" width="64" height="{H*0.06}" fill="#fff59d"/>'
    s += f'<rect x="{W*0.06}" y="{H*0.2}" width="{W*0.3}" height="{H*0.46}" rx="8" fill="#eceff1" stroke="#cfd8dc" stroke-width="4"/><rect x="{W*0.1}" y="{H*0.26}" width="{W*0.22}" height="{H*0.14}" fill="#263238"/>'
    return s + _mesa(W, H, H * 0.7, '#fafafa', '#e0e0e0')

def estudio_juegos(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#2a1b4a"/>'
    for k, c in enumerate(('#ff4081', '#7c4dff', '#18ffff')): s += f'<rect x="{W*(0.08+k*0.3)}" y="{H*0.1}" width="{W*0.22}" height="{H*0.3}" rx="8" fill="{c}" opacity=".25"/>'
    s += f'<rect x="{W*0.1}" y="{H*0.14}" width="{W*0.18}" height="{H*0.22}" fill="#fff3e0"/><circle cx="{W*0.19}" cy="{H*0.22}" r="{W*0.03}" fill="#ffcc80"/><rect x="{W*0.17}" y="{H*0.25}" width="{W*0.04}" height="{H*0.07}" fill="#7e57c2"/>'
    s += f'<path d="M0 {H*0.5} h{W}" stroke="#ff4081" stroke-width="4" opacity=".6"/>'
    return s + _mesa(W, H, H * 0.7, '#4a3470', '#2a1b4a')

def casa_int(W, H):
    s = f'<rect width="{W}" height="{H}" fill="#fce4ec"/>' + _ventana(W * 0.6, H * 0.1, W * 0.3, H * 0.28) + f'<rect x="{W*0.08}" y="{H*0.12}" width="{W*0.2}" height="{H*0.16}" fill="#fff" stroke="#8d6e63" stroke-width="6"/><circle cx="{W*0.18}" cy="{H*0.2}" r="{W*0.04}" fill="#ffab91"/>'
    return s + _mesa(W, H, H * 0.7, '#a1887f', '#6d4c41')

def universidad(W, H):
    s = _cielo(W, H, '#a0d8ff', '#fff8e1', 'cu') + f'<rect x="{W*0.1}" y="{H*0.24}" width="{W*0.8}" height="{H*0.48}" fill="#f5e6c8"/><path d="M{W*0.06} {H*0.26} L{W*0.5} {H*0.06} L{W*0.94} {H*0.26}z" fill="#d7b98e"/>'
    for k in range(6): s += f'<rect x="{W*(0.16+k*0.12)}" y="{H*0.3}" width="{W*0.05}" height="{H*0.42}" fill="#fff"/>'
    return s + f'<rect y="{H*0.72}" width="{W}" height="{H*0.28}" fill="#8bc34a"/><rect x="{W*0.38}" y="{H*0.72}" width="{W*0.24}" height="{H*0.28}" fill="#e0e0e0"/>'

F = {k: v for k, v in globals().items() if callable(v) and not k.startswith('_')}
