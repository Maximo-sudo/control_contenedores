import 'package:flutter/material.dart';

import 'screens/inicio_screen.dart';

void main() => runApp(const ControlContenedoresApp());

class ControlContenedoresApp extends StatefulWidget {
  const ControlContenedoresApp({super.key});

  @override
  State<ControlContenedoresApp> createState() => _ControlContenedoresAppState();
}

class _ControlContenedoresAppState extends State<ControlContenedoresApp> {
  static const Color _colorMarca = Color(0xFF0D47A1);

  ThemeMode _modoTema = ThemeMode.dark;

  void _cambiarTema() {
    setState(() {
      _modoTema = _modoTema == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  ThemeData _tema(Brightness brillo) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: _colorMarca,
        brightness: brillo,
      ),
      appBarTheme: const AppBarThemeData(centerTitle: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Control de contenedores",
      debugShowCheckedModeBanner: false,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      themeMode: _modoTema,
      home: InicioScreen(
        modoOscuro: _modoTema == ThemeMode.dark,
        onCambiarTema: _cambiarTema,
      ),
    );
  }
}