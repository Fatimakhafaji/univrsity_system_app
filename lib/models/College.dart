class College {
  final int collegeId;
  final String collegeName;
  final String collegeLogo; // استخدام collegeLogo لاسم الصورة

  static const String baseUrl = "http://baucsis.com:9095/";
  College({
    required this.collegeId,
    required this.collegeName,
    required this.collegeLogo,
  });

  //String get fullLogoUrl => collegeLogo.isEmpty ? "" : baseUrl + collegeLogo;

  factory College.fromJson(Map<String, dynamic> json) {
    return College(
      collegeId: json['id'],
      collegeName: json['collegeName']?.toString() ?? '',
      collegeLogo: json['collegeLogo'] as String, // اسم الصورة المستلم من API
    );
  }
}
