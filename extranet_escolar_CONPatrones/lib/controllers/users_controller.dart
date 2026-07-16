import 'package:flutter/material.dart';
import '../models/user_model.dart';

// ============================================================
// CAMBIO 6: Principio de Segregación de Interfaces (ISP)
// ============================================================
// ANTES: UsersController tenía mezcladas las operaciones de lectura
//        y escritura (agregar, editar, eliminar) en un solo objeto.
//        Cualquier widget que solo necesitara LEER la lista tenía
//        acceso innecesario a los métodos de escritura.
//
// AHORA: Se separan en dos interfaces:
//        - IUsersReader:  solo consulta (get usuarios)
//        - IUsersWriter:  solo modificación (agregar, eliminar, editar)
//        UsersController implementa AMBAS.
//
//        Un widget de solo lectura puede recibir IUsersReader y no
//        tendrá acceso a agregar/eliminar (principio de mínimo privilegio).
// ============================================================

// --- Interfaz de lectura ---
abstract class IUsersReader {
  List<UserModel> get usuarios;
}

// --- Interfaz de escritura ---
abstract class IUsersWriter {
  void agregar(UserModel usuario);
  void eliminar(UserModel usuario);
  void editar(UserModel usuario, String nombre, String codigo, String rol);
}

// ============================================================
// SRP: UsersController solo gestiona el estado de la lista de usuarios
// ============================================================
class UsersController extends ChangeNotifier
    implements IUsersReader, IUsersWriter {
  final List<UserModel> _usuarios = [
    const UserModel(nombre: "Juan Pérez", codigo: "ADM001", rol: "Administrador"),
    const UserModel(nombre: "María López", codigo: "DOC001", rol: "Docente"),
    const UserModel(nombre: "Carlos Díaz", codigo: "PAD001", rol: "Padre de Familia"),
  ];

  @override
  List<UserModel> get usuarios => List.unmodifiable(_usuarios);

  @override
  void agregar(UserModel usuario) {
    _usuarios.add(usuario);
    notifyListeners();
  }

  @override
  void eliminar(UserModel usuario) {
    _usuarios.remove(usuario);
    notifyListeners();
  }

  @override
  void editar(UserModel usuario, String nombre, String codigo, String rol) {
    final index = _usuarios.indexOf(usuario);
    if (index == -1) return;
    // Usamos copyWith (inmutabilidad) en vez de mutar directamente
    _usuarios[index] = usuario.copyWith(
      nombre: nombre,
      codigo: codigo,
      rol: rol,
    );
    notifyListeners();
  }
}
