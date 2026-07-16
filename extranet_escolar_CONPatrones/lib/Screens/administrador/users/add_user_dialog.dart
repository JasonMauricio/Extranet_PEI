import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../controllers/users_controller.dart';
import '../../../models/user_model.dart';

class AddUserDialog extends StatefulWidget {
  const AddUserDialog({super.key});

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  // 1. Clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final codigoController = TextEditingController();

  String rol = "Administrador";

  // 2. Lista de roles para hacer el código más limpio
  final List<String> roles = [
    "Administrador",
    "Docente",
    "Padre de Familia",
  ];

  // 3. Liberar memoria de los controladores
  @override
  void dispose() {
    nombreController.dispose();
    codigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Es buena práctica obtener el provider al inicio del build
    final controller = Provider.of<UsersController>(
      context,
      listen: false,
    );

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      
      title: const Row(
        children: [
          Icon(Icons.person_add, color: Color(0xffD39A18)),
          SizedBox(width: 10),
          Text(
            "Agregar Usuario",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      
      // 4. Envolver en un Form para habilitar las validaciones
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nombreController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: "Nombre Completo",
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el nombre del usuario';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 15),
              
              TextFormField(
                controller: codigoController,
                decoration: InputDecoration(
                  labelText: "Código de Usuario",
                  prefixIcon: const Icon(Icons.badge_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese un código válido';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 15),
              
              DropdownButtonFormField<String>(
                value: rol,
                decoration: InputDecoration(
                  labelText: "Rol del Usuario",
                  prefixIcon: const Icon(Icons.admin_panel_settings_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                items: roles.map((String valor) {
                  return DropdownMenuItem<String>(
                    value: valor,
                    child: Text(valor),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    if (value != null) rol = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      
      actionsPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.grey[700],
          ),
          child: const Text("Cancelar"),
        ),
        ElevatedButton(
          onPressed: () {
            // 5. Validar antes de guardar
            if (_formKey.currentState!.validate()) {
              controller.agregar(
                UserModel(
                  nombre: nombreController.text.trim(),
                  codigo: codigoController.text.trim(),
                  rol: rol,
                ),
              );
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xffD39A18),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          child: const Text(
            "Guardar",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}