import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Datos estructurados: Ahora incluye descripciones completas y tipos de aviso
    final List<Map<String, dynamic>> comunicados = [
      {
        "titulo": "Reunión de Padres de Familia",
        "descripcion": "Se cita a todos los padres para la entrega de libretas correspondientes al II Bimestre. La asistencia es de carácter obligatorio.",
        "fecha": "Viernes, 26 Jun 7:00 PM",
        "tipo": "Importante"
      },
      {
        "titulo": "Inicio de Exámenes Parciales",
        "descripcion": "La próxima semana comienzan las evaluaciones parciales. Por favor, revisar el cronograma en la intranet.",
        "fecha": "Lunes, 29 Jun",
        "tipo": "Académico"
      },
      {
        "titulo": "Feria de Ciencias 2026",
        "descripcion": "Invitamos a toda la comunidad estudiantil a participar en la feria anual. Habrá premios para los mejores proyectos.",
        "fecha": "Jueves, 02 Jul",
        "tipo": "Evento"
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5), // Mismo fondo de la app

      appBar: AppBar(
        title: const Text("Comunicados"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          // 2. Cabecera visual del Muro Informativo
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25, top: 10),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Muro Informativo",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Mantente al día con los avisos del colegio",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 3. Lista de comunicados
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: comunicados.length,
              itemBuilder: (context, index) {
                final comunicado = comunicados[index];
                final tipo = comunicado["tipo"];

                // Lógica para asignar colores e iconos según el tipo de comunicado
                Color colorTipo;
                IconData iconoTipo;

                if (tipo == "Importante") {
                  colorTipo = Colors.red;
                  iconoTipo = Icons.warning_rounded;
                } else if (tipo == "Académico") {
                  colorTipo = Colors.blue;
                  iconoTipo = Icons.school;
                } else {
                  colorTipo = Colors.orange; // Para Eventos u otros
                  iconoTipo = Icons.event;
                }

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Fila superior: Etiqueta (Tipo) y Fecha
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: colorTipo.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Icon(iconoTipo, color: colorTipo, size: 16),
                                  const SizedBox(width: 5),
                                  Text(
                                    tipo,
                                    style: TextStyle(
                                      color: colorTipo,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Text(
                              comunicado["fecha"],
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 15),
                        
                        // Título del comunicado
                        Text(
                          comunicado["titulo"],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Cuerpo del comunicado (Descripción)
                        Text(
                          comunicado["descripcion"],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.4, // Aumenta el interlineado para mejor lectura
                          ),
                        ),
                      ],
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