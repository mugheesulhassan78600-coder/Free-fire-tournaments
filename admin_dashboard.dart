import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Management")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('registrations').where('status', isEqualTo: 'Pending').snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var reg = snapshot.data!.docs[index];
              return ListTile(
                title: Text("IGN: ${reg['ign']}"),
                subtitle: Text("UID: ${reg['ffUid']}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: Icon(Icons.check, color: Colors.green), onPressed: () {
                      FirebaseFirestore.instance.collection('registrations').doc(reg.id).update({'status': 'Approved'});
                    }),
                    IconButton(icon: Icon(Icons.close, color: Colors.red), onPressed: () {
                      FirebaseFirestore.instance.collection('registrations').doc(reg.id).update({'status': 'Rejected'});
                    }),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}