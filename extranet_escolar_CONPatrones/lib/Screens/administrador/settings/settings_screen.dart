import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xffD39A18);

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text("Configuración"),
        elevation: 0,
        centerTitle: true,
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            // 1. Sección de Perfil
            const CircleAvatar(
              radius: 50,
              backgroundColor: primaryColor,
              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Administrador",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "admin@colegio.edu.pe", // Subtítulo añadido para mayor contexto
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey[600],
              ),
            ),
            
            const SizedBox(height: 40),

            // 2. Grupo de Opciones de Configuración
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildSettingsTile(
                    context: context,
                    title: "Mi Perfil",
                    icon: Icons.person_outline,
                    color: Colors.blue,
                  ),
                  const Divider(height: 1, indent: 60), // Separador sutil
                  
                  _buildSettingsTile(
                    context: context,
                    title: "Notificaciones",
                    icon: Icons.notifications_none,
                    color: Colors.orange,
                  ),
                  const Divider(height: 1, indent: 60),
                  
                  _buildSettingsTile(
                    context: context,
                    title: "Seguridad",
                    icon: Icons.lock_outline,
                    color: Colors.green,
                  ),
                  const Divider(height: 1, indent: 60),
                  
                  _buildSettingsTile(
                    context: context,
                    title: "Acerca del Sistema",
                    icon: Icons.info_outline,
                    color: Colors.purple,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 3. Botón de Cerrar Sesión Mejorado
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade50, // Fondo claro
                foregroundColor: Colors.red, // Texto e icono rojo
                elevation: 0, // Sin sombra para estilo moderno
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: BorderSide(color: Colors.red.shade200), // Borde sutil
                ),
              ),
              onPressed: () => _mostrarDialogoCerrarSesion(context),
              icon: const Icon(Icons.logout),
              label: const Text(
                "Cerrar Sesión",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- MÉTODOS AUXILIARES ---

  // Método reutilizable para construir cada opción del menú
  Widget _buildSettingsTile({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {
        // Simulación de navegación
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Redirigiendo a $title...')),
        );
      },
    );
  }

  // Cuadro de diálogo de confirmación para cerrar sesión
  void _mostrarDialogoCerrarSesion(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Cerrar Sesión"),
          content: const Text("¿Estás seguro de que deseas salir del sistema?"),
          actions: [
            TextButton(
              child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Salir", style: TextStyle(color: Colors.white)),
              onPressed: () {
                // Primero cierra el diálogo, luego navega hacia atrás (cierra sesión)
                Navigator.of(context).pop(); 
                Navigator.pop(context); 
              },
            ),
          ],
        );
      },
    );
  }
}