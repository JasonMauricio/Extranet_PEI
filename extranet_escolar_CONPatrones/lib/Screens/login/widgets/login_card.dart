import 'package:flutter/material.dart';

import '../../../controllers/login_controller.dart';
import 'package:provider/provider.dart';
import 'login_title.dart';
import 'role_dropdown.dart';
import 'custom_textfield.dart';
import 'forgot_password.dart';
import 'login_button.dart';

class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {

  @override
  Widget build(BuildContext context) {
final loginController = Provider.of<LoginController>(context);
    return Align(
      alignment: Alignment.bottomCenter,

      child: Container(

        width: double.infinity,

        height: MediaQuery.of(context).size.height * .72,

        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 20,
        ),

        decoration: const BoxDecoration(

          color: Color(0xFFFFFBEA),

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),

        ),

        child: Form(

          key: loginController.formKey,

          child: Column(

            children: [

              const LoginTitle(),

              RoleDropdown(controller: loginController),

              const SizedBox(height: 15),

              CustomTextField(

                controller: loginController.codigoController,

                label: "Código",

                icon: Icons.person,

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Ingrese su código";
                  }

                  return null;

                },

              ),

              CustomTextField(

                controller: loginController.passwordController,

                label: "Contraseña",

                icon: Icons.lock,

                obscure: loginController.obscurePassword,

                suffixIcon: IconButton(

                  icon: Icon(

                    loginController.obscurePassword
                        ? Icons.visibility_off
                        : Icons.visibility,

                  ),

                  onPressed: () {

                      loginController.mostrarOcultarPassword();

                  },

                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {

                    return "Ingrese su contraseña";

                  }

                  return null;

                },

              ),

              const SizedBox(height: 15),

              const ForgotPassword(),

              const Spacer(),

             const LoginButton(),

              const SizedBox(height: 20),

            ],

          ),

        ),

      ),

    );

  }

}