import 'package:flutter/material.dart';

import '../utils/matricula.dart';

class ControlLlegada extends StatefulWidget {
  const ControlLlegada({super.key, required this.onComprobar});

  final ValueChanged<String> onComprobar;

  @override
  State<ControlLlegada> createState() => _ControlLlegadaState();
}

class _ControlLlegadaState extends State<ControlLlegada> {
  final _formKey = GlobalKey<FormState>();
  final _matriculaCtrl = TextEditingController();

  @override
  void dispose() {
    _matriculaCtrl.dispose();
    super.dispose();
  }

  void _comprobar() {
    if (!_formKey.currentState!.validate()) return;
    final matricula = limpiarMatricula(_matriculaCtrl.text);
    _matriculaCtrl.clear();
    widget.onComprobar(matricula);
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_shipping, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Llega un contenedor",
                      style: textos.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                "Escribe su matrícula. La app mira si está bien escrita, si "
                    "está en la lista del buque y si ya había llegado.",
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _matriculaCtrl,
                decoration: const InputDecoration(
                  labelText: "Matrícula del contenedor",
                  hintText: "CSQU 305438 3",
                  prefixIcon: Icon(Icons.qr_code_2),
                ),
                style: textos.titleLarge,
                validator: validarMatricula,
                onFieldSubmitted: (_) => _comprobar(),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  onPressed: _comprobar,
                  icon: const Icon(Icons.fact_check),
                  label: const Text("Comprobar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}