import 'package:flutter/material.dart';

enum EstadoContenedor {
  pendiente("Pendiente", Icons.schedule, Color(0xFF757575)),
  recibido("Recibido", Icons.check_circle, Color(0xFF2E7D32)),
  incidencia("Con incidencia", Icons.warning, Color(0xFFC62828)),
  noEsperado("No esperado", Icons.gpp_maybe, Color(0xFFFF8F00));

  const EstadoContenedor(this.nombre, this.icono, this.color);

  final String nombre;
  final IconData icono;
  final Color color;
}