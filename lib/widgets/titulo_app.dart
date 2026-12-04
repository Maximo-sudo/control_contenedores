import 'package:flutter/material.dart';

class TituloApp extends StatelessWidget {
  const TituloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset("assets/images/logo.png", width: 32, height: 32,),
        const SizedBox(width: 12),
        const Flexible(
          child: Text(
            "Control de contenedores", overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }
}