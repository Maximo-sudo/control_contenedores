import '../models/contenedor.dart';
import '../models/tipo_contenedor.dart';

const String buqueEsperado = "Atlántico Express";

final List<Contenedor> contenedoresIniciales = [
  Contenedor(
    matricula: "CSQU3054383",
    tipo: TipoContenedor.seco40,
    buque: buqueEsperado,
    peso: 24.5,
    precinto: "ES1048237",
    horaLlegada: DateTime(2026, 12, 4, 7, 40),
    precintoComprobado: true,
  ),
  Contenedor(
    matricula: "MSCU4820914",
    tipo: TipoContenedor.seco20,
    buque: buqueEsperado,
    peso: 18.2,
    precinto: "ES1048251",
    horaLlegada: DateTime(2026, 12, 4, 7, 55),
    precintoComprobado: true,
  ),
  Contenedor(
    matricula: "MAEU7315521",
    tipo: TipoContenedor.frigorifico,
    buque: buqueEsperado,
    peso: 27.8,
    precinto: "ES1048266",
    horaLlegada: DateTime(2026, 12, 4, 8, 10),
    danado: true,
    precintoComprobado: true,
    observaciones: "Golpe en la puerta derecha. Avisado el transportista.",
  ),
  Contenedor(
    matricula: "CMAU9062142",
    tipo: TipoContenedor.highCube40,
    buque: buqueEsperado,
    peso: 21.0,
    precinto: "ES1048270",
    horaLlegada: DateTime(2026, 12, 4, 8, 25),
    observaciones: "El número del precinto no coincide con el papel.",
  ),
  // Este no está en la lista del buque
  Contenedor(
    matricula: "TRHU4471203",
    tipo: TipoContenedor.seco20,
    buque: buqueEsperado,
    peso: 15.3,
    esperado: false,
    precinto: "PT7730215",
    horaLlegada: DateTime(2026, 12, 4, 8, 41),
    precintoComprobado: true,
    observaciones: "No aparece en la lista. Llegó en el camión 4821 KLM.",
  ),
  const Contenedor(
    matricula: "HLXU3188402",
    tipo: TipoContenedor.seco40,
    buque: buqueEsperado,
    peso: 26.3,
    precinto: "ES1048284",
  ),
  const Contenedor(
    matricula: "TGHU5529078",
    tipo: TipoContenedor.cisterna,
    buque: buqueEsperado,
    peso: 30.1,
    precinto: "ES1048299",
    observaciones: "Aceite industrial.",
  ),
  const Contenedor(
    matricula: "OOLU8741630",
    tipo: TipoContenedor.seco20,
    buque: buqueEsperado,
    peso: 12.7,
  ),
  const Contenedor(
    matricula: "TCLU2403981",
    tipo: TipoContenedor.frigorifico,
    buque: buqueEsperado,
    peso: 25.4,
    precinto: "ES1048310",
    observaciones: "Fruta. Tiene que ir conectado a corriente.",
  ),
  const Contenedor(
    matricula: "SEGU6710251",
    tipo: TipoContenedor.highCube40,
    buque: buqueEsperado,
    peso: 19.9,
    precinto: "ES1048325",
  ),
  const Contenedor(
    matricula: "GESU1937464",
    tipo: TipoContenedor.seco40,
    buque: buqueEsperado,
    peso: 22.6,
  ),
];