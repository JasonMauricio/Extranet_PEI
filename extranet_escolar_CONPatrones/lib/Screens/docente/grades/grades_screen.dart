import 'package:flutter/material.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  final Color _primaryColor = const Color(0xffD39A18);

  // Cambiamos el tipo de nota a entero (o double) para poder evaluar 
  // si está aprobado o desaprobado y cambiar el color.
  final List<Map<String, dynamic>> alumnos = [
    {"nombre": "Juan Pérez", "nota": 18},
    {"nombre": "María López", "nota": 16},
    {"nombre": "Carlos Díaz", "nota": 20},
    {"nombre": "Luis Gómez", "nota": 10}, // Ejemplo de nota desaprobatoria
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        title: const Text("Registro de Notas"),
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        itemCount: alumnos.length,
        itemBuilder: (context, index) {
          final alumno = alumnos[index];
          final int nota = alumno["nota"];
          final bool estaAprobado = nota > 10; // Lógica de aprobación (escala 0-20)

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              
              leading: CircleAvatar(
                backgroundColor: _primaryColor.withOpacity(0.15),
                child: Text(
                  alumno["nombre"].toString().substring(0, 1),
                  style: TextStyle(
                    color: _primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              title: Text(
                alumno["nombre"],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              
              subtitle: const Text("Promedio actual"),
              
              // Fila para mostrar la nota y el botón de edición juntos
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Indicador visual de la nota
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: estaAprobado ? Colors.green.shade50 : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: estaAprobado ? Colors.green.shade200 : Colors.red.shade200,
                      ),
                    ),
                    child: Text(
                      nota.toString().padLeft(2, '0'), // Formato "08", "15", etc.
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: estaAprobado ? Colors.green.shade700 : Colors.red.shade700,
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 5),
                  
                  // Botón funcional para editar la nota
                  IconButton(
                    icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                    onPressed: () => _mostrarDialogoEdicion(context, index, alumno["nombre"], nota),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- MÉTODOS AUXILIARES ---

  void _mostrarDialogoEdicion(BuildContext context, int index, String nombre, int notaActual) {
    // Controlador inicializado con la nota actual
    final TextEditingController notaController = TextEditingController(text: notaActual.toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Editar Nota"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Alumno: $nombre"),
              const SizedBox(height: 15),
              TextField(
                controller: notaController,
                keyboardType: TextInputType.number,
                maxLength: 2,
                decoration: InputDecoration(
                  labelText: "Nueva Nota",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primaryColor),
              onPressed: () {
                // Validamos que sea un número válido y esté entre 0 y 20
                final int? nuevaNota = int.tryParse(notaController.text);
                
                if (nuevaNota != null && nuevaNota >= 0 && nuevaNota <= 20) {
                  setState(() {
                    alumnos[index]["nota"] = nuevaNota;
                  });
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Por favor ingrese una nota válida (0-20)"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text("Guardar", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}