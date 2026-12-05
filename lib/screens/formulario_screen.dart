import 'package:flutter/material.dart';

import '../data/datos_locales.dart';
import '../models/contenedor.dart';
import '../models/estado_contenedor.dart';
import '../models/tipo_contenedor.dart';
import '../utils/matricula.dart';
import '../widgets/matricula_contenedor.dart';

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key, this.contenedor, this.matricula});

  final Contenedor? contenedor;
  final String? matricula;

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();

  final _buqueCtrl = TextEditingController(text: buqueEsperado);
  final _pesoCtrl = TextEditingController();
  final _precintoCtrl = TextEditingController();
  final _observacionesCtrl = TextEditingController();
  TipoContenedor? _tipo;
  bool _precintoComprobado = true;
  bool _danado = false;

  bool get _esDeLaLista => widget.contenedor != null;

  @override
  void initState() {
    super.initState();
    _observacionesCtrl.text = widget.contenedor?.observaciones ?? "";
  }

  @override
  void dispose() {
    _buqueCtrl.dispose();
    _pesoCtrl.dispose();
    _precintoCtrl.dispose();
    _observacionesCtrl.dispose();
    super.dispose();
  }

  double? _leerPeso(String? valor) =>
      double.tryParse((valor ?? "").trim().split(",").join("."));

  String? _validarPeso(String? valor) {
    final peso = _leerPeso(valor);
    if (peso == null) return "Escribe el peso en toneladas";
    if (peso <= 0 || peso > 40) return "Entre 0 y 40 toneladas";
    return null;
  }

  String? _validarBuque(String? valor) {
    if (valor == null || valor.trim().length < 3) {
      return "Escribe el nombre del buque";
    }
    return null;
  }

  String? _validarObservaciones(String? valor) {
    if (_danado && (valor == null || valor.trim().isEmpty)) {
      return "Explica el daño";
    }
    return null;
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final observaciones = _observacionesCtrl.text.trim();
    final Contenedor resultado;

    if (_esDeLaLista) {
      resultado = widget.contenedor!.copyWith(
        horaLlegada: DateTime.now(),
        precintoComprobado: _precintoComprobado,
        danado: _danado,
        observaciones: observaciones.isEmpty ? null : observaciones,
      );
    } else {
      final precinto = _precintoCtrl.text.trim().toUpperCase();
      resultado = Contenedor(
        matricula: widget.matricula!,
        tipo: _tipo!,
        buque: _buqueCtrl.text.trim(),
        peso: _leerPeso(_pesoCtrl.text)!,
        esperado: false,
        horaLlegada: DateTime.now(),
        precinto: precinto.isEmpty ? null : precinto,
        precintoComprobado: _precintoComprobado,
        danado: _danado,
        observaciones: observaciones.isEmpty ? null : observaciones,
      );
    }
    Navigator.pop(context, resultado);
  }

  Widget _resumen() {
    final c = widget.contenedor!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(c.tipo.icono, color: c.tipo.color, size: 32),
                const SizedBox(width: 12),
                Flexible(child: MatriculaContenedor(contenedor: c)),
              ],
            ),
            const SizedBox(height: 12),
            Text("${c.tipo.nombre} · ${c.pesoTexto} · ${c.precintoTexto}"),
            Text("Está en la lista del ${c.buque}"),
          ],
        ),
      ),
    );
  }

  List<Widget> _datosNoEsperado() {
    final naranja = EstadoContenedor.noEsperado.color;
    return [
      Card(
        color: naranja.withValues(alpha: 0.15),
        child: ListTile(
          leading: Icon(Icons.gpp_maybe, color: naranja, size: 32),
          title: const Text("No aparece en la lista del buque"),
          subtitle: const Text(
            "Apunta sus datos. Queda marcado como «No esperado».",
          ),
        ),
      ),
      const SizedBox(height: 16),
      TextFormField(
        initialValue: formatearMatricula(widget.matricula!),
        enabled: false,
        decoration: const InputDecoration(
          labelText: "Matrícula",
          prefixIcon: Icon(Icons.qr_code_2),
        ),
      ),
      const SizedBox(height: 16),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: DropdownButtonFormField<TipoContenedor>(
              isExpanded: true,
              initialValue: _tipo,
              decoration: const InputDecoration(
                labelText: "Tipo *",
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: [
                for (final t in TipoContenedor.values)
                  DropdownMenuItem(value: t, child: Text(t.nombre)),
              ],
              onChanged: (t) => setState(() => _tipo = t),
              validator: (t) => t == null ? "Elige un tipo" : null,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: TextFormField(
              controller: _pesoCtrl,
              decoration: const InputDecoration(
                labelText: "Peso (t) *",
                prefixIcon: Icon(Icons.scale),
              ),
              keyboardType: TextInputType.number,
              validator: _validarPeso,
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _buqueCtrl,
        decoration: const InputDecoration(
          labelText: "Buque *",
          prefixIcon: Icon(Icons.directions_boat_outlined),
        ),
        validator: _validarBuque,
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _precintoCtrl,
        decoration: const InputDecoration(
          labelText: "Número de precinto",
          prefixIcon: Icon(Icons.lock_outline),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _esDeLaLista ? "Registrar llegada" : "Contenedor no esperado",
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_esDeLaLista) _resumen() else ..._datosNoEsperado(),
                  const SizedBox(height: 24),
                  Text(
                    "Inspección",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  CheckboxListTile(
                    title: const Text("Precinto comprobado"),
                    subtitle: const Text("El número coincide y no está roto"),
                    secondary: const Icon(Icons.verified_outlined),
                    value: _precintoComprobado,
                    onChanged: (v) =>
                        setState(() => _precintoComprobado = v ?? false),
                  ),
                  SwitchListTile(
                    title: const Text("Viene dañado"),
                    secondary: const Icon(Icons.report_problem_outlined),
                    value: _danado,
                    onChanged: (v) => setState(() => _danado = v),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _observacionesCtrl,
                    decoration: const InputDecoration(
                      labelText: "Observaciones",
                      prefixIcon: Icon(Icons.notes),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 3,
                    validator: _validarObservaciones,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: _guardar,
                      icon: const Icon(Icons.save),
                      label: Text(
                        _esDeLaLista ? "Confirmar llegada" : "Registrar",
                      ),
                    ),
                  ),
                  if (!_esDeLaLista) ...[
                    const SizedBox(height: 8),
                    const Text(
                      "* Campos obligatorios",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}