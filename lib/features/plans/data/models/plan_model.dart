class PlanModel {
  final int id;
  final String name;

  PlanModel({
    required this.id,
    required this.name,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    return PlanModel(
      id: json['planId'] ?? json['id'] ?? 0,
      name: json['planName'] ?? json['name'] ?? '',
    );
  }
}