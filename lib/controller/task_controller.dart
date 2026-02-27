import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/task_model.dart';

class TaskController {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get userId => _auth.currentUser!.uid;

  Future<void> createUserDocument() async {
    try {
      final docRef = _firestore.collection('userdata').doc(userId);

      final snapshot = await docRef.get();

      if (!snapshot.exists) {
        await docRef.set({
          'email': _auth.currentUser?.email ?? "",
          'createdAt': Timestamp.now(),
        });
      }
    } catch (e) {
      throw Exception("User Document Error : $e");
    }
  }

  Future<int> getNextTaskNumber() async {
    try {
      final snapshot = await _firestore
          .collection('userdata')
          .doc(userId)
          .collection('tasks')
          .orderBy('taskNumber', descending: true)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        return 1;
      }

      return snapshot.docs.first['taskNumber'] + 1;

    } catch (e) {
      throw Exception("Task Number Error : $e");
    }
  }

  Future<void> addTask(String title, String description) async {
    try {

      await createUserDocument();

      int taskNumber = await getNextTaskNumber();

      TaskModel task = TaskModel(
        taskNumber: taskNumber,
        title: title,
        description: description,
        status: "Pending",
        createdAt: DateTime.now(),
      );

      await _firestore
          .collection('userdata')
          .doc(userId)
          .collection('tasks')
          .add(task.toMap());

    } catch (e) {
      throw Exception("Add Task Failed : $e");
    }
  }

  Future<void> deleteTask(String docId) async {
    try {

      await _firestore
          .collection('userdata')
          .doc(userId)
          .collection('tasks')
          .doc(docId)
          .delete();

    } catch (e) {
      throw Exception("Delete Failed : $e");
    }
  }

  Future<void> updateTaskStatus(String docId, String status) async {
    try {

      await _firestore
          .collection('userdata')
          .doc(userId)
          .collection('tasks')
          .doc(docId)
          .update({
        'status': status,
      });

    } catch (e) {
      throw Exception("Status Update Failed : $e");
    }
  }

  Stream<QuerySnapshot> getTasks() {
    return _firestore
        .collection('userdata')
        .doc(userId)
        .collection('tasks')
        .orderBy('taskNumber')
        .snapshots();
  }
}