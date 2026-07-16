import 'package:flutter/material.dart';
import '../users/users_screen.dart';
import '../widgets/profile_header.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/quick_menu.dart';
import '../widgets/recent_activity.dart';
import '../enrollment/enrollment_screen.dart';
import '../reports/reports_screen.dart';
import '../settings/settings_screen.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  // Constante para mantener la consistencia del espaciado lateral
  static const _pagePadding = EdgeInsets.symmetric(horizontal: 20);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Panel Administrativo",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.notifications_none, color: Colors.black87),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ProfileHeader(),
            const SizedBox(height: 20),

            // Fila 1: Usuarios y Matrículas
            Padding(
              padding: _pagePadding,
              child: Row(
                children: [
                  Expanded(
                    child: DashboardCard(
                      title: "Usuarios",
                      value: "245",
                      icon: Icons.people,
                      color: Colors.blue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const UsersScreen()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: DashboardCard(
                      title: "Matrículas",
                      value: "180",
                      icon: Icons.school,
                      color: Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const EnrollmentScreen()),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),

            // Fila 2: Configuración y Reportes
            Padding(
              padding: _pagePadding,
              child: Row(
                children: [
                  Expanded(
                    child: DashboardCard(
                      title: "Configuración",
                      value: "Ajustes", // Cambiado de "" a un texto para mantener la simetría visual
                      icon: Icons.settings,
                      color: Colors.green,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SettingsScreen()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: DashboardCard(
                      title: "Reportes",
                      value: "12",
                      icon: Icons.bar_chart,
                      color: Colors.red,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ReportsScreen()),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            const QuickMenu(),
            const SizedBox(height: 30),

            const RecentActivity(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}