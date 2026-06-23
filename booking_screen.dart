import 'package:flutter/material.dart';
import '../../services/database_service.dart';


class BookingScreen extends StatefulWidget {

  final String tournamentId;

  const BookingScreen({
    super.key,
    required this.tournamentId,
  });


  @override
  State<BookingScreen> createState() => _BookingScreenState();

}



class _BookingScreenState extends State<BookingScreen> {


  final ignController = TextEditingController();

  final uidController = TextEditingController();



  void register() async {


    await DatabaseService().registerPlayer(

      widget.tournamentId,

      "USER_UID_HERE",

      ignController.text,

      uidController.text,

    );



    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(
        content: Text("Registration Sent"),
      ),

    );


    Navigator.pop(context);


  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title: Text("Join Tournament"),
      ),


      body: Padding(

        padding: EdgeInsets.all(20),


        child: Column(

          children: [


            TextField(

              controller: ignController,

              decoration: InputDecoration(
                hintText: "In Game Name",
              ),

            ),



            TextField(

              controller: uidController,

              decoration: InputDecoration(
                hintText: "Free Fire UID",
              ),

            ),



            SizedBox(height:20),



            ElevatedButton(

              onPressed: register,

              child: Text("Register"),

            )

          ],

        ),

      ),

    );

  }

}