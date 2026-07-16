import 'package:flutter/material.dart';

class AddEnrollmentDialog extends StatefulWidget {
  final Function(String alumno, String grado) onSave;

  const AddEnrollmentDialog({
    super.key,
    required this.onSave,
  });

  @override
  State<AddEnrollmentDialog> createState() => _AddEnrollmentDialogState();
}

class _AddEnrollmentDialogState extends State<AddEnrollmentDialog> {
  // 1. Clave para validar el formulario
  final _formKey = GlobalKey<FormState>(); 
  final alumnoController = TextEditingController();
  
  String grado = "1ro Secundaria";

  // 2. Lista de grados para limpiar la creación del Dropdown
  final List<String> grados = [
    "1ro Secundaria",
    "2do Secundaria",
    "3ro Secundaria",
    "4to Secundaria",
    "5to Secundaria",
  ];

  // 3. Liberar el controlador de memoria cuando se cierra el widget
  @override
  void dispose() {
    alumnoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // Bordes redondeados del diálogo
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      
      title: const Row(
        children: [
          Icon(Icons.person_add_alt_1, color: Colors.blue),
          SizedBox(width: 10),
          Text(
            "Nueva Matrícula",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
      
      // 4. Envolvemos todo en un Form para usar la validación
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Ingrese los datos del alumno para registrar su matrícula.",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 20),
            
            // Campo de Texto Mejorado
            TextFormField(
              controller: alumnoController,
              textCapitalization: TextCapitalization.words, // Mayúsculas automáticas en cada palabra
              decoration: InputDecoration(
                labelText: "Nombre del Alumno",
                prefixIcon: const Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              // Validación: Verifica que no esté vacío
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor, ingrese el nombre.';
                }
                return null;
              },
            ),
            
            const SizedBox(height: 15),
            
            // Dropdown Mejorado
            DropdownButtonFormField<String>(
              value: grado,
              decoration: InputDecoration(
                labelText: "Grado",
                prefixIcon: const Icon(Icons.school_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              // Generamos los items iterando la lista de grados
              items: grados.map((String valor) {
                return DropdownMenuItem<String>(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  if (value != null) grado = value;
                });
              },
            ),
          ],
        ),
      ),
      
      actionsPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.grey[700], // Botón cancelar más sutil
          ),
          child: const Text("Cancelar"),
        ),
        ElevatedButton(
          onPressed: () {
            // 5. Solo ejecuta onSave si el formulario es válido (no está vacío)
            if (_formKey.currentState!.validate()) {
              widget.onSave(
                alumnoController.text.trim(), // trim() borra espacios en blanco al inicio o final
                grado,
              );
              Navigator.pop(context); // Cierra el diálogo después de guardar
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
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