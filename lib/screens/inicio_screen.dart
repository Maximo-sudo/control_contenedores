import 'package:flutter/material.dart';

// archivosPrograma
import '../data/datos_locales.dart';
import '../models/contenedor.dart';
import '../models/estado_contenedor.dart';
import '../models/rol.dart';
import '../utils/matricula.dart';
import '../widgets/barra_inferior.dart';
import '../widgets/botones_barra.dart';
import '../widgets/control_llegada.dart';
import '../widgets/lista_contenedores.dart';
import '../widgets/panel.dart';
import '../widgets/titulo_app.dart';
import 'detalle_screen.dart';
import 'formulario_screen.dart';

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

  void _sustituir(Contenedor nuevo) {
    final i = _contenedores.indexWhere((c) => c.matricula == nuevo.matricula);
    if (i != -1) _contenedores[i] = nuevo;
  }

  void _cambiarRol() {
    setState(() {
      _rol = _rol.otro;
    });
    _avisar("Ahora usas la app como ${_rol.nombre} (${_rol.persona})");
  }

  Future<void> _comprobar(String matricula) async {
    final i = _contenedores.indexWhere((c) => c.matricula == matricula);
    if (i == -1) {
      await _noEsperado(matricula);
    } else if (_contenedores[i].haLlegado) {
      await _duplicado(_contenedores[i]);
    } else {
      await _registrarLlegada(_contenedores[i]);
    }
  }

  Future<void> _registrarLlegada(Contenedor contenedor) async {
    final llegado = await Navigator.push<Contenedor>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioScreen(contenedor: contenedor),
      ),
    );
    if (llegado == null || !mounted) return;

    setState(() {
      _sustituir(llegado);
    });
    _avisar(
      llegado.tieneIncidencia
          ? "${llegado.matriculaConEspacios} recibido con incidencia"
          : "${llegado.matriculaConEspacios} recibido",
    );
  }

  Future<void> _duplicado(Contenedor c) async {
    await showDialog<void>(
      context: context,
      builder: (contextoDialogo) => AlertDialog(
        icon: const Icon(Icons.content_copy, size: 40),
        title: const Text("Ya está registrado"),
        content: Text(
          "${c.matriculaConEspacios} llegó a las ${c.horaLlegadaTexto}. "
              "No se puede recibir dos veces.",
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(contextoDialogo),
            child: const Text("Entendido"),
          ),
        ],
      ),
    );
  }

  Future<void> _noEsperado(String matricula) async {
    final registrar = await showDialog<bool>(
      context: context,
      builder: (contextoDialogo) => AlertDialog(
        icon: Icon(
          EstadoContenedor.noEsperado.icono,
          color: EstadoContenedor.noEsperado.color,
          size: 40,
        ),
        title: const Text("No está en la lista del buque"),
        content: Text(
          "${formatearMatricula(matricula)} no se esperaba. Si lo registras, "
              "queda marcado como «No esperado».",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(contextoDialogo, false),
            child: const Text("Cancelar"),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(contextoDialogo, true),
            child: const Text("Registrar"),
          ),
        ],
      ),
    );
    if (registrar != true || !mounted) return;

    final nuevo = await Navigator.push<Contenedor>(
      context,
      MaterialPageRoute(builder: (_) => FormularioScreen(matricula: matricula)),
    );
    if (nuevo == null || !mounted) return;

    setState(() {
      _contenedores.insert(0, nuevo);
    });
    _avisar("${nuevo.matriculaConEspacios} registrado como no esperado");
  }

  void _abrirDetalle(Contenedor contenedor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleScreen(
          contenedor: contenedor,
          rol: _rol,
          onRegistrarLlegada: () => _registrarLlegada(contenedor),
          onBorrar: () => _borrar(contenedor),
        ),
      ),
    );
  }

  void _borrar(Contenedor c) {
    setState(() {
      _contenedores.removeWhere((x) => x.matricula == c.matricula);
    });
    _avisar("${c.matriculaConEspacios} quitado de la lista");
  }

  Widget _cuerpo() {
    final pendientes = _pendientes;
    final llegados = _llegados;

    return switch (_pestana) {
      0 => ListaContenedores(
        contenedores: llegados,
        cabecera: Panel(contenedores: _contenedores),
        titulo: "En la terminal (${llegados.length})",
        mensajeVacio: "Todavía no ha llegado ningún contenedor.",
        onTapContenedor: _abrirDetalle,
      ),
      _ => ListaContenedores(
        contenedores: pendientes,
        cabecera: ControlLlegada(onComprobar: _comprobar),
        titulo: "Faltan por llegar (${pendientes.length})",
        mensajeVacio: "Ha llegado todo lo de la lista del buque.",
        onTapContenedor: _abrirDetalle,
        onRegistrarLlegada: _registrarLlegada,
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