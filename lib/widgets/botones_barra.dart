import 'package:flutter/material.dart';

// archivoDePrograma
import '../models/rol.dart';

class BotonesBarra extends StatelessWidget {
  const BotonesBarra({
    super.key,
    required this.rol,
    required this.modoOscuro,
    required this.onCambiarRol,
    required this.onCambiarTema
  });


  final Rol rol;
  final bool modoOscuro;
  final VoidCallback onCambiarRol;
  final VoidCallback onCambiarTema;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [

        IconButton(
          tooltip: "Perfil: ${rol.nombre}. Cambiar a ${rol.otro.nombre}",
          icon: Icon(rol.icono),
          onPressed: onCambiarRol,
        ),

        IconButton(
          tooltip: modoOscuro ? "Tema claro" : "Tema oscuro",
          icon: Icon(modoOscuro ? Icons.light_mode : Icons.dark_mode),
          onPressed: onCambiarTema,
        ),
      ],
    );
  }
}