import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'add_user_dialog.dart';
import '../../../controllers/users_controller.dart';


class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final TextEditingController searchController = TextEditingController();
  final Color _primaryColor = const Color(0xffD39A18);
  
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    // Escuchar los cambios en el campo de texto para actualizar la búsqueda
    searchController.addListener(() {
      setState(() {
        _searchQuery = searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    // IMPORTANTE: Liberar el controlador de memoria al salir de la pantalla
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtenemos los usuarios del provider
    final controller = Provider.of<UsersController>(context);
    final todosLosUsuarios = controller.usuarios;

    // Filtramos la lista en base a lo que el usuario escribe
    final usuariosFiltrados = todosLosUsuarios.where((usuario) {
      return usuario.nombre.toLowerCase().contains(_searchQuery) ||
             usuario.codigo.toLowerCase().contains(_searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        title: const Text("Gestión de Usuarios"),
        elevation: 0,
      ),
      
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text("Nuevo", style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => const AddUserDialog(),
          );
        },
      ),
      
      body: Column(
        children: [
          // 1. Barra de Búsqueda
          Container(
            color: _primaryColor,
            padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Buscar por nombre o código...",
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchQuery.isNotEmpty 
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      onPressed: () => searchController.clear(),
                    )
                  : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 2. Lista de Usuarios o Estado Vacío
          Expanded(
            child: usuariosFiltrados.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 10, bottom: 80), // Padding inferior para el FAB
                    itemCount: usuariosFiltrados.length,
                    itemBuilder: (context, index) {
                      final usuario = usuariosFiltrados[index];
                      return _buildUserCard(context, usuario, controller);
                    },
                  ),
          )
        ],
      ),
    );
  }

  // --- MÉTODOS AUXILIARES ---

  // Método para construir la tarjeta de cada usuario
  Widget _buildUserCard(BuildContext context, dynamic usuario, UsersController controller) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: _primaryColor.withOpacity(0.15),
            child: Icon(Icons.person, color: _primaryColor, size: 28),
          ),
          
          title: Text(
            usuario.nombre,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              Text("Código: ${usuario.codigo}", style: TextStyle(color: Colors.grey[700])),
              const SizedBox(height: 5),
              _buildRoleChip(usuario.rol),
            ],
          ),
          
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                tooltip: 'Editar usuario',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Abriendo editor para ${usuario.nombre}")),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                tooltip: 'Eliminar usuario',
                onPressed: () => _confirmarEliminacion(context, usuario, controller),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Método visual para el rol del usuario
  Widget _buildRoleChip(String rol) {
    Color chipColor;
    switch (rol) {
      case "Administrador":
        chipColor = Colors.red;
        break;
      case "Docente":
        chipColor = Colors.blue;
        break;
      default:
        chipColor = Colors.green; // Padre de familia, etc.
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        rol,
        style: TextStyle(
          color: chipColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  // Diálogo de confirmación para eliminar
  void _confirmarEliminacion(BuildContext context, dynamic usuario, UsersController controller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Confirmar Eliminación"),
        content: Text("¿Desea eliminar de forma permanente a ${usuario.nombre}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              controller.eliminar(usuario);
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Usuario eliminado exitosamente"),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text("Eliminar", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  // Pantalla mostrada cuando la lista o búsqueda está vacía
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 15),
          Text(
            _searchQuery.isEmpty ? "No hay usuarios registrados" : "No se encontraron resultados",
            style: TextStyle(fontSize: 18, color: Colors.grey[600], fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            _searchQuery.isEmpty ? "Toca 'Nuevo' para agregar uno" : "Intenta con otro nombre o código",
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}