class MarkFinalViewModel {
  final String subjectName;
  final String result;
  final String course;

  MarkFinalViewModel({
    required this.subjectName,
    required this.result,
    required this.course,
  });
  factory MarkFinalViewModel.fromJson(Map<String, dynamic> json) {
    return MarkFinalViewModel(
      subjectName: json['subjectName'] as String,
      result: json['result'],
      course: json['course'] as String,
    );
  }
}
