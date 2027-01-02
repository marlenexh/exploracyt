import * as THREE from 'three';
import { GLTFLoader } from 'three/examples/jsm/loaders/GLTFLoader.js';
import { MeshoptDecoder } from 'three/examples/jsm/libs/meshopt_decoder.module.js';
import { RoomEnvironment } from 'three/examples/jsm/environments/RoomEnvironment.js';

const INFO = window.MUSEO_INFO;
const qs = new URLSearchParams(location.search);
const ALTURA = 1.6, RADIO = 0.28, VEL = 2.3;

// ---------- mensajes con la app ----------
function enviar(obj) {
  const s = JSON.stringify(obj);
  if (window.Museo && window.Museo.postMessage) window.Museo.postMessage(s);
  else if (window.parent !== window) window.parent.postMessage({ museo3d: obj }, '*');
}
const visitados = new Set();
window.museoVisitados = (lista) => { lista.forEach((id) => visitados.add(id)); marcarVisitados(); };
window.addEventListener('message', (e) => { if (e.data && e.data.museoVisitados) window.museoVisitados(e.data.museoVisitados); });

// ---------- escena ----------
// En celulares y tabletas se dibuja con menos resolución y sin suavizado de
// bordes: así el museo no se traba.
const tactil = matchMedia('(pointer: coarse)').matches || qs.get('tactil') === '1';
const renderer = new THREE.WebGLRenderer({ antialias: !tactil, powerPreference: 'high-performance' });
renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, tactil ? 1 : 1.25));
renderer.setSize(innerWidth, innerHeight);
renderer.outputColorSpace = THREE.SRGBColorSpace;
renderer.toneMapping = THREE.ACESFilmicToneMapping; renderer.toneMappingExposure = 0.95;
document.body.appendChild(renderer.domElement);
const scene = new THREE.Scene();
scene.background = new THREE.Color(0xa9d6ff);
const pmrem = new THREE.PMREMGenerator(renderer);
scene.environment = pmrem.fromScene(new RoomEnvironment(), 0.04).texture;
scene.environmentIntensity = 0.75;
const camara = new THREE.PerspectiveCamera(innerWidth < innerHeight ? 88 : 70, innerWidth / innerHeight, 0.05, 120);
camara.rotation.order = 'YXZ';
// Sin luces en cada cuarto (eran 6 y se calculaban en cada cuadro): una luz
// de cielo cálida y una del sol bastan.
scene.add(new THREE.HemisphereLight(0xfff1dc, 0x8a6a4a, 1.35));
const sol = new THREE.DirectionalLight(0xfff4e6, 1.1); sol.position.set(-6, 20, 8); scene.add(sol);
// solo se vuelve a dibujar cuando algo cambia
let sucio = true;
const redibujar = () => { sucio = true; };

function texturaPiso() {
  const c = document.createElement('canvas'); c.width = 256; c.height = 256; const g = c.getContext('2d');
  for (let i = 0; i < 8; i++) {
    const t = 0.85 + ((i * 37) % 11) / 40;
    g.fillStyle = `rgb(${Math.round(150 * t)},${Math.round(96 * t)},${Math.round(58 * t)})`; g.fillRect(0, i * 32, 256, 32);
    g.fillStyle = 'rgba(60,30,12,.55)'; g.fillRect(0, i * 32, 256, 2);
    const off = (i % 2) * 128 + 40; g.fillRect(off % 256, i * 32, 2, 32); g.fillRect((off + 128) % 256, i * 32, 2, 32);
    for (let k = 0; k < 18; k++) { g.fillStyle = 'rgba(80,45,20,.10)'; g.fillRect((k * 53 + i * 19) % 256, i * 32 + 6 + (k % 4) * 6, 40, 1); }
  }
  const t = new THREE.CanvasTexture(c); t.wrapS = t.wrapT = THREE.RepeatWrapping; t.colorSpace = THREE.SRGBColorSpace; t.anisotropy = 4; return t;
}

