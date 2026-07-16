import 'package:flutter/material.dart';
import 'grades_parent/grades_parent_screen.dart';
import 'attendance_parent/attendance_parent_screen.dart';
import 'announcements/announcements_screen.dart';
import 'payments/payments_screen.dart';

class PadreHome extends StatelessWidget {
  const PadreHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Panel Padre de Familia"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Colors.green,
              child: Icon(
                Icons.family_restroom,
                color: Colors.white,
                size: 45,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Padre de Familia",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: _card(
                    context,
                    "Notas",
                    Icons.grade,
                    Colors.blue,
                    const GradesParentScreen(),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _card(
                    context,
                    "Asistencia",
                    Icons.fact_check,
                    Colors.orange,
                    const AttendanceParentScreen(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: _card(
                    context,
                    "Comunicados",
                    Icons.campaign,
                    Colors.red,
                    const AnnouncementsScreen(),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _card(
                    context,
                    "Pagos",
                    Icons.payments,
                    Colors.green,
                    const PaymentsScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Función _card actualizada con GestureDetector y 5 parámetros
  Widget _card(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget screen,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => screen,
          ),
        );
      },
      child: Card(
        elevation: 4,
        child: Container(
          height: 130,
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}