

import 'package:baucapp/models/FinalSubjectMark.dart';

class FinalMarkModel {
  final String resultsAvailable;
  final List<MarkFinalViewModel> grades;

  FinalMarkModel({
    required this.resultsAvailable,
    required this.grades,
  });

  factory FinalMarkModel.fromJson(Map<String, dynamic> json) {
    var gradesList = json['grades'] as List<dynamic>?;  // تحقق مما إذا كان null
    List<MarkFinalViewModel> parsedGrades = [];

    if (gradesList != null) {
      // إذا كانت ليست null، قم بتحويلها
      parsedGrades = gradesList
          .map((i) => MarkFinalViewModel.fromJson(i))
          .toList();
    }

    return FinalMarkModel(
      resultsAvailable: json['resultsAvailable'] ?? '',  // تحقق من القيمة الافتراضية
      grades: parsedGrades,  // استخدم القائمة المحولة أو الفارغة
    );
  }
}
