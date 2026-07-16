import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Color principal de la sección administrativa
    const Color primaryColor = Color(0xffD39A18);

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text("Panel de Reportes"),
        elevation: 0,
      ),
      
      body: Column(
        children: [
          // 1. Cabecera visual descriptiva
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Resumen General",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Estadísticas actualizadas del periodo 2026",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // 2. Cuadrícula de estadísticas
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                children: [
                  // Fila 1
                  Row(
                    children: [
                      Expanded(
                        child: _reportCard("Alumnos", "580", Icons.school, Colors.blue),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _reportCard("Docentes", "35", Icons.person, Colors.green),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Fila 2
                  Row(
                    children: [
                      Expanded(
                        child: _reportCard("Padres", "510", Icons.family_restroom, Colors.orange),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _reportCard("Matrículas", "180", Icons.assignment, Colors.red),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 3. Tarjeta de Acción: Generar Reporte Detallado
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.indigo.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.bar_chart,
                            color: Colors.indigo,
                            size: 28,
                          ),
                        ),
                        title: const Text(
                          "Reporte General",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Text("Descargar resumen académico y financiero en formato PDF."),
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () async {
                            // Mostrar mensaje de carga
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Row(
                                  children: [
                                    SizedBox(
                                      width: 20, 
                                      height: 20, 
                                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                                    ),
                                    SizedBox(width: 15),
                                    Text("Generando reporte..."),
                                  ],
                                ),
                                duration: Duration(seconds: 1),
                              ),
                            );

                            // Simular tiempo de carga
                            await Future.delayed(const Duration(seconds: 1));

                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("✅ Reporte descargado exitosamente"),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          },
                          child: const Text("Generar", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 4. Widget reutilizable mejorado para las tarjetas
  Widget _reportCard(String titulo, String cantidad, IconData icono, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        child: Column(
          children: [
            // Icono con fondo circular semitransparente
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icono,
                color: color,
                size: 32,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              cantidad,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              titulo,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}