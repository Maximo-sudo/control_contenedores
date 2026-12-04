String formatearHora(DateTime hora) {
  final horas = hora.hour.toString().padLeft(2, "0");
  final minutos = hora.minute.toString().padLeft(2, "0");
  return "$horas:$minutos";
}