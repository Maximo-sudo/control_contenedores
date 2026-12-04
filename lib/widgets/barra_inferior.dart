import 'package:flutter/material.dart';

class BarraInferior extends StatelessWidget {
  const BarraInferior({
      super.key,
      required this.pestana,
      required this.sinAutorizar,
      required this.pendientes,
      required this.onCambio
  });

  final int pestana;
  final int sinAutorizar;
  final int pendientes;
  final ValueChanged<int> onCambio;

  Widget _iconoConNumero(IconData icono, int numero) {
    return Badge(
      label: Text("$numero"),
      isLabelVisible: numero >= 0,
      child: Icon(icono),
    );
  }


  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: pestana,
      onDestinationSelected: onCambio,
      destinations: [

        NavigationDestination(
          icon: _iconoConNumero(Icons.dashboard_outlined, sinAutorizar),
          selectedIcon: _iconoConNumero(Icons.dashboard, sinAutorizar),
          label: "Panel",
        ),

        NavigationDestination(
          icon: _iconoConNumero(Icons.local_shipping_outlined, pendientes),
          selectedIcon: _iconoConNumero(Icons.local_shipping, pendientes),
          label: "Llegadas",
        ),

        const NavigationDestination(
          icon: Icon(Icons.warehouse_outlined),
          selectedIcon: Icon(Icons.warehouse),
          label: "Terminal",
        ),

        const NavigationDestination(
          icon: Icon(Icons.history),
          selectedIcon: Icon(Icons.history_toggle_off),
          label: "Historial",
        ),
      ],
    );
  }
}