class FDModel {
  String id;
  String name;
  String bank;
  DateTime date;
  double interestRate;
  int duration;

  FDModel({
    required this.id,
    required this.name,
    required this.bank,
    required this.date,
    required this.interestRate,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'bank': bank,
      'date': date.toIso8601String(),
      'interestRate': interestRate,
      'duration': duration,
    };
  }

  factory FDModel.fromMap(String id, Map<String, dynamic> map) {
    return FDModel(
      id: id,
      name: map['name'],
      bank: map['bank'],
      date: DateTime.parse(map['date']),
      interestRate: map['interestRate'].toDouble(),
      duration: map['duration'],
    );
  }
}