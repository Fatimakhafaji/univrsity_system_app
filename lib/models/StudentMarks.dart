import 'package:baucapp/models/MarkSubjectViewModel.dart';

class StudentMarkModel {
  final String resultsAvailable;
  final List<MarkSubjectViewModel> grades;

  StudentMarkModel({
    required this.resultsAvailable,
    required this.grades,
  });

  factory StudentMarkModel.fromJson(Map<String, dynamic> json) {
    var gradesList = json['grades'] as List<dynamic>?;  // تحقق مما إذا كان null
    List<MarkSubjectViewModel> parsedGrades = [];

    if (gradesList != null) {
      // إذا كانت ليست null، قم بتحويلها
      parsedGrades = gradesList
          .map((i) => MarkSubjectViewModel.fromJson(i))
          .toList();
    }

    return StudentMarkModel(
      resultsAvailable: json['resultsAvailable'] ?? '',  // تحقق من القيمة الافتراضية
      grades: parsedGrades,  // استخدم القائمة المحولة أو الفارغة
    );
  }
}
