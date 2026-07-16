// ============================================================
// CAMBIO 1: Principio de Inversión de Dependencias (DIP)
// ============================================================
// ANTES: AuthService era una clase concreta que se instanciaba
//        directamente en LoginButton con `final auth = AuthService();`
//        Esto acoplaba LoginButton a la implementación concreta.
//
// AHORA: Se define una INTERFAZ (clase abstracta) `IAuthService`
//        que establece el CONTRATO de autenticación.
//        LoginButton ahora depende de la abstracción, no del detalle.
// ============================================================

// -----------------------------------------------
// INTERFAZ: contrato de autenticación (DIP)
// -----------------------------------------------
abstract class IAuthService {
  Future<bool> login({
    required String codigo,
    required String password,
    required String rol,
  });
}

// -----------------------------------------------
// IMPLEMENTACIÓN CONCRETA
// SRP: solo tiene la responsabilidad de autenticar
// -----------------------------------------------
class AuthService implements IAuthService {
  @override
  Future<bool> login({
    required String codigo,
    required String password,
    required String rol,
  }) async {
    // Simula llamada a API
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}
