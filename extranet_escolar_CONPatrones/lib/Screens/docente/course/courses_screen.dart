import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xffD39A18);

    // Lista de cursos corregida (cambiado "urno" por "turno")
    final List<Map<String, dynamic>> cursos = [
      {
        "nombre": "Matemática", 
        "turno": "Turno Mañana", 
        "icono": Icons.calculate_outlined
      },
      {
        "nombre": "Programación", 
        "turno": "Turno Tarde", 
        "icono": Icons.computer_outlined
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("Mis Cursos"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final curso = cursos[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  curso["icono"], 
                  color: primaryColor,
                  size: 26,
                ),
              ),
              title: Text(
                curso["nombre"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 18,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  curso["turno"], // Corregido para usar la clave del mapa
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios, 
                size: 18, 
                color: Colors.grey,
              ),
              onTap: () {
                // Navegamos al detalle del curso enviando la información necesaria
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailScreen(curso: curso),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// PANTALLA DETALLE DEL CURSO (CON PESTAÑAS)
// =========================================================================
class CourseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> curso;
  const CourseDetailScreen({super.key, required this.curso});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xffD39A18);

    return DefaultTabController(
      length: 3, // Tres pestañas: Alumnos, Asistencia, Notas
      child: Scaffold(
        appBar: AppBar(
          title: Text("${curso["nombre"]} (${curso["turno"]})"),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.people_alt_outlined), text: "Alumnos"),
              Tab(icon: Icon(Icons.assignment_turned_in_outlined), text: "Asistencia"),
              Tab(icon: Icon(Icons.grade_outlined), text: "Notas"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AlumnosTab(),     // Pestaña 1: Lista de Alumnos
            _AsistenciaTab(),   // Pestaña 2: Control de Asistencia (Interactivo)
            _NotasTab(),        // Pestaña 3: Registro de Notas (Editable)
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// PESTAÑA 1: SUB-VISTA DE ALUMNOS
// =========================================================================
class _AlumnosTab extends StatelessWidget {
  const _AlumnosTab();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> estudiantes = [
      {"nombre": "Juan Pérez", "codigo": "EST-001", "grado": "3ro Secundaria"},
      {"nombre": "María López", "codigo": "EST-002", "grado": "3ro Secundaria"},
      {"nombre": "Carlos Díaz", "codigo": "EST-003", "grado": "3ro Secundaria"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: estudiantes.length,
      itemBuilder: (context, index) {
        final estudiante = estudiantes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xffD39A18).withOpacity(0.15),
              child: Text(estudiante["nombre"].substring(0, 1), style: const TextStyle(color: Color(0xffD39A18), fontWeight: FontWeight.bold)),
            ),
            title: Text(estudiante["nombre"], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Código: ${estudiante["codigo"]} | ${estudiante["grado"]}"),
          ),
        );
      },
    );
  }
}

// =========================================================================
// PESTAÑA 2: SUB-VISTA DE ASISTENCIA (STATEFUL)
// =========================================================================
class _AsistenciaTab extends StatefulWidget {
  const _AsistenciaTab();

  @override
  State<_AsistenciaTab> createState() => _AsistenciaTabState();
}

class _AsistenciaTabState extends State<_AsistenciaTab> {
  final List<Map<String, dynamic>> alumnosAsistencia = [
    {"nombre": "Juan Pérez", "presente": true},
    {"nombre": "María López", "presente": true},
    {"nombre": "Carlos Díaz", "presente": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xffD39A18),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.save),
        label: const Text("Guardar Lista"),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("✅ Asistencia del curso guardada"), backgroundColor: Colors.green),
          );
        },
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: alumnosAsistencia.length,
        itemBuilder: (context, index) {
          final alumno = alumnosAsistencia[index];
          final bool isPresent = alumno["presente"];

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: CheckboxListTile(
              activeColor: const Color(0xffD39A18),
              title: Text(alumno["nombre"], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(isPresent ? "Presente" : "Ausente", style: TextStyle(color: isPresent ? Colors.green : Colors.red, fontWeight: FontWeight.bold)),
              value: isPresent,
              onChanged: (val) {
                setState(() {
                  alumno["presente"] = val ?? false;
                });
              },
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// PESTAÑA 3: SUB-VISTA DE NOTAS (STATEFUL)
// =========================================================================
class _NotasTab extends StatefulWidget {
  const _NotasTab();

  @override
  State<_NotasTab> createState() => _NotasTabState();
}

class _NotasTabState extends State<_NotasTab> {
  final List<Map<String, dynamic>> alumnosNotas = [
    {"nombre": "Juan Pérez", "nota": 18},
    {"nombre": "María López", "nota": 16},
    {"nombre": "Carlos Díaz", "nota": 10},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(15),
      itemCount: alumnosNotas.length,
      itemBuilder: (context, index) {
        final alumno = alumnosNotas[index];
        final int nota = alumno["nota"];
        final bool aprobado = nota > 10;

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            title: Text(alumno["nombre"], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Calificación Final"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: aprobado ? Colors.green.shade50 : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: aprobado ? Colors.green.shade200 : Colors.red.shade200),
                  ),
                  child: Text(
                    nota.toString().padLeft(2, '0'),
                    style: TextStyle(fontWeight: FontWeight.bold, color: aprobado ? Colors.green.shade700 : Colors.red.shade700),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                  onPressed: () => _editarNotaDialog(index, alumno["nombre"], nota),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _editarNotaDialog(int index, String nombre, int notaActual) {
    final controller = TextEditingController(text: notaActual.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Modificar Nota"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Alumno: $nombre"),
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: 2,
              decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Nota (0-20)"),
            )
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xffD39A18)),
            onPressed: () {
              final nuevaNota = int.tryParse(controller.text);
              if (nuevaNota != null && nuevaNota >= 0 && nuevaNota <= 20) {
                setState(() {
                  alumnosNotas[index]["nota"] = nuevaNota;
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Guardar", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }
}