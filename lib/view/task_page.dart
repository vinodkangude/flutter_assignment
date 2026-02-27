import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../controller/task_controller.dart';
import 'addtask_page.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {

  final TaskController _controller = TaskController();

  String selectedFilter = "All";
  String searchText = "";

  final String userId = FirebaseAuth.instance.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: "Search Tasks",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
              },
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                _filterButton("All"),
                _filterButton("Pending"),
                _filterButton("Completed"),
              ],
            ),

            const SizedBox(height: 15),

            Expanded(
              child: StreamBuilder(
                stream: _controller.getTasks(),

                builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {

                  if (!snapshot.hasData) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  var tasks = snapshot.data!.docs;

                  tasks = tasks.where((doc) {
                    String title =
                    doc['title'].toString().toLowerCase();
                    return title.contains(searchText);
                  }).toList();

                  if (selectedFilter != "All") {
                    tasks = tasks.where((doc) {
                      return doc['status'] == selectedFilter;
                    }).toList();
                  }

                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text(
                        "No Tasks Found",
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  }

                  return ListView(
                    children: tasks.map((doc) {

                      Color statusColor =
                      doc['status'] == "Pending"
                          ? Colors.orange
                          : Colors.green;

                      return _taskCard(
                        doc.id,
                        doc['taskNumber'],
                        doc['title'],
                        doc['status'],
                        statusColor,
                      );

                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );
        },
        label: const Text("Add Task"),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _filterButton(String label) {

    bool isSelected = selectedFilter == label;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
          isSelected ? Colors.blue : Colors.grey[200],
          foregroundColor:
          isSelected ? Colors.white : Colors.black,
        ),
        onPressed: () {
          setState(() {
            selectedFilter = label;
          });
        },
        child: Text(label),
      ),
    );
  }

  Widget _taskCard(String docId, int number,
      String title, String status, Color statusColor) {

    return Card(
      child: ListTile(
        title: Text("Task $number"),
        subtitle: Text(title),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            GestureDetector(
              onTap: () {
                _controller.updateTaskStatus(
                  docId,
                  status == "Pending"
                      ? "Completed"
                      : "Pending",
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor),
                ),
              ),
            ),

            const SizedBox(width: 10),

            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),

              onPressed: () async {
                bool confirm = await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Delete Task"),
                    content: const Text(
                        "Are you sure want to delete task?"),
                    actions: [

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: const Text("Cancel"),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text(
                          "Delete",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  await _controller.deleteTask(docId);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}