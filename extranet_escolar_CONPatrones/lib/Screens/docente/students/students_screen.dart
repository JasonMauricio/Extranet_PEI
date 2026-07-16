import 'package:flutter/material.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xffD39A18);

    // Enriquecemos la lista con mapas para incluir más contexto escolar
    final List<Map<String, dynamic>> estudiantes = [
      {"nombre": "Juan Pérez", "codigo": "EST-001", "grado": "3ro Secundaria"},
      {"nombre": "María López", "codigo": "EST-002", "grado": "3ro Secundaria"},
      {"nombre": "Carlos Díaz", "codigo": "EST-003", "grado": "3ro Secundaria"},
      {"nombre": "Ana Torres", "codigo": "EST-004", "grado": "3ro Secundaria"},
      {"nombre": "Luis Rojas", "codigo": "EST-005", "grado": "3ro Secundaria"},
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        title: const Text("Mis Estudiantes"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        itemCount: estudiantes.length,
        itemBuilder: (context, index) {
          final estudiante = estudiantes[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              
              // Avatar con la inicial del estudiante
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: primaryColor.withOpacity(0.15),
                child: Text(
                  estudiante["nombre"].substring(0, 1),
                  style: const TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              
              title: Text(
                estudiante["nombre"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 16,
                ),
              ),
              
              // Subtítulo con detalles adicionales
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 5),
                  Text(
                    "Código: ${estudiante["codigo"]}",
                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  ),
                  Text(
                    "Grado: ${estudiante["grado"]}",
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
              
              // Botón para ver el perfil del estudiante
              trailing: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  tooltip: "Ver perfil",
                  onPressed: () {
                    // Aquí iría la navegación a la pantalla de perfil del estudiante
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Abriendo perfil de ${estudiante['nombre']}"),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}