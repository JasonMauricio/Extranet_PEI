import '../services/auth_service.dart';

// ============================================================
// CAMBIO 5: Extracción de Use Case — SRP + DIP
// ============================================================
// ANTES: La lógica de "llamar a auth.login y navegar según el resultado"
//        estaba DENTRO del widget LoginButton (un widget de UI no debería
//        contener lógica de negocio → viola SRP).
//
// AHORA: LoginUseCase tiene UNA sola responsabilidad:
//        ejecutar el proceso de autenticación y retornar el resultado.
//        El widget LoginButton solo llama useCase.execute(...) y reacciona
//        al resultado → la UI no sabe CÓMO se autentica.
//
// DIP: LoginUseCase depende de IAuthService (abstracción), no de
//      AuthService (concreción). Esto permite sustituir la implementación
//      (mock para pruebas, Firebase real, etc.) sin tocar LoginUseCase.
// ============================================================

class LoginUseCase {
  // ← Depende de la INTERFAZ, no de la clase concreta (DIP)
  final IAuthService _authService;

  const LoginUseCase({required IAuthService authService})
      : _authService = authService;

  /// Ejecuta el login y retorna `true` si fue exitoso.
  Future<bool> execute({
    required String codigo,
    required String password,
    required String rol,
  }) async {
    return _authService.login(
      codigo: codigo,
      password: password,
      rol: rol,
    );
  }
}
