import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_assignment/model/leave_model.dart';

class LeaveController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> applyLeave(Leave leave) async {
    final user = auth.currentUser;

    if (user == null) throw Exception("User not logged in");

    await firestore
        .collection('userdata')
        .doc(user.uid)
        .collection('leaves')
        .add(leave.toMap());
  }

  Stream<List<Leave>> getUserLeaves() {
    final user = auth.currentUser;

    if (user == null) return const Stream.empty();

    return firestore
        .collection('userdata')
        .doc(user.uid)
        .collection('leaves')
        .orderBy('appliedAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((e) => Leave.fromDocument(e)).toList());
  }
}