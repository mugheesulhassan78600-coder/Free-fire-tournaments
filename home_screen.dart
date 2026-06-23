import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/database_service.dart';

class UserHomeScreen extends StatelessWidget {
  final String currentUserId = "USER_UID_HERE";

  UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("FF TOURNAMENTS"),
        centerTitle: true,
      ),

      body: StreamBuilder(
        stream: DatabaseService().getTournaments(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {

          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,

            itemBuilder: (context, index) {

              var doc = snapshot.data!.docs[index];

              return Card(
                margin: EdgeInsets.all(10),

                child: Padding(
                  padding: EdgeInsets.all(15),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(
                        doc['title'],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${doc['type']} | Prize: ${doc['prizePool']}",
                      ),

                      Text(
                        "${doc['date']} ${doc['time']}",
                      ),


                      ElevatedButton(
                        onPressed: () {
                          _showBookingDialog(
                            context,
                            doc.id,
                          );
                        },

                        child: Text("JOIN"),
                      ),


                      StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection('registrations')
                            .where(
                              'tournamentId',
                              isEqualTo: doc.id,
                            )
                            .where(
                              'userId',
                              isEqualTo: currentUserId,
                            )
                            .snapshots(),


                        builder: (context, snap) {

                          if (snap.hasData &&
                              snap.data!.docs.isNotEmpty) {

                            var status =
                            snap.data!.docs[0]['status'];


                            if (status == "Approved") {

                              return Card(
                                color: Colors.green,

                                child: Padding(
                                  padding: EdgeInsets.all(10),

                                  child: Text(
                                    "Room ID: ${doc['roomId']}\n"
                                    "Password: ${doc['roomPassword']}",
                                  ),
                                ),
                              );
                            }
                          }


                          return Text(
                            "Room details will be visible after approval.",
                          );
                        },
                      )

                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }



  void _showBookingDialog(
      BuildContext context,
      String tId,
      ) {

    TextEditingController ign =
    TextEditingController();

    TextEditingController uid =
    TextEditingController();


    showDialog(

      context: context,

      builder: (context)=>AlertDialog(

        title: Text("Enter Details"),


        content: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            TextField(
              controller: ign,
              decoration: InputDecoration(
                hintText: "In Game Name",
              ),
            ),


            TextField(
              controller: uid,
              decoration: InputDecoration(
                hintText: "Free Fire UID",
              ),
            ),

          ],
        ),


        actions: [

          ElevatedButton(

            onPressed: (){

              DatabaseService()
                  .registerPlayer(
                  tId,
                  currentUserId,
                  ign.text,
                  uid.text
              );


              Navigator.pop(context);

            },

            child: Text("Register"),
          )

        ],
      ),
    );
  }
}