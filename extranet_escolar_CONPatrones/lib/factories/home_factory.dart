import 'package:flutter/material.dart';

import '../Screens/administrador/home/admin_home.dart';
import '../Screens/docente/docente_home.dart';
import '../Screens/Padre/padre_home.dart';

// ============================================================
// CAMBIO 3: Patrón de Diseño FACTORY + Principio OCP
// ============================================================
// ANTES: En login_button.dart había un switch/case que decidía
//        qué pantalla mostrar según el rol:
//
//   switch (controller.rol) {
//     case "Administrador": Navigator.push(...AdminHome()...); break;
//     case "Docente":       Navigator.push(...DocenteHome()...); break;
//     case "Padre":         Navigator.push(...PadreHome()...); break;
//   }
//
//   PROBLEMA: cada vez que se agrega un nuevo rol, hay que modificar
//   login_button.dart (viola OCP). La lógica de construcción de pantallas
//   mezclada con la lógica de UI (viola SRP).
//
// AHORA: Se aplica el PATRÓN FACTORY:
//   - HomeFactory centraliza la creación de la pantalla de inicio
//   - LoginButton solo llama HomeFactory.create(rol) → recibe un Widget
//   - Para agregar un nuevo rol (ej: "Estudiante"), solo se toca HomeFactory
//     (abierto para extensión, cerrado para modificación → OCP)
//   - SRP: la responsabilidad de "construir la pantalla correcta" vive
//     exclusivamente en HomeFactory
// ============================================================

/// Interfaz del Factory (DIP: la capa superior depende de esta abstracción)
abstract class IHomeFactory {
  /// Devuelve el Widget de home correspondiente al [rol].
  /// Lanza [ArgumentError] si el rol no es reconocido.
  Widget create(String rol);
}

/// Implementación concreta del Factory de pantallas de inicio
class HomeFactory implements IHomeFactory {
  // Constructor privado para controlar instanciación
  const HomeFactory._();

  // Instancia singleton (no es obligatorio, pero evita crear objetos innecesarios)
  static const HomeFactory instance = HomeFactory._();

  @override
  Widget create(String rol) {
    // -------------------------------------------------------
    // PUNTO DE EXTENSIÓN: para agregar un nuevo rol, solo se
    // añade un case aquí. Ningún otro archivo necesita cambiar.
    // -------------------------------------------------------
    switch (rol) {
      case 'Administrador':
        return const AdminHome();

      case 'Docente':
        return const DocenteHome();

      case 'Padre de Familia':
        return const PadreHome();

      default:
        // Falla explícitamente si llega un rol desconocido
        throw ArgumentError('Rol desconocido: "$rol". '
            'Agrega el caso correspondiente en HomeFactory.');
    }
  }
}
