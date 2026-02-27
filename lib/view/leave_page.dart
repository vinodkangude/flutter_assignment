import 'package:flutter/material.dart';
import 'package:flutter_assignment/controller/leave_controller.dart';
import '../model/leave_model.dart';
import 'applyleave_page.dart'; 

class LeavePage extends StatelessWidget {
  const LeavePage({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = LeaveController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Leaves"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: "Apply Leave",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ApplyLeavePage()),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<List<Leave>>(
        stream: controller.getUserLeaves(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "No leaves applied yet",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final leaves = snapshot.data!;

          return ListView.builder(
            itemCount: leaves.length,
            itemBuilder: (context, index) {
              final leave = leaves[index];

              Color statusColor;
              switch (leave.status) {
                case 'approved':
                  statusColor = Colors.green;
                  break;
                case 'rejected':
                  statusColor = Colors.red;
                  break;
                default:
                  statusColor = Colors.orange;
              }

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  title: Text(
                    "${leave.fromDate.toLocal().toString().split(' ')[0]} → ${leave.toDate.toLocal().toString().split(' ')[0]}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      "Reason: ${leave.reason}",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  trailing: Text(
                    leave.status.toUpperCase(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: statusColor,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ApplyLeavePage()),
    );
  },
  tooltip: "Apply Leave",
  icon: const Icon(Icons.add),
  label: const Text("Apply Leave"),
),
    );
  }
}