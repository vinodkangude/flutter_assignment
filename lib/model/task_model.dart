class TaskModel {
  final int taskNumber;
  final String title;
  final String description;
  final String status;
  final DateTime createdAt;

  TaskModel({
    required this.taskNumber,
    required this.title,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'taskNumber': taskNumber,
      'title': title,
      'description': description,
      'status': status,
      'createdAt': createdAt,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      taskNumber: map['taskNumber'],
      title: map['title'],
      description: map['description'],
      status: map['status'],
      createdAt: map['createdAt'].toDate(),
    );
  }
}