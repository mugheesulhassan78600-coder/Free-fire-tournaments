import 'package:flutter/material.dart';
import '../../services/database_service.dart';
import '../../models/tournament_model.dart';


class CreateTournament extends StatefulWidget {

  const CreateTournament({super.key});


  @override
  State<CreateTournament> createState() => _CreateTournamentState();

}



class _CreateTournamentState extends State<CreateTournament> {


  final title = TextEditingController();
  final type = TextEditingController();
  final date = TextEditingController();
  final time = TextEditingController();
  final prize = TextEditingController();



  void create() async {


    Tournament tournament = Tournament(

      id: "",

      title: title.text,

      type: type.text,

      date: date.text,

      time: time.text,

      prizePool: prize.text,

    );


    await DatabaseService()
        .addTournament(tournament);



    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(
        content: Text("Tournament Created"),
      ),

    );


  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title: Text("Create Tournament"),
      ),


      body: Padding(

        padding: EdgeInsets.all(20),


        child: Column(

          children: [


            TextField(
              controller: title,
              decoration: InputDecoration(
                hintText: "Tournament Name",
              ),
            ),


            TextField(
              controller: type,
              decoration: InputDecoration(
                hintText: "Solo / Duo / Squad",
              ),
            ),


            TextField(
              controller: date,
              decoration: InputDecoration(
                hintText: "Date",
              ),
            ),


            TextField(
              controller: time,
              decoration: InputDecoration(
                hintText: "Time",
              ),
            ),


            TextField(
              controller: prize,
              decoration: InputDecoration(
                hintText: "Prize Pool",
              ),
            ),


            SizedBox(height:20),


            ElevatedButton(

              onPressed: create,

              child: Text("Create"),

            )

          ],

        ),

      ),

    );

  }

}