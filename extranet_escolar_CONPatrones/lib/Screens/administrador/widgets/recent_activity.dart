import 'package:flutter/material.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  Widget activity(String title,String time){

    return Card(

      child: ListTile(

        leading: const CircleAvatar(

          backgroundColor: Colors.green,

          child: Icon(
            Icons.check,
            color: Colors.white,
          ),

        ),

        title: Text(title),

        subtitle: Text(time),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.symmetric(horizontal:20),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(

            "Actividad reciente",

            style: TextStyle(

              fontSize:20,

              fontWeight: FontWeight.bold,

            ),

          ),

          const SizedBox(height:15),

          activity("Usuario registrado","Hace 5 minutos"),

          activity("Matrícula creada","Hace 20 minutos"),

          activity("Reporte generado","Hace 1 hora"),

        ],

      ),

    );

  }

}