import 'package:flutter/material.dart';

// archivosPrograma
import '../models/rol.dart';
import '../widgets/barra_inferior.dart';
import '../widgets/botones_barra.dart';
import '../widgets/titulo_app.dart';

class InicioScreen extends StatefulWidget {
  const InicioScreen({
    super.key,
    required this.modoOscuro,
    required this.onCambiarTema,
  });

  final bool modoOscuro;
  final VoidCallback onCambiarTema;

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  int _pestana = 0;
  Rol _rol = Rol.trabajador;

  final int _sinAutorizar = 1;
  final int _pendientes = 6;

  void _avisar(String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

  void _cambiarRol() {
    setState(() {
      _rol = _rol.otro;
    });
    _avisar("Ahora usas la app como ${_rol.nombre} (${_rol.persona})");
  }
  Widget _cuerpo() {
    final nombre = switch (_pestana) {
      0 => "Panel",
      1 => "Llegadas",
      2 => "Terminal",
      _ => "Historial",
    };
    return Center(
      child: Text(nombre, style: Theme.of(context).textTheme.headlineMedium),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TituloApp(),
        actions: [
          BotonesBarra(
            rol: _rol,
            modoOscuro: widget.modoOscuro,
            onCambiarRol: _cambiarRol,
            onCambiarTema: widget.onCambiarTema,
          ),
        ],
      ),
      body: _cuerpo(),
      bottomNavigationBar: BarraInferior(
        pestana: _pestana,
        sinAutorizar: _sinAutorizar,
        pendientes: _pendientes,
        onCambio: (i) => setState(() => _pestana = i),
      ),
    );
  }
}