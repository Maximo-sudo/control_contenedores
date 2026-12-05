import 'package:flutter/material.dart';

class FilaDato extends StatelessWidget {
  const FilaDato({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.valor,
  });

  final IconData icono;
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icono),
      title: Text(etiqueta),
      trailing: Text(valor, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}