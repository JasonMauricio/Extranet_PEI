import 'package:flutter/material.dart';
import 'add_enrollment_dialog.dart'; // Asegúrate de que la ruta sea correcta

class EnrollmentScreen extends StatefulWidget {
  const EnrollmentScreen({super.key});

  @override
  State<EnrollmentScreen> createState() => _EnrollmentScreenState();
}

class _EnrollmentScreenState extends State<EnrollmentScreen> {
  // Color principal extraído en una variable para mantener consistencia
  final Color _primaryColor = const Color(0xffD39A18);

  final List<Map<String, String>> matriculas = [
    {
      "alumno": "Juan Pérez",
      "grado": "5to Secundaria",
      "estado": "Activo",
    },
    {
      "alumno": "María López",
      "grado": "3ro Secundaria",
      "estado": "Activo",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        title: const Text("Gestión de Matrículas"),
        elevation: 0,
      ),
      
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text("Nueva Matrícula", style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: _mostrarDialogoNuevaMatricula,
      ),
      
      body: Column(
        children: [
          // 1. Cabecera con resumen (Contador de alumnos)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
            decoration: BoxDecoration(
              color: _primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "Total Matriculados",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  "${matriculas.length}",
                  style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),

          // 2. Lógica para mostrar lista o mensaje de "Vacío"
          Expanded(
            child: matriculas.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    itemCount: matriculas.length,
                    itemBuilder: (context, index) {
                      final matricula = matriculas[index];

                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: _primaryColor.withOpacity(0.2),
                              radius: 25,
                              child: Icon(Icons.school, color: _primaryColor, size: 28),
                            ),
                            
                            title: Text(
                              matricula["alumno"]!,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 5),
                                Text(matricula["grado"]!),
                                const SizedBox(height: 5),
                                // Etiqueta visual para el Estado
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    matricula["estado"]!,
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            
                            // Botón de eliminar con confirmación
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              tooltip: 'Eliminar matrícula',
                              onPressed: () => _confirmarEliminacion(index, matricula["alumno"]!),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- MÉTODOS AUXILIARES ---

  // Método para mostrar el diálogo de creación
  void _mostrarDialogoNuevaMatricula() {
    showDialog(
      context: context,
      builder: (_) => AddEnrollmentDialog(
        onSave: (alumno, grado) {
          setState(() {
            matriculas.add({
              "alumno": alumno,
              "grado": grado,
              "estado": "Activo",
            });
          });
          
          // Mostrar mensaje de éxito
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$alumno matriculado exitosamente'),
              backgroundColor: Colors.green,
            ),
          );
        },
      ),
    );
  }

  // Método para confirmar antes de eliminar
  void _confirmarEliminacion(int index, String nombreAlumno) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Confirmar Eliminación"),
          content: Text("¿Estás seguro de que deseas eliminar la matrícula de $nombreAlumno? Esta acción no se puede deshacer."),
          actions: [
            TextButton(
              child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Eliminar", style: TextStyle(color: Colors.white)),
              onPressed: () {
                setState(() {
                  matriculas.removeAt(index);
                });
                Navigator.of(context).pop();
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Matrícula eliminada'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  // Pantalla mostrada cuando la lista está vacía
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 15),
          Text(
            "No hay matrículas registradas",
            style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            "Toca el botón '+' para agregar una nueva",
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}