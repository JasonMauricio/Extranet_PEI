import 'package:flutter/material.dart';
import '../../../controllers/login_controller.dart';

class RoleDropdown extends StatelessWidget {
  final LoginController controller;

  const RoleDropdown({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: controller.rol,
      decoration: InputDecoration(
        labelText: "Rol",
        prefixIcon: const Icon(Icons.people),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: const [
        DropdownMenuItem(
          value: "Administrador",
          child: Text("Administrador"),
        ),
        DropdownMenuItem(
          value: "Docente",
          child: Text("Docente"),
        ),
        DropdownMenuItem(
          value: "Padre de Familia",
          child: Text("Padre de Familia"),
        ),
      ],
      onChanged: controller.cambiarRol,
      validator: (value) {
        if (value == null) {
          return "Seleccione un rol";
        }
        return null;
      },
    );
  }
}