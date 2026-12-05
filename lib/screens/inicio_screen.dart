import 'package:flutter/material.dart';

// archivosPrograma
import '../data/datos_locales.dart';
import '../models/contenedor.dart';
import '../models/rol.dart';
import '../widgets/barra_inferior.dart';
import '../widgets/botones_barra.dart';
import '../widgets/lista_contenedores.dart';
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
  final List<Contenedor> _contenedores = List.of(contenedoresIniciales);

  int _pestana = 0;
  Rol _rol = Rol.trabajador;

  List<Contenedor> get _pendientes =>
      _contenedores.where((c) => !c.haLlegado).toList();

  List<Contenedor> get _llegados =>
      _contenedores.where((c) => c.haLlegado).toList();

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

  void _abrirDetalle(Contenedor contenedor) {
    _avisar(
      "${contenedor.matriculaConEspacios}: el detalle llega en el punto 4",
    );
  }

  Widget _sinHacer(String nombre) {
    return Center(
      child: Text(nombre, style: Theme.of(context).textTheme.headlineMedium),
    );
  }

  Widget _cuerpo() {
    final llegados = _llegados;

    return switch (_pestana) {
      0 => _sinHacer("Panel"),
      1 => _sinHacer("Llegadas"),
      _ => ListaContenedores(
        contenedores: llegados,
        titulo: "En la terminal (${llegados.length})",
        mensajeVacio: "Todavía no ha llegado ningún contenedor.",
        onTapContenedor: _abrirDetalle,
      ),
    };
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
        pendientes: _pendientes.length,
        onCambio: (i) => setState(() => _pestana = i),
      ),
    );
  }
}