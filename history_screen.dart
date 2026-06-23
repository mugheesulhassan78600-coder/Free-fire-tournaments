import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class HistoryScreen extends StatelessWidget {

  final String userId = "USER_UID_HERE";


  const HistoryScreen({super.key});


  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title: Text("My Registrations"),
      ),


      body: StreamBuilder(

        stream: FirebaseFirestore.instance
            .collection('registrations')
            .where(
              'userId',
              isEqualTo: userId,
            )
            .snapshots(),


        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {


          if (!snapshot.hasData) {

            return Center(
              child: CircularProgressIndicator(),
            );

          }


          if (snapshot.data!.docs.isEmpty) {

            return Center(
              child: Text(
                "No Tournament Joined",
              ),
            );

          }



          return ListView.builder(


            itemCount: snapshot.data!.docs.length,


            itemBuilder: (context, index) {


              var data = snapshot.data!.docs[index];



              return Card(


                margin: EdgeInsets.all(10),


                child: ListTile(


                  title: Text(
                    "IGN: ${data['ign']}",
                  ),


                  subtitle: Text(
                    "Status: ${data['status']}",
                  ),


                  trailing: Icon(
                    Icons.sports_esports,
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