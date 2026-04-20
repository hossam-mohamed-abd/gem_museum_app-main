class DonationModel {
  final String id;
  final String name;
  final String email;
  final String message;
  final int amount;
  final String paymentMethod;
  final DateTime date;

  DonationModel({
    required this.id,
    required this.name,
    required this.email,
    required this.message,
    required this.amount,
    required this.paymentMethod,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "email": email,
      "message": message,
      "amount": amount,
      "paymentMethod": paymentMethod,
      "date": date.toIso8601String(),
    };
  }

  factory DonationModel.fromMap(Map<String, dynamic> map, String id) {
    return DonationModel(
      id: id,
      name: map["name"] ?? "",
      email: map["email"] ?? "",
      message: map["message"] ?? "",
      amount: map["amount"] ?? 0,
      paymentMethod: map["paymentMethod"] ?? "",
      date: DateTime.parse(map["date"]),
    );
  }
}
