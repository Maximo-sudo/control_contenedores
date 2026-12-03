import 'package:flutter/material.dart';

enum TipoContenedor {
  seco20("Seco 20'", Icons.inventory_2, Color(0xFF1565C0)),
  seco40("Seco 40'", Icons.inventory_2, Color(0xFF2E7D32)),
  highCube40("High Cube 40'", Icons.height, Color(0xFF6A1B9A)),
  frigorifico("Frigorífico", Icons.ac_unit, Color(0xFF00838F)),
  cisterna("Cisterna", Icons.water_drop, Color(0xFFEF6C00));

  const TipoContenedor(this.nombre, this.icono, this.color);

  final String nombre;
  final IconData icono;
  final Color color;
}