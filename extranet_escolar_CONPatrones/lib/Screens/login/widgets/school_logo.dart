import 'package:flutter/material.dart';

class SchoolLogo extends StatelessWidget {
  const SchoolLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      left: 0,
      right: 0,
      child: Center(
        child: Image.asset(
          "assets/images/insignia.png",
          width: 150,
        ),
      ),
    );
  }
}