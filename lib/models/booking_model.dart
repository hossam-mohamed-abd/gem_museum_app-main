class BookingModel {
  String id;
  String userId;
  String userEmail;

  String planName;

  int adult;
  int child;
  int student;

  String visitDate;
  String visitTime;

  int total;

  DateTime createdAt;

  BookingModel({
    required this.id,
    required this.userId,
    required this.userEmail,
    required this.planName,
    required this.adult,
    required this.child,
    required this.student,
    required this.visitDate,
    required this.visitTime,
    required this.total,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "userEmail": userEmail,
      "planName": planName,
      "adult": adult,
      "child": child,
      "student": student,
      "visitDate": visitDate,
      "visitTime": visitTime,
      "total": total,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map, String id) {
    return BookingModel(
      id: id,
      userId: map["userId"] ?? "",
      userEmail: map["userEmail"] ?? "",
      planName: map["planName"] ?? "",
      adult: map["adult"] ?? 0,
      child: map["child"] ?? 0,
      student: map["student"] ?? 0,
      visitDate: map["visitDate"] ?? "",
      visitTime: map["visitTime"] ?? "",
      total: map["total"] ?? 0,
      createdAt: map["createdAt"] != null
          ? DateTime.parse(map["createdAt"])
          : DateTime.now(),
    );
  }
}
