import 'package:flutter/material.dart';

class TournamentCard extends StatelessWidget {

  final String title;
  final String type;
  final String prize;
  final String date;
  final String time;


  const TournamentCard({
    super.key,
    required this.title,
    required this.type,
    required this.prize,
    required this.date,
    required this.time,
  });


  @override
  Widget build(BuildContext context) {

    return Card(

      margin: EdgeInsets.all(10),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),


      child: Padding(

        padding: EdgeInsets.all(15),


        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,


          children: [


            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),


            Text("Mode: $type"),

            Text("Prize: $prize"),

            Text("Date: $date"),

            Text("Time: $time"),


          ],

        ),

      ),

    );

  }

}