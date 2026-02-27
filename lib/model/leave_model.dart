import 'package:cloud_firestore/cloud_firestore.dart';

class Leave {
  String? id;
  String userId;
  String userName;
  DateTime fromDate;
  DateTime toDate;
  String reason;
  String status;

  Leave({
    this.id,
    required this.userId,
    required this.userName,
    required this.fromDate,
    required this.toDate,
    required this.reason,
    this.status = 'pending',
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'fromDate': fromDate,
      'toDate': toDate,
      'reason': reason,
      'status': status,
      'appliedAt': Timestamp.now(),
    };
  }

  factory Leave.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Leave(
      id: doc.id,
      userId: data['userId'],
      userName: data['userName'],
      fromDate: (data['fromDate'] as Timestamp).toDate(),
      toDate: (data['toDate'] as Timestamp).toDate(),
      reason: data['reason'],
      status: data['status'],
    );
  }
}