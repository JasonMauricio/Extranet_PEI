import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: const BoxDecoration(
        color: Color(0xffD39A18),

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),

      padding: const EdgeInsets.symmetric(
        vertical: 30,
        horizontal: 20,
      ),

      child: Column(
        children: [

          const CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,

            child: Icon(
              Icons.school,
              color: Color(0xffD39A18),
              size: 50,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Extranet Escolar PEI",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            "Bienvenido nuevamente",
            style: TextStyle(
              color: Colors.white.withValues(alpha: .9),
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 38,
            backgroundColor: Colors.white,

            child: Icon(
              Icons.person,
              size: 45,
              color: Color(0xffD39A18),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "Luna Pineda Santos",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 21,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "Administrador",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}