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

    //porque lo del acerca de? y porque llamamamos aqui como a lo del build context o asi esto no lo entiendo
    void _acercaDe(BuildContext context) {
      showAboutDialog(
        context: context,
        applicationName: "Control de contenedores",
        applicationVersion: "1.0.0 · Fase 1",
        children: const [
          Text(
            "Control de los contenedores que llegan en un barco: qué se "
                "espera, qué ha llegado, qué no debería estar y dónde está "
                "cada uno.",
          ),
        ],
      );
    }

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

          IconButton(
            tooltip: "Acerca de",
            icon: const Icon(Icons.info_outline),
            onPressed: () => _acercaDe(context),
          ),
        ],
      );
    }
}