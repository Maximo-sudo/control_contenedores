import 'package:flutter/material.dart';

import '../models/contenedor.dart';
import '../models/rol.dart';
import '../widgets/fila_dato.dart';
import '../widgets/matricula_contenedor.dart';

class DetalleScreen extends StatelessWidget {
  const DetalleScreen({
    super.key,
    required this.contenedor,
    required this.rol,
    required this.onRegistrarLlegada,
    required this.onBorrar,
  });

  final Contenedor contenedor;
  final Rol rol;
  final VoidCallback onRegistrarLlegada;
  final VoidCallback onBorrar;

  Future<void> _borrar(BuildContext context) async {
    final seguro = await showDialog<bool>(
      context: context,
      builder: (contextoDialogo) => AlertDialog(
        title: const Text("¿Quitar de la lista?"),
        content: Text(
          "Se quitará ${contenedor.matriculaConEspacios} de la lista.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextoDialogo, false),
            child: const Text("Cancelar"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(contextoDialogo, true),
            child: const Text("Quitar"),
          ),
        ],
      ),
    );
    if (seguro != true || !context.mounted) return;
    Navigator.pop(context);
    onBorrar();
  }

  void _registrarLlegada(BuildContext context) {
    Navigator.pop(context);
    onRegistrarLlegada();
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    final tipo = contenedor.tipo;
    final estado = contenedor.estado;
    final observaciones = contenedor.observaciones;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle"),
        actions: [
          if (rol.esSupervisor)
            IconButton(
              tooltip: "Quitar de la lista",
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _borrar(context),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Row(
                children: [
                  Flexible(
                    child: MatriculaContenedor(
                      contenedor: contenedor,
                      grande: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: Icon(tipo.icono, color: tipo.color),
                    label: Text(tipo.nombre),
                  ),
                  Chip(
                    avatar: Icon(estado.icono, color: estado.color),
                    label: Text(estado.nombre),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (!contenedor.haLlegado) ...[
                SizedBox(
                  height: 56,
                  child: FilledButton.icon(
                    onPressed: () => _registrarLlegada(context),
                    icon: const Icon(Icons.login),
                    label: const Text("Registrar llegada"),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              Card(
                child: Column(
                  children: [
                    FilaDato(
                      icono: Icons.directions_boat_outlined,
                      etiqueta: "Buque",
                      valor: contenedor.buque,
                    ),
                    FilaDato(
                      icono: Icons.list_alt,
                      etiqueta: "En la lista del buque",
                      valor: contenedor.esperado ? "Sí" : "No",
                    ),
                    FilaDato(
                      icono: Icons.scale,
                      etiqueta: "Peso",
                      valor: contenedor.pesoTexto,
                    ),
                    FilaDato(
                      icono: Icons.lock_outline,
                      etiqueta: "Precinto",
                      valor: contenedor.precintoTexto,
                    ),
                    FilaDato(
                      icono: Icons.schedule,
                      etiqueta: "Hora de llegada",
                      valor: contenedor.horaLlegadaTexto,
                    ),
                    if (contenedor.haLlegado) ...[
                      FilaDato(
                        icono: Icons.verified_outlined,
                        etiqueta: "Precinto comprobado",
                        valor: contenedor.precintoComprobado ? "Sí" : "No",
                      ),
                      FilaDato(
                        icono: Icons.report_problem_outlined,
                        etiqueta: "Viene dañado",
                        valor: contenedor.danado ? "Sí" : "No",
                      ),
                    ],
                    FilaDato(
                      icono: Icons.qr_code_2,
                      etiqueta: "Dígito de control",
                      valor: contenedor.digitoCorrecto
                          ? "Correcto"
                          : "No cuadra",
                    ),
                  ],
                ),
              ),
              if (observaciones != null && observaciones.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text("Observaciones", style: textos.titleMedium),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(observaciones),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}