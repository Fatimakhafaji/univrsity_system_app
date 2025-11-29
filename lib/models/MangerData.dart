class mangerdataviewModel {
  final String admissionChannel;
  final int studentCount;
  final int totalPaidAmount;
  mangerdataviewModel({
    required this.admissionChannel,
    required this.studentCount,
    required this.totalPaidAmount,
  });
  factory mangerdataviewModel.fromJson(Map<String, dynamic> json) {
    return mangerdataviewModel(
      admissionChannel: json['admissionChannel'] as String? ?? '',
      studentCount: json['studentCount'],
      totalPaidAmount: json['totalPaidAmount'],
    );
  }
  static List<mangerdataviewModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map(
          (json) => mangerdataviewModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }
}
