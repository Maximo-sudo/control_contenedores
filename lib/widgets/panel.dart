import 'package:flutter/material.dart';

import '../data/datos_locales.dart';
import '../models/contenedor.dart';
import '../models/estado_contenedor.dart';
import 'dato_panel.dart';

class Panel extends StatelessWidget {
  const Panel({super.key, required this.contenedores});

  final List<Contenedor> contenedores;

  int _cuantos(EstadoContenedor estado) =>
      contenedores.where((c) => c.estado == estado).length;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    final esperados = contenedores.where((c) => c.esperado).toList();
    final llegados = esperados.where((c) => c.haLlegado).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.directions_boat, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(buqueEsperado, style: textos.headlineSmall),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  "Han llegado $llegados de ${esperados.length} contenedores",
                  style: textos.titleMedium,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: esperados.isEmpty ? 0 : llegados / esperados.length,
                  minHeight: 10,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final estado in EstadoContenedor.values)
              DatoPanel(estado: estado, valor: _cuantos(estado)),
          ],
        ),
      ],
    );
  }
}
