import 'package:flutter/material.dart';

import '../models/contenedor.dart';

class MatriculaContenedor extends StatelessWidget {
  const MatriculaContenedor({
    super.key,
    required this.contenedor,
    this.grande = false,
  });

  final Contenedor contenedor;

  final bool grande;

  @override
  Widget build(BuildContext context) {
    final m = contenedor.matricula;
    final estilo = TextStyle(
      color: Colors.white,
      fontSize: grande ? 26 : 15,
      fontWeight: FontWeight.bold,
      letterSpacing: grande ? 3 : 1.5,
    );

    final principal = m.length == 11
        ? "${m.substring(0, 4)} ${m.substring(4, 10)}"
        : m;
    final digito = m.length == 11 ? m.substring(10) : "?";

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: grande ? 20 : 10,
            vertical: grande ? 14 : 6,
          ),
          decoration: BoxDecoration(
            color: Color.lerp(contenedor.tipo.color, Colors.black, 0.35),
            borderRadius: BorderRadius.circular(grande ? 12 : 6),
          ),
          child: Wrap(
            spacing: grande ? 12 : 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(principal, style: estilo),
              Container(
                padding: EdgeInsets.symmetric(horizontal: grande ? 8 : 4),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: grande ? 2.5 : 1.5,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(digito, style: estilo),
              ),
            ],
          ),
        ),
        if (!contenedor.digitoCorrecto)
          Positioned(
            right: -8,
            top: -8,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.priority_high,
                size: grande ? 20 : 14,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}
