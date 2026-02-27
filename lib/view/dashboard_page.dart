import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String userId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),

        title: const Text("Dashboard", style: TextStyle(color: Colors.black)),

        actions: const [
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey,
                    child: Icon(
                      Icons.account_circle_sharp,
                      size: 50, // 👈 fit size
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 15),

                  Text(
                    "Hello, User!",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: ListTile(
                leading: const Icon(Icons.add_circle, color: Colors.blue),

                title: const Text("Attendance"),

                trailing: const Icon(Icons.unfold_more),

                onTap: () => Navigator.pushNamed(context, '/attendance'),
              ),
            ),

            StreamBuilder<QuerySnapshot>(
              stream:
                  FirebaseFirestore.instance
                      .collection('userdata')
                      .doc(userId)
                      .collection('tasks')
                      .snapshots(),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox();
                }

                var tasks = snapshot.data!.docs;

                int pendingCount =
                    tasks.where((doc) {
                      Map<String, dynamic> data =
                          doc.data() as Map<String, dynamic>;

                      return data['status'] == "Pending";
                    }).length;

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: ListTile(
                    leading: const Icon(Icons.build, color: Colors.orange),

                    title: const Text("Tasks"),

                    trailing: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        "$pendingCount Pending",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    onTap: () => Navigator.pushNamed(context, '/tasks'),
                  ),
                );
              },
            ),

            StreamBuilder<QuerySnapshot>(
              stream:
                  FirebaseFirestore.instance
                      .collection('userdata')
                      .doc(userId)
                      .collection('leaves')
                      .snapshots(),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox();
                }

                int leaveCount = snapshot.data!.docs.length;

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: ListTile(
                    leading: const Icon(Icons.person_off, color: Colors.red),

                    title: const Text("Leaves"),

                    trailing: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red[100],
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        "$leaveCount Requests",
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    onTap: () => Navigator.pushNamed(context, '/leave'),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                /// Check In
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/attendance'),

                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: const Icon(
                          Icons.check_circle,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text("Check In"),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/tasks'),

                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.blue),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: const Icon(
                          Icons.list,
                          color: Colors.blue,
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text("Add Task"),
                    ],
                  ),
                ),

                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/leave'),

                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.purple),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.purple,
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text("Apply Leave"),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
