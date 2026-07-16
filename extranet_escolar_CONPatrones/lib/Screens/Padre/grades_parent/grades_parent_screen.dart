import 'package:flutter/material.dart';

class GradesParentScreen extends StatelessWidget {
  const GradesParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Ampliamos los datos para que tengan más contexto (profesor, icono y nota numérica)
    final List<Map<String, dynamic>> notas = [
      {"curso": "Matemática", "nota": 18, "docente": "Prof. Carlos Ruiz", "icono": Icons.calculate},
      {"curso": "Comunicación", "nota": 16, "docente": "Prof. Ana Gómez", "icono": Icons.menu_book},
      {"curso": "Historia", "nota": 20, "docente": "Prof. Luis Pérez", "icono": Icons.history_edu},
      {"curso": "Física", "nota": 10, "docente": "Prof. María López", "icono": Icons.science}, // Ejemplo de nota baja
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5), // Fondo gris clarito para resaltar las tarjetas
      
      appBar: AppBar(
        title: const Text("Libreta de Notas"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0, // Quitamos la sombra para que se fusione con la cabecera
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Descargar Boleta',
            onPressed: () {
              // Acción simulada de descargar PDF
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Descargando boleta de notas...')),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // 2. Cabecera con información del alumno
          Container(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30, top: 10),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: Colors.green),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Juanito Pérez", // Aquí luego pondrás el nombre dinámico del modelo
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "3er Grado - Secundaria | II Bimestre",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),
          
          // 3. Lista de Notas usando Expanded para que ocupe el resto de la pantalla
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: notas.length,
              itemBuilder: (context, index) {
                final nota = notas[index];
                final int valorNota = nota["nota"];
                
                // Lógica simple: Si la nota es 11 o mayor es aprobado (azul), si no, desaprobado (rojo)
                final bool aprobado = valorNota >= 11;

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    
                    // Icono del curso con un fondo sutil
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(nota["icono"], color: Colors.green),
                    ),
                    
                    // Nombre del curso
                    title: Text(
                      nota["curso"],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    
                    // Profesor asignado
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(nota["docente"]),
                    ),
                    
                    // Caja de la calificación con color dinámico
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      decoration: BoxDecoration(
                        color: aprobado ? Colors.blue.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        valorNota.toString().padLeft(2, '0'), // Agrega un cero a la izquierda si es menor a 10 (ej: 08)
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: aprobado ? Colors.blue[700] : Colors.red[700],
                        ),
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
}