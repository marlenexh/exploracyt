// Ilustraciones propias de cada profesión del taller (generadas en tool/taller_arte).

class ArteProfesion {
  const ArteProfesion(this.carpeta, this.uniforme);
  final String carpeta;
  final String uniforme;

  String get fondo => 'assets/images/taller/prof/${carpeta}_fondo.webp';
  String get zati => 'assets/images/taller/prof/${carpeta}_zati.webp';
  String vineta(int i) => 'assets/images/taller/prof/${carpeta}_v${i + 1}.webp';
}

const Map<String, ArteProfesion> arteProfesiones = {
  'Biología': ArteProfesion('biologia', 'sombrero de explorador y lupa'),
  'Ingeniería Biomédica': ArteProfesion('biomedica', 'bata médica con una prótesis'),
  'Ingeniería Forestal': ArteProfesion('forestal', 'casco forestal y un arbolito'),
  'Microbiología e Inmunología': ArteProfesion('microbiologia', 'bata, cofia y placa de Petri'),
  'Ciencias Ambientales': ArteProfesion('ambientales', 'chaleco de campo y frasco de muestras'),
  'Química': ArteProfesion('quimica', 'bata, lentes de seguridad y un matraz'),
  'Ingeniería Química': ArteProfesion('ing_quimica', 'casco naranja y un reactor de control'),
  'Química de alimentos': ArteProfesion('quimica_alimentos', 'bata, redecilla y frasco de mermelada'),
  'Química farmacéutica': ArteProfesion('farmaceutica', 'bata, cubrebocas y un jarabe'),
  'Química Industrial': ArteProfesion('quimica_industrial', 'casco blanco y jabones'),
  'Física': ArteProfesion('fisica', 'bata azul y un imán'),
  'Astrofísica': ArteProfesion('astrofisica', 'chamarra de astronomía y un telescopio'),
  'Física Cuántica': ArteProfesion('cuantica', 'bata morada, lentes y un átomo'),
  'Nanotecnología': ArteProfesion('nano', 'traje de cuarto limpio'),
  'Ingeniería Aeroespacial': ArteProfesion('aeroespacial', 'traje espacial y un cohete'),
  'Ingeniería Electrónica': ArteProfesion('electronica', 'lentes de aumento y un multímetro'),
  'Ingeniería Eléctrica': ArteProfesion('electrica', 'casco, guantes aislantes y un foco'),
  'Ingeniería Mecatrónica': ArteProfesion('mecatronica', 'casco azul y engranes'),
  'Robótica': ArteProfesion('robotica', 'gorra y un brazo robótico'),
  'Ingeniería en Telecomunicaciones': ArteProfesion('telecom', 'arnés, casco y una antena'),
  'Inteligencia artificial': ArteProfesion('ia', 'audífonos y un celular con IA'),
  'Ciencia de datos': ArteProfesion('datos', 'gafete y una laptop con gráficas'),
  'Ingeniería en Sistemas Inteligentes': ArteProfesion('sistemas_inteligentes', 'chaleco y un sensor de humedad'),
  'Computación Biomédica': ArteProfesion('comp_biomedica', 'bata médica y audífonos'),
  'Ciencias de la Computación': ArteProfesion('ciencias_comp', 'lentes y un libro de algoritmos'),
  'Ingeniería de software': ArteProfesion('software', 'sudadera de programación y una computadora'),
  'Ingeniería en Sistemas Computacionales': ArteProfesion('sistemas_comp', 'gafete y un servidor'),
  'Informática': ArteProfesion('informatica', 'gorra y caja de herramientas de computadora'),
  'Ciberseguridad': ArteProfesion('ciberseguridad', 'sudadera de ciberseguridad y un candado'),
  'Ingeniería en Desarrollo de Videojuegos': ArteProfesion('videojuegos', 'audífonos grandes y un control de videojuegos'),
};

ArteProfesion? arteDe(String nombre) => arteProfesiones[nombre];
