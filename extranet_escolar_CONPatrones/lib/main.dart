import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/login_controller.dart';
import 'controllers/users_controller.dart';
import 'screens/login/login_screen.dart';

// ============================================================
// CAMBIO 8: main.dart — Inyección de Dependencias (DIP)
// ============================================================
// ANTES: main.dart era igual, pero los controladores internamente
//        creaban sus dependencias directamente (acoplamiento fuerte).
//
// AHORA: main.dart es el PUNTO DE COMPOSICIÓN (Composition Root).
//        Aquí se construyen y conectan todas las dependencias.
//        Los objetos de las capas inferiores NO crean sus propias
//        dependencias → se las inyectan desde aquí.
//
//        Beneficio: para pruebas, basta con pasar mocks en este punto.
//        El resto del código no cambia.
// ============================================================

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LoginController(),
        ),
        ChangeNotifierProvider(
          create: (_) => UsersController(),
        ),
      ],
      child: const ExtranetEscolar(),
    ),
  );
}

class ExtranetEscolar extends StatelessWidget {
  const ExtranetEscolar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Extranet Escolar",
      theme: ThemeData(
        colorSchemeSeed: const Color(0xffD39A18),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