// ---------- cuadros ----------
const cuadros = [];      // {info, malla, centro, normal}
const grupoMarcas = new THREE.Group(); scene.add(grupoMarcas);
function etiqueta(texto, fondo, colorTexto, ancho = 512, alto = 96, tam = 46) {
  const c = document.createElement('canvas'); c.width = ancho; c.height = alto; const g = c.getContext('2d');
  g.fillStyle = fondo; const r = alto / 2; g.beginPath(); g.roundRect(4, 4, ancho - 8, alto - 8, r - 4); g.fill();
  g.fillStyle = colorTexto; g.font = `900 ${tam}px Fredoka, Arial, sans-serif`; g.textAlign = 'center'; g.textBaseline = 'middle';
  g.fillText(texto, ancho / 2, alto / 2 + 2);
  const t = new THREE.CanvasTexture(c); t.colorSpace = THREE.SRGBColorSpace; return t;
}
const texVisto = etiqueta('✔ VISITADO', '#2e7d32', '#ffffff', 384, 96, 44);
function marcarVisitados() {
  grupoMarcas.clear(); redibujar();
  for (const q of cuadros) {
    if (!visitados.has(q.info.id)) continue;
    const m = new THREE.Mesh(new THREE.PlaneGeometry(0.62, 0.155), new THREE.MeshBasicMaterial({ map: texVisto, transparent: true }));
    m.position.copy(q.centro).addScaledVector(q.normal, 0.09); m.position.y += 0.62;
    m.lookAt(m.position.clone().add(q.normal)); grupoMarcas.add(m);
  }
}
for (const c of INFO.cuadros) {
  const n = new THREE.Vector3(...c.normal), p = new THREE.Vector3(...c.pos);
  const m = new THREE.Mesh(new THREE.PlaneGeometry(1.5, 1.85), new THREE.MeshBasicMaterial({ visible: false }));
  m.position.copy(p).addScaledVector(n, 0.08); m.lookAt(m.position.clone().add(n)); scene.add(m);
  cuadros.push({ info: c, malla: m, centro: p, normal: n });
}

// ---------- colisiones ----------
const OBS = INFO.obstaculos.map(([x0, z0, x1, z1]) => [x0 - RADIO, z0 - RADIO, x1 + RADIO, z1 + RADIO]);
function resolver(pos) {
  for (let it = 0; it < 3; it++) {
    for (const [x0, z0, x1, z1] of OBS) {
      if (pos.x <= x0 || pos.x >= x1 || pos.z <= z0 || pos.z >= z1) continue;
      const dx = Math.min(pos.x - x0, x1 - pos.x), dz = Math.min(pos.z - z0, z1 - pos.z);
      if (dx < dz) pos.x = (pos.x - x0 < x1 - pos.x) ? x0 : x1; else pos.z = (pos.z - z0 < z1 - pos.z) ? z0 : z1;
    }
  }
  pos.x = Math.max(-9, Math.min(9, pos.x)); pos.z = Math.min(11, pos.z);
}

// ---------- cargar el modelo ----------
const bin = Uint8Array.from(atob(window.MUSEO_GLB), (ch) => ch.charCodeAt(0)).buffer;
const loader = new GLTFLoader(); loader.setMeshoptDecoder(MeshoptDecoder);
loader.parse(bin, '', (gltf) => {
  gltf.scene.updateMatrixWorld(true);
  const mallas = []; gltf.scene.traverse((o) => { if (o.isMesh) mallas.push(o); });
  const piso = texturaPiso();
  for (const o of mallas) {
    o.matrixAutoUpdate = false;
    const mats = Array.isArray(o.material) ? o.material : [o.material];
    mats.forEach((mt, i) => {
      const n = mt.name || '';
      if (n.startsWith('vidrio')) {
        const v = new THREE.MeshStandardMaterial({ color: 0xe8f6ff, transparent: true, opacity: 0.16, roughness: 0.05, metalness: 0, depthWrite: false });
        if (Array.isArray(o.material)) o.material[i] = v; else o.material = v; o.renderOrder = 2;
      } else if (n === 'piso') {
        const pos = o.geometry.attributes.position, uv = new Float32Array(pos.count * 2);
        const v = new THREE.Vector3();
        for (let k = 0; k < pos.count; k++) { v.fromBufferAttribute(pos, k).applyMatrix4(o.matrixWorld); uv[2 * k] = v.x / 2.2; uv[2 * k + 1] = v.z / 2.2; }
        o.geometry.setAttribute('uv', new THREE.BufferAttribute(uv, 2));
        mt.map = piso; mt.color.set(0xffffff); mt.roughness = 0.42; mt.metalness = 0; mt.needsUpdate = true;
      } else if (n.startsWith('ret_')) {
        mt.emissive = new THREE.Color(0xffffff); mt.emissiveMap = mt.map; mt.emissiveIntensity = 0.35; mt.roughness = 0.75;
      } else if (n === 'oro' || n === 'oroP') { mt.roughness = 0.3; }
      // en celular, un material más sencillo de calcular
      if (tactil && mt.isMeshStandardMaterial && !n.startsWith('vidrio')) {
        const l = new THREE.MeshLambertMaterial({
          color: mt.color, map: mt.map, emissive: mt.emissive, emissiveMap: mt.emissiveMap, emissiveIntensity: mt.emissiveIntensity,
          transparent: mt.transparent, opacity: mt.opacity, side: mt.side, alphaTest: mt.alphaTest,
        });
        l.name = n;
        if (Array.isArray(o.material)) o.material[i] = l; else o.material = l;
      }
    });
  }
  scene.add(gltf.scene);
  document.getElementById('cargando').remove();
  marcarVisitados();
  redibujar();
  enviar({ tipo: 'listo' });
}, (e) => { document.getElementById('cargando').textContent = 'No se pudo cargar el museo 3D'; enviar({ tipo: 'error', detalle: String(e) }); });

