import 'package:flutter/material.dart';

class LoginController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final codigoController = TextEditingController();
  final passwordController = TextEditingController();

  String? rol;

  bool obscurePassword = true;
  bool loading = false;

  void cambiarRol(String? value) {
    rol = value;
    notifyListeners();
  }

  void mostrarOcultarPassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    codigoController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}