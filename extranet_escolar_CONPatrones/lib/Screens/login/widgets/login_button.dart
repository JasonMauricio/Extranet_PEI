import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../controllers/login_controller.dart';
import '../../../controllers/login_use_case.dart';
import '../../../factories/home_factory.dart';
import '../../../services/auth_service.dart';

// ============================================================
// CAMBIO 7: LoginButton limpio — SRP + Factory + DIP
// ============================================================
// ANTES: LoginButton hacía TODO:
//   1. Leía el estado del formulario
//   2. Llamaba directamente a AuthService (acoplamiento concreto)
//   3. Decidía qué pantalla mostrar (switch/case por rol)
//   4. Navegaba al destino
//   Violaba SRP: tenía múltiples razones para cambiar.
//
// AHORA: LoginButton solo tiene responsabilidad de UI:
//   1. Lee el estado del formulario (LoginController via Provider)
//   2. Delega la autenticación a LoginUseCase (que usa IAuthService)
//   3. Delega la construcción de la pantalla destino a HomeFactory
//   4. Solo navega cuando ya tiene el widget listo
//
// Para agregar un nuevo rol: SOLO se modifica HomeFactory.
// Para cambiar el servicio de auth: SOLO se cambia la implementación
//   de IAuthService (el widget no sabe cuál se usa).
// ============================================================

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<LoginController>(context);

    // ← DIP: LoginButton depende de IAuthService (interfaz), no de AuthService
    // En producción, se podría inyectar vía Provider también
    final useCase = LoginUseCase(authService: AuthService());

    // ← FACTORY: no instanciamos pantallas aquí, solo pedimos al factory
    const homeFactory = HomeFactory.instance;

    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: controller.loading
            ? null
            : () => _onLoginPressed(context, controller, useCase, homeFactory),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF39C12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: controller.loading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              )
            : const Text(
                "Iniciar sesión",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
      ),
    );
  }

  // Método extraído para mantener build() limpio (SRP dentro del widget)
  Future<void> _onLoginPressed(
    BuildContext context,
    LoginController controller,
    LoginUseCase useCase,
    IHomeFactory homeFactory, // ← DIP: depende de la interfaz
  ) async {
    if (!controller.formKey.currentState!.validate()) return;

    controller.setLoading(true);

    final ok = await useCase.execute(
      codigo: controller.codigoController.text,
      password: controller.passwordController.text,
      rol: controller.rol!,
    );

    controller.setLoading(false);

    if (!context.mounted) return;

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Credenciales incorrectas")),
      );
      return;
    }

    // ← FACTORY: una sola línea reemplaza el switch/case de 3 roles
    //   Si se agrega un nuevo rol, este código NO cambia (OCP)
    final homeWidget = homeFactory.create(controller.rol!);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => homeWidget),
    );
  }
}