// ---------- jugador ----------
const jugador = { pos: new THREE.Vector3(0, ALTURA, 7.2), yaw: 0, pitch: -0.02 };
const inicio = qs.get('sala');
if (inicio !== null && inicio !== '') {
  const s = INFO.salas[+inicio]; if (s) { jugador.pos.set(0, ALTURA, s.y0 - 0.8); }
}
window.museoIrASala = (i) => { const s = INFO.salas[i]; if (s) { jugador.pos.set(0, ALTURA, s.y0 - 0.8); jugador.yaw = 0; jugador.pitch = -0.02; redibujar(); } };
const teclas = {};
addEventListener('keydown', (e) => { teclas[e.code] = true; if (e.code === 'Enter' || e.code === 'Space') accion(); });
addEventListener('keyup', (e) => { teclas[e.code] = false; });

// mirar arrastrando (ratón o dedo fuera del joystick) y tocar cuadros
const joy = { id: null, cx: 0, cy: 0, dx: 0, dy: 0 };
const base = document.getElementById('joy'), palanca = document.getElementById('palanca');
const toques = new Map();
const lienzo = renderer.domElement;
lienzo.addEventListener('pointerdown', (e) => {
  window.focus();
  lienzo.setPointerCapture(e.pointerId);
  toques.set(e.pointerId, { x: e.clientX, y: e.clientY, x0: e.clientX, y0: e.clientY, t: performance.now() });
});
lienzo.addEventListener('pointermove', (e) => {
  const t = toques.get(e.pointerId); if (!t) return;
  const k = e.pointerType === 'mouse' ? 0.0042 : 0.006;
  jugador.yaw -= (e.clientX - t.x) * k; jugador.pitch -= (e.clientY - t.y) * k; redibujar();
  jugador.pitch = Math.max(-0.75, Math.min(0.75, jugador.pitch));
  t.x = e.clientX; t.y = e.clientY;
});
const terminar = (e) => {
  const t = toques.get(e.pointerId); toques.delete(e.pointerId); if (!t) return;
  if (Math.hypot(e.clientX - t.x0, e.clientY - t.y0) < 8 && performance.now() - t.t < 450) tocar(e.clientX, e.clientY);
};
lienzo.addEventListener('pointerup', terminar); lienzo.addEventListener('pointercancel', (e) => toques.delete(e.pointerId));
base.addEventListener('pointerdown', (e) => {
  e.preventDefault(); base.setPointerCapture(e.pointerId); joy.id = e.pointerId;
  const r = base.getBoundingClientRect(); joy.cx = r.left + r.width / 2; joy.cy = r.top + r.height / 2; mover(e);
});
function mover(e) {
  if (e.pointerId !== joy.id) return;
  let dx = e.clientX - joy.cx, dy = e.clientY - joy.cy; const L = Math.hypot(dx, dy), M = 46;
  if (L > M) { dx *= M / L; dy *= M / L; }
  joy.dx = dx / M; joy.dy = dy / M; palanca.style.transform = `translate(${dx}px,${dy}px)`;
}
base.addEventListener('pointermove', mover);
const soltar = (e) => { if (e.pointerId !== joy.id) return; joy.id = null; joy.dx = joy.dy = 0; palanca.style.transform = ''; };
base.addEventListener('pointerup', soltar); base.addEventListener('pointercancel', soltar);

