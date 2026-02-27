class AttendanceModel {
  String date;
  String status;
  DateTime? checkIn;
  DateTime? checkOut;

  AttendanceModel({
    required this.date,
    required this.status,
    this.checkIn,
    this.checkOut,
  });

  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      date: map["date"],
      status: map["status"] ?? "Not Marked",
      checkIn: map["checkIn"]?.toDate(),
      checkOut: map["checkOut"]?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "date": date,
      "status": status,
      "checkIn": checkIn,
      "checkOut": checkOut,
    };
  }
}