import 'package:flutter/material.dart';

import '../models/contenedor.dart';
import 'matricula_contenedor.dart';

class TarjetaContenedor extends StatelessWidget {
  const TarjetaContenedor({
    super.key,
    required this.contenedor,
    required this.onTap,
    this.onRegistrarLlegada,
  });

  final Contenedor contenedor;
  final VoidCallback onTap;

  final VoidCallback? onRegistrarLlegada;

  @override
  Widget build(BuildContext context) {
    final tipo = contenedor.tipo;
    final estado = contenedor.estado;
    final textoEstado = contenedor.haLlegado
        ? "${estado.nombre} · llegó a las ${contenedor.horaLlegadaTexto}"
        : estado.nombre;

    return Card(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: tipo.color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(tipo.icono, color: tipo.color),
        ),
        title: Row(
          children: [
            Flexible(child: MatriculaContenedor(contenedor: contenedor)),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text("${tipo.nombre} · ${contenedor.pesoTexto}\n$textoEstado"),
        ),
        trailing: onRegistrarLlegada == null
            ? Icon(estado.icono, color: estado.color)
            : IconButton(
          tooltip: "Registrar llegada",
          icon: const Icon(Icons.login),
          onPressed: onRegistrarLlegada,
        ),
      ),
    );
  }
}