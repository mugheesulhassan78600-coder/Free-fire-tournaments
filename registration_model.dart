class Registration {

  String id;
  String tournamentId;
  String userId;
  String ign;
  String ffUid;
  String status;


  Registration({
    required this.id,
    required this.tournamentId,
    required this.userId,
    required this.ign,
    required this.ffUid,
    this.status = "Pending",
  });



  Map<String, dynamic> toMap() {

    return {

      "tournamentId": tournamentId,
      "userId": userId,
      "ign": ign,
      "ffUid": ffUid,
      "status": status,

    };

  }

}