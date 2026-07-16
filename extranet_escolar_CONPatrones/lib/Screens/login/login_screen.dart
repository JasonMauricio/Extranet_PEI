import 'package:flutter/material.dart';

import 'widgets/login_background.dart';
import 'widgets/login_card.dart';
import 'widgets/school_logo.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Stack(

        children: [

          const LoginBackground(),

          const LoginCard(),

          const SchoolLogo(),

        ],
      ),
    );
  }
}