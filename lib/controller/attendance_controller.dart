import 'package:firebase_auth/firebase_auth.dart';
import '../service/attendance_service.dart';

class AttendanceController {
  final service = AttendanceService();

  String get userId => FirebaseAuth.instance.currentUser!.uid;

  String get todayId {
    return DateTime.now().toIso8601String().split("T")[0];
  }

  Stream getAttendanceStream() {
    return service.getAttendanceStream(userId);
  }

  Future<void> checkIn() async {
    await service.checkIn(userId, todayId);
  }

  Future<void> checkOut() async {
    await service.checkOut(userId, todayId);
  }
}