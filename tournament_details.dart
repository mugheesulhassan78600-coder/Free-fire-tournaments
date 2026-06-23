// Check if user is approved
StreamBuilder(
  stream: FirebaseFirestore.instance
      .collection('registrations')
      .where('tournamentId', isEqualTo: tourneyId)
      .where('userId', isEqualTo: currentUserId)
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.hasData && snapshot.data.docs.isNotEmpty) {
      var status = snapshot.data.docs[0]['status'];
      if (status == "Approved") {
        return Card(
          color: Colors.green.withOpacity(0.2),
          child: Text("Room ID: ${doc['roomId']} \n Pass: ${doc['roomPassword']}"),
        );
      }
    }
    return Text("Room details will be visible once your registration is approved.");
  }
)