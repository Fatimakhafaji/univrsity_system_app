class MarkSubjectViewModel {
  final String subjectName;
  final num markTer;
  final String course;
  MarkSubjectViewModel({
    required this.subjectName,
    required this.markTer,
    required this.course,
  });
  factory MarkSubjectViewModel.fromJson(Map<String, dynamic> json) {
    return MarkSubjectViewModel(
      subjectName: json['subjectName'] as String? ?? '',
      markTer: json['markTer'],
      course: json['course'] as String,
    );
  }
}
