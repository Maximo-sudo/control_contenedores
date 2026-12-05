import 'package:flutter/material.dart';

import '../models/estado_contenedor.dart';

class DatoPanel extends StatelessWidget {
  const DatoPanel({super.key, required this.estado, required this.valor});

  final EstadoContenedor estado;
  final int valor;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return Container(
      width: 160,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: estado.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(estado.icono, color: estado.color),
          const SizedBox(height: 12),
          Text(
            "$valor",
            style: textos.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(estado.nombre),
        ],
      ),
    );
  }
}