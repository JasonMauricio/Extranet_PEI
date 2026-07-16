// ============================================================
// CAMBIO 2: Principio de Responsabilidad Única (SRP)
// ============================================================
// ANTES: UserModel era una clase simple que mezclaba el concepto
//        de "usuario genérico" con los datos de roles específicos.
//        No existían modelos separados por rol, todo pasaba como
//        String `rol` sin estructura.
//
// AHORA: Se crea una jerarquía de modelos con responsabilidades claras:
//        - UserModel: modelo base con datos comunes
//        - AdminModel, DocenteModel, PadreModel: modelos de rol
//          (ver archivos administrador.dart, docente.dart, padre.dart)
//
// Esto también aplica OCP: si se agrega un nuevo rol (Estudiante),
// solo se crea una nueva subclase, sin tocar UserModel.
// ============================================================

class UserModel {
  final String nombre;
  final String codigo;
  final String rol;

  const UserModel({
    required this.nombre,
    required this.codigo,
    required this.rol,
  });

  // Factory constructor para crear UserModel desde un Map (p.ej. Firestore)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      nombre: map['nombre'] ?? '',
      codigo: map['codigo'] ?? '',
      rol: map['rol'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'nombre': nombre,
        'codigo': codigo,
        'rol': rol,
      };

  // copyWith: permite modificar sin mutar el objeto original
  UserModel copyWith({String? nombre, String? codigo, String? rol}) {
    return UserModel(
      nombre: nombre ?? this.nombre,
      codigo: codigo ?? this.codigo,
      rol: rol ?? this.rol,
    );
  }
}
