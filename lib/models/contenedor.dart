import '../utils/formato.dart';
import '../utils/matricula.dart';
import 'estado_contenedor.dart';
import 'tipo_contenedor.dart';

class Contenedor {
  const Contenedor({
    required this.matricula,
    required this.tipo,
    required this.buque,
    required this.peso,
    this.esperado = true,
    this.horaLlegada,
    this.precinto,
    this.danado = false,
    this.precintoComprobado = false,
    this.observaciones,
  });

  final String matricula;
  final TipoContenedor tipo;
  final String buque;
  final double peso;
  final bool esperado;
  final DateTime? horaLlegada;
  final String? precinto;
  final bool danado;
  final bool precintoComprobado;
  final String? observaciones;

  bool get haLlegado => horaLlegada != null;
  bool get tieneIncidencia => haLlegado && (danado || !precintoComprobado);
  String get matriculaConEspacios => formatearMatricula(matricula);
  bool get digitoCorrecto => validarMatricula(matricula) == null;
  String get horaLlegadaTexto => horaLlegada == null ? "Pendiente" : formatearHora(horaLlegada!);
  String get pesoTexto => "${peso.toStringAsFixed(1)} t";
  String get precintoTexto => precinto ?? "Sin precinto";

  EstadoContenedor get estado {
    if (!haLlegado) return EstadoContenedor.pendiente;
    if (!esperado) return EstadoContenedor.noEsperado;
    if (tieneIncidencia) return EstadoContenedor.incidencia;
    return EstadoContenedor.recibido;
  }

  String get motivoIncidencia {
    if (danado && !precintoComprobado) {
      return "Llegó dañado · Precinto sin comprobar";
    }
    if (danado) return "Llegó dañado";
    if (!precintoComprobado) return "Precinto sin comprobar";
    return "";
  }

  Contenedor copyWith({
    TipoContenedor? tipo,
    String? buque,
    double? peso,
    bool? esperado,
    DateTime? horaLlegada,
    String? precinto,
    bool? danado,
    bool? precintoComprobado,
    String? observaciones,
  }) {
    return Contenedor(
      matricula: matricula,
      tipo: tipo ?? this.tipo,
      buque: buque ?? this.buque,
      peso: peso ?? this.peso,
      esperado: esperado ?? this.esperado,
      horaLlegada: horaLlegada ?? this.horaLlegada,
      precinto: precinto ?? this.precinto,
      danado: danado ?? this.danado,
      precintoComprobado: precintoComprobado ?? this.precintoComprobado,
      observaciones: observaciones ?? this.observaciones,
    );
  }
}