import 'cloud_firestore/cloud_firestore.dart';
import '../models/tournament_model.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Create Tournament (Admin)
  Future addTournament(Tournament tourney) async {
    await _db.collection('tournaments').add(tourney.toMap());
  }

  // Register Player
  Future registerPlayer(String tId, String uid, String ign, String ffUid) async {
    await _db.collection('registrations').add({
      "tournamentId": tId,
      "userId": uid,
      "ign": ign,
      "ffUid": ffUid,
      "status": "Pending", // Pending, Approved, Rejected
    });
  }

  // Stream of Tournaments
  Stream<QuerySnapshot> getTournaments() {
    return _db.collection('tournaments').snapshots();
  }
}