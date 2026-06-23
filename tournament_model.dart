class Tournament {
  String id;
  String title;
  String type; // Solo, Duo, Squad
  String date;
  String time;
  String prizePool;
  String roomId;
  String roomPassword;
  bool isClosed;

  Tournament({
    required this.id, required this.title, required this.type,
    required this.date, required this.time, required this.prizePool,
    this.roomId = "", this.roomPassword = "", this.isClosed = false,
  });

  Map<String, dynamic> toMap() => {
    "title": title, "type": type, "date": date, "time": time,
    "prizePool": prizePool, "roomId": roomId, "roomPassword": roomPassword,
    "isClosed": isClosed,
  };
}