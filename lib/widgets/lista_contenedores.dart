import 'package:flutter/material.dart';

import '../models/contenedor.dart';
import 'estado_vacio.dart';
import 'tarjeta_contenedor.dart';

class ListaContenedores extends StatelessWidget {
  const ListaContenedores({
    super.key,
    required this.contenedores,
    required this.titulo,
    required this.mensajeVacio,
    required this.onTapContenedor,
    this.onRegistrarLlegada,
    this.cabecera,
  });

  final List<Contenedor> contenedores;
  final String titulo;
  final String mensajeVacio;
  final ValueChanged<Contenedor> onTapContenedor;
  final ValueChanged<Contenedor>? onRegistrarLlegada;
  final Widget? cabecera;

  Widget _arriba(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (cabecera != null) ...[cabecera!, const SizedBox(height: 24)],
        Text(titulo, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        if (contenedores.isEmpty) EstadoVacio(mensaje: mensajeVacio),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: contenedores.length + 1,
          itemBuilder: (context, i) {
            if (i == 0) return _arriba(context);
            final contenedor = contenedores[i - 1];
            return TarjetaContenedor(
              contenedor: contenedor,
              onTap: () => onTapContenedor(contenedor),
              onRegistrarLlegada: onRegistrarLlegada == null
                  ? null
                  : () => onRegistrarLlegada!(contenedor),
            );
          },
        ),
      ),
    );
  }
}