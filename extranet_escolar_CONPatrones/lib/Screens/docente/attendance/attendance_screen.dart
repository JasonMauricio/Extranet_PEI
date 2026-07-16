import 'package:flutter/material.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Color principal para mantener la consistencia en la app
  final Color _primaryColor = const Color(0xffD39A18);

  // Convertimos la lista de strings en una lista de mapas para manejar el estado
  // de cada alumno de forma independiente.
  final List<Map<String, dynamic>> alumnos = [
    {"nombre": "Juan Pérez", "presente": true},
    {"nombre": "María López", "presente": true},
    {"nombre": "Carlos Díaz", "presente": false},
    {"nombre": "Ana Sánchez", "presente": true},
    {"nombre": "Luis Gómez", "presente": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        title: const Text("Registro de Asistencia"),
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // Botón flotante para guardar los cambios
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.save),
        label: const Text("Guardar", style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: () {
          // Aquí iría la lógica para enviar los datos al backend o provider
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("✅ Asistencia guardada correctamente"),
              backgroundColor: Colors.green,
            ),
          );
        },
      ),

      body: Column(
        children: [
          // Cabecera con información adicional (ej. fecha)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
            decoration: BoxDecoration(
              color: _primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Clase de Matemáticas",
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 20, 
                    fontWeight: FontWeight.bold
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Fecha: 24 de Junio de 2026",
                  style: TextStyle(
                    color: Colors.white70, 
                    fontSize: 15
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),

          // Lista de alumnos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80), // Espacio para que el FAB no tape el último elemento
              itemCount: alumnos.length,
              itemBuilder: (context, index) {
                final alumno = alumnos[index];
                final isPresent = alumno["presente"] as bool;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: CheckboxListTile(
                    activeColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    
                    // Avatar con la inicial del nombre
                    secondary: CircleAvatar(
                      backgroundColor: isPresent 
                          ? _primaryColor.withOpacity(0.2) 
                          : Colors.red.withOpacity(0.1),
                      child: Text(
                        alumno["nombre"].substring(0, 1),
                        style: TextStyle(
                          color: isPresent ? _primaryColor : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    
                    title: Text(
                      alumno["nombre"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    
                    // El subtítulo cambia dinámicamente de texto y color
                    subtitle: Text(
                      isPresent ? "Presente" : "Ausente",
                      style: TextStyle(
                        color: isPresent ? Colors.green[700] : Colors.red[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    
                    value: isPresent,
                    
                    // Actualizamos el estado al tocar el checkbox
                    onChanged: (bool? newValue) {
                      setState(() {
                        alumno["presente"] = newValue ?? false;
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}