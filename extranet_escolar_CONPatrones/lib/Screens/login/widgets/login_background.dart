import 'package:flutter/material.dart';

class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        // Imagen de fondo
        Positioned.fill(
          child: Image.asset(
            "assets/images/Fondo.png",
            fit: BoxFit.cover,
          ),
        ),

        // Capa oscura
        Positioned.fill(
          child: Container(
            color: Colors.black.withValues(alpha: 0.35),
          ),
        ),
      ],
    );
  }
}