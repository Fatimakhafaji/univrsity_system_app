class Department {
  final int departmentId;
  final String departmentName;
  final String collegeName;
  final String description;
  final String headDeptname;

  Department({
    required this.departmentId,
    required this.departmentName,
    required this.collegeName,
    required this.description,
    required this.headDeptname
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      departmentId: json['id_Dept'],
      departmentName: json['nameDept'],
      collegeName: json['collegeName'],
      description: json['description'],
      headDeptname: json['headDeptName']?? 'غيرمعين',
    );
  }
}
