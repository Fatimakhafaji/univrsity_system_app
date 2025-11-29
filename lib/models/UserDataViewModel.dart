class UserDataViewModel {
  final int id_Stud;
  final String nameStud;
  final String typeStudy;
  final String phoneNumber;
  final String deptName;
  final String? collegeName;
  final String? imageStud;
  final String? chStud;
  final String? yearAccepted;
  //final String email;
  /*final int idDept;
  final int idYear;*/
  //final String nameDept;

  UserDataViewModel({
    required this.id_Stud,
    required this.nameStud,
    required this.typeStudy,
    required this.phoneNumber,
    required this.deptName,
    this.collegeName,
    this.imageStud,
    this.chStud,
    this.yearAccepted,
    /*required this.nameDept,
    required this.email,
    required this.idDept,
    required this.idYear,*/
  });
  factory UserDataViewModel.fromJson(Map<String, dynamic> json) {
    return UserDataViewModel(
      id_Stud: json['id_Stud'],
      nameStud: json['nameStud'],
      typeStudy: json['typeStudy'],
      phoneNumber: json['phoneNumber'],
      deptName: json['deptName'],
      collegeName: json['collegeName'] as String,
      imageStud: json['imageStud'],
      chStud: json['chStud'],
      yearAccepted: json['yearAccepted'],
      /* nameDept: json['nameDept'] as String,
      email: json['email'] as String,
      idDept: json['idDept'] as int,
      idYear: json['idYear'] as int,*/
    );
  }
}
