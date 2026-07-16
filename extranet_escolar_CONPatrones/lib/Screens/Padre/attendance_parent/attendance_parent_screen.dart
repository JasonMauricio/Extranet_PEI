import 'package:flutter/material.dart';

class AttendanceParentScreen extends StatelessWidget {
  const AttendanceParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Datos estructurados con fecha, estado y observaciones
    final List<Map<String, dynamic>> asistencias = [
      {"fecha": "24 Jun 2026", "estado": "Presente", "observacion": "Asistencia regular"},
      {"fecha": "23 Jun 2026", "estado": "Tardanza", "observacion": "Llegó 15 min tarde"},
      {"fecha": "22 Jun 2026", "estado": "Falta", "observacion": "Falta sin justificar"},
      {"fecha": "21 Jun 2026", "estado": "Presente", "observacion": "Asistencia regular"},
      {"fecha": "20 Jun 2026", "estado": "Presente", "observacion": "Asistencia regular"},
    ];

    // Variables para el resumen (calculadas dinámicamente)
    final int totalPresentes = asistencias.where((a) => a["estado"] == "Presente").length;
    final int totalFaltas = asistencias.where((a) => a["estado"] == "Falta").length;

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5), // Fondo unificado con el resto de la app
      
      appBar: AppBar(
        title: const Text("Registro de Asistencia"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 2. Cabecera con datos del alumno y panel de resumen
          Container(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                // Info del alumno
                const Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 30, color: Colors.green),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Juanito Pérez",
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Junio 2026",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),
                
                // Panel de resumen (Presentes vs Faltas)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSummaryItem("Presentes", totalPresentes.toString(), Icons.check_circle),
                      Container(height: 40, width: 1, color: Colors.white54), // Divisor
                      _buildSummaryItem("Faltas", totalFaltas.toString(), Icons.cancel),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),

          // 3. Lista de Asistencias
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: asistencias.length,
              itemBuilder: (context, index) {
                final asistencia = asistencias[index];
                final estado = asistencia["estado"];
                
                // Lógica de colores e iconos según el estado
                Color colorEstado;
                IconData iconoEstado;

                if (estado == "Presente") {
                  colorEstado = Colors.green;
                  iconoEstado = Icons.check_circle;
                } else if (estado == "Falta") {
                  colorEstado = Colors.red;
                  iconoEstado = Icons.cancel;
                } else {
                  colorEstado = Colors.orange;
                  iconoEstado = Icons.watch_later; // Para tardanzas
                }

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    
                    // Icono dinámico
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: colorEstado.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(iconoEstado, color: colorEstado, size: 28),
                    ),
                    
                    // Fecha
                    title: Text(
                      asistencia["fecha"],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    
                    // Observación
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(asistencia["observacion"]),
                    ),
                    
                    // Etiqueta visual del estado (Presente/Falta)
                    trailing: Text(
                      estado,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: colorEstado,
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

  // Widget auxiliar para construir el resumen superior de forma limpia
  Widget _buildSummaryItem(String titulo, String valor, IconData icono) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icono, color: Colors.white, size: 18),
            const SizedBox(width: 5),
            Text(
              titulo,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          valor,
          style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}