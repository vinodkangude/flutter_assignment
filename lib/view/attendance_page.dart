import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {

  final String userId = FirebaseAuth.instance.currentUser!.uid;

  String get todayId =>
      DateFormat('yyyy-MM-dd').format(DateTime.now());

  String formatTime(Timestamp? timestamp) {
    if (timestamp == null) return "--:--";
    return DateFormat('HH:mm').format(timestamp.toDate());
  }

  Future<void> checkIn() async {
    await FirebaseFirestore.instance
        .collection('userdata')
        .doc(userId)
        .collection('attendance')
        .doc(todayId)
        .set({
      "date": todayId,
      "checkIn": Timestamp.now(),
      "status": "Present",
    }, SetOptions(merge: true));
  }

  Future<void> checkOut() async {
    await FirebaseFirestore.instance
        .collection('userdata')
        .doc(userId)
        .collection('attendance')
        .doc(todayId)
        .set({
      "checkOut": Timestamp.now(),
      "status": "Present",
    }, SetOptions(merge: true));
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('userdata')
            .doc(userId)
            .collection('attendance')
            .orderBy("date", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var docs = snapshot.data!.docs;

          Map<String, dynamic>? todayDoc;

          for (var d in docs) {
            Map<String, dynamic> data =
            d.data() as Map<String, dynamic>;

            if (data["date"] == todayId) {
              todayDoc = data;
              break;
            }
          }

          Timestamp? checkInTime = todayDoc?["checkIn"];
          Timestamp? checkOutTime = todayDoc?["checkOut"];

          return Column(
            children: [
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Today's Attendance",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 15),

                    Text("Check In : ${formatTime(checkInTime)}"),
                    Text("Check Out : ${formatTime(checkOutTime)}"),

                    const SizedBox(height: 20),

                    if (checkInTime == null)
                      ElevatedButton(
                        onPressed: checkIn,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        child: const Text("Check In"),
                      )

                    else if (checkOutTime == null)
                      ElevatedButton(
                        onPressed: checkOut,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red),
                        child: const Text("Check Out"),
                      )

                    else
                      const Text(
                        "You are marked Present today ",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold),
                      ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Attendance History",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {

                    var doc = docs[index];
                    Map<String, dynamic> data =
                    doc.data() as Map<String, dynamic>;

                    String date = data["date"] ?? "";
                    String status = data["status"] ?? "Absent";

                    Timestamp? inTime = data["checkIn"];
                    Timestamp? outTime = data["checkOut"];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      child: ListTile(
                        title: Text(date),

                        subtitle: Text(
                          "In: ${formatTime(inTime)} | Out: ${formatTime(outTime)}",
                        ),

                        trailing: Text(
                          status,
                          style: TextStyle(
                              color: status == "Present"
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}