import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {

  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius: BorderRadius.circular(20),

      onTap: onTap,

      child: Container(

        height: 170,

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          boxShadow: [

            BoxShadow(

              color: Colors.black.withValues(alpha: .08),

              blurRadius: 12,

              offset: const Offset(0,5),

            )

          ],

        ),

        child: Padding(

          padding: const EdgeInsets.all(18),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [

              CircleAvatar(

                radius: 28,

                backgroundColor: color.withValues(alpha: .15),

                child: Icon(
                  icon,
                  color: color,
                  size: 30,
                ),

              ),

              Text(

                value,

                style: TextStyle(

                  fontSize: 28,

                  fontWeight: FontWeight.bold,

                  color: color,

                ),

              ),

              Text(

                title,

                textAlign: TextAlign.center,

                style: const TextStyle(

                  fontWeight: FontWeight.bold,

                  fontSize: 16,

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}