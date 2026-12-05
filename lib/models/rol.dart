import 'package:flutter/material.dart';

enum Rol {
  trabajador("Trabajador", "Maximo Vidal", Icons.engineering_outlined),
  supervisor("Supervisor", "Chema Alonso", Icons.admin_panel_settings_outlined);

  const Rol(this.nombre, this.persona, this.icono);

  final String nombre;
  final String persona;
  final IconData icono;

  bool get esSupervisor => this == Rol.supervisor;
  Rol get otro => esSupervisor ? Rol.trabajador : Rol.supervisor;
}