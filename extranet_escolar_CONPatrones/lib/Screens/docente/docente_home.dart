import 'package:flutter/material.dart';
// Ahora solo necesitamos importar la pantalla de cursos
import 'course/courses_screen.dart';

class DocenteHome extends StatelessWidget {
  const DocenteHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Azul académico elegante y profundo
    const Color primaryColor = Color(0xff11468F);

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text("Panel Docente"),
        elevation: 0,
        centerTitle: true,
      ),
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            // -------------------------------------------------------
            // BANNER SUPERIOR DE BIENVENIDA
            // -------------------------------------------------------
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              padding: const EdgeInsets.only(left: 25, right: 25, bottom: 30, top: 10),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "¡Buen día, Profesor!",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Selecciona un curso para gestionar tus alumnos, notas y control de asistencia.",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  
                  // ILUSTRACIÓN EDUCATIVA
                  SizedBox(
                    width: 95,
                    height: 95,
                    child: Image.network(
                      'https://cdn-icons-png.flaticon.com/512/3476/3476313.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 35),

            // -------------------------------------------------------
            // ACCESO PRINCIPAL CENTRALIZADO A "MIS CURSOS"
            // -------------------------------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                elevation: 2,
                shadowColor: Colors.black12,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CoursesScreen()),
                    );
                  },
                  borderRadius: BorderRadius.circular(22),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                    child: Row(
                      children: [
                        // Icono destacado
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.menu_book_rounded,
                            size: 40,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(width: 20),
                        
                        // Textos descriptivos
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mis Cursos",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Color(0xff2C3E50),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Ingresar al listado de materias",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Flecha indicadora de navegación
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.black26,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}