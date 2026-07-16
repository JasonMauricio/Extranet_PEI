import 'package:flutter/material.dart';

class QuickMenu extends StatelessWidget {
  const QuickMenu({super.key});

  Widget item(IconData icon,String title){

    return Card(

      elevation: 1,

      child: ListTile(

        leading: Icon(icon,color: Colors.orange),

        title: Text(title),

        trailing: const Icon(Icons.arrow_forward_ios,size:18),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return const Padding(

      padding: EdgeInsets.symmetric(horizontal:20),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text(

            "Accesos rápidos",

            style: TextStyle(

              fontWeight: FontWeight.bold,

              fontSize:20,

            ),

          ),

          SizedBox(height:15),

        ],

      ),

    );

  }

}
