import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getAttendanceStream(String userId) {
    return firestore
        .collection("userdata")
        .doc(userId)
        .collection("attendance")
        .orderBy("date", descending: true)
        .snapshots();
  }

  Future<void> checkIn(String userId, String todayId) async {
    await firestore
        .collection("userdata")
        .doc(userId)
        .collection("attendance")
        .doc(todayId)
        .set({
      "date": todayId,
      "checkIn": Timestamp.now(),
      "status": "Present",
    }, SetOptions(merge: true));
  }

  Future<void> checkOut(String userId, String todayId) async {
    await firestore
        .collection("userdata")
        .doc(userId)
        .collection("attendance")
        .doc(todayId)
        .set({
      "checkOut": Timestamp.now(),
      "status": "Present",
    }, SetOptions(merge: true));
  }
}