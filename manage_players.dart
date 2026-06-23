import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class ManagePlayers extends StatelessWidget {

  const ManagePlayers({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Manage Players"),
      ),


      body: StreamBuilder(

        stream: FirebaseFirestore.instance
            .collection('registrations')
            .snapshots(),


        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {


          if (!snapshot.hasData) {

            return Center(
              child: CircularProgressIndicator(),
            );

          }


          return ListView.builder(


            itemCount: snapshot.data!.docs.length,


            itemBuilder: (context, index) {


              var player = snapshot.data!.docs[index];



              return Card(


                child: ListTile(


                  title: Text(
                    player['ign'],
                  ),


                  subtitle: Text(
                    "UID: ${player['ffUid']}\nStatus: ${player['status']}",
                  ),


                  trailing: Row(

                    mainAxisSize: MainAxisSize.min,


                    children: [


                      IconButton(

                        icon: Icon(
                          Icons.check,
                          color: Colors.green,
                        ),


                        onPressed: () {

                          FirebaseFirestore.instance
                              .collection('registrations')
                              .doc(player.id)
                              .update({

                            "status":"Approved"

                          });

                        },

                      ),



                      IconButton(

                        icon: Icon(
                          Icons.close,
                          color: Colors.red,
                        ),


                        onPressed: () {


                          FirebaseFirestore.instance
                              .collection('registrations')
                              .doc(player.id)
                              .update({

                            "status":"Rejected"

                          });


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

}