const ray = new THREE.Raycaster();
function tocar(x, y) {
  ray.setFromCamera(new THREE.Vector2((x / innerWidth) * 2 - 1, -(y / innerHeight) * 2 + 1), camara);
  const hit = ray.intersectObjects(cuadros.map((q) => q.malla))[0];
  if (!hit) return;
  const q = cuadros.find((c) => c.malla === hit.object);
  if (hit.distance > 5.5) { aviso('Acércate un poco más al cuadro'); return; }
  abrir(q);
}
function abrir(q) { enviar({ tipo: 'persona', id: q.info.id }); }
const boton = document.getElementById('accion');
boton.addEventListener('click', () => accion());
let cercano = null;
function accion() { if (cercano) abrir(cercano); }
let avisoT = 0;
function aviso(t) { const a = document.getElementById('aviso'); a.textContent = t; a.style.opacity = 1; clearTimeout(avisoT); avisoT = setTimeout(() => (a.style.opacity = 0), 1600); }

// ---------- bucle ----------
let antes = performance.now(), salaActual = -2;
const fwd = new THREE.Vector3(), der = new THREE.Vector3(), haciaCuadro = new THREE.Vector3();
function cuadro() {
  const ahora = performance.now(); const dt = Math.min(0.1, (ahora - antes) / 1000); antes = ahora;
  let f = 0, s = 0, giro = 0;
  if (teclas.KeyW || teclas.ArrowUp) f += 1; if (teclas.KeyS || teclas.ArrowDown) f -= 1;
  if (teclas.KeyD) s += 1; if (teclas.KeyA) s -= 1;
  if (teclas.ArrowLeft) giro += 1; if (teclas.ArrowRight) giro -= 1;
  f -= joy.dy; s += joy.dx;
  if (giro) { jugador.yaw += giro * 1.9 * dt; sucio = true; }
  fwd.set(-Math.sin(jugador.yaw), 0, -Math.cos(jugador.yaw)); der.set(-fwd.z, 0, fwd.x);
  const L = Math.hypot(f, s);
  if (L > 0.05) {
    const k = VEL * dt / Math.max(1, L);
    jugador.pos.addScaledVector(fwd, f * k).addScaledVector(der, s * k);
    resolver(jugador.pos);
    sucio = true;
  }
  if (!sucio) { requestAnimationFrame(cuadro); return; }
  sucio = false;
  camara.position.copy(jugador.pos); camara.rotation.set(jugador.pitch, jugador.yaw, 0);
  // ¿en qué sala está?
  let sala = jugador.pos.z > 0 ? -2 : -1;
  INFO.salas.forEach((x, i) => { if (jugador.pos.z <= x.y0 && jugador.pos.z >= x.y1) sala = i; });
  if (sala !== salaActual) { salaActual = sala; enviar({ tipo: 'sala', indice: sala }); }
  // cuadro al que mira de cerca
  let mejor = null, md = 3.2;
  for (const q of cuadros) {
    const d = q.centro.distanceTo(jugador.pos); if (d > md) continue;
    const a = haciaCuadro.copy(q.centro).sub(jugador.pos).setY(0).normalize();
    if (a.dot(fwd) < 0.55 || q.normal.dot(a) > -0.2) continue;
    md = d; mejor = q;
  }
  if (mejor !== cercano) {
    cercano = mejor;
    if (mejor) { boton.querySelector('span').textContent = 'Conocer a ' + mejor.info.nombre; boton.classList.add('ver'); }
    else boton.classList.remove('ver');
  }
  renderer.render(scene, camara);
  requestAnimationFrame(cuadro);
}
requestAnimationFrame(cuadro);
addEventListener('resize', () => { camara.aspect = innerWidth / innerHeight; camara.fov = innerWidth < innerHeight ? 88 : 70; camara.updateProjectionMatrix(); renderer.setSize(innerWidth, innerHeight); redibujar(); });
// al volver a la pestaña o a la app, dibujar otra vez
document.addEventListener('visibilitychange', redibujar);
document.body.classList.add(tactil ? 'tactil' : 'raton');
if (tactil) {
  const a = document.getElementById('ayuda');
  a.textContent = 'Mueve el círculo naranja para caminar · desliza el dedo para mirar · toca un cuadro';
  setTimeout(() => a.classList.add('oculta'), 8000);
}
if (qs.get('prueba') === '1') window.__museo = { jugador, scene, camara };
