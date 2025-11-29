class Account {
  String? studentName;
  String? academicYearName;
  int totalNonRequired;
  int disCountAll;
  int totalPaidAmount;
  int remainingAmount;
  int paidPercentage;
  int remainingpercentage;

  Account({
    this.studentName,
    this.academicYearName,
    required this.totalNonRequired,
    required this.disCountAll,
    required this.totalPaidAmount,
    required this.remainingAmount,
    required this.paidPercentage,
    required this.remainingpercentage,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      studentName: json['studentName'],
      academicYearName: json['academicYearName'],
      totalNonRequired: json['tuitionRequired'],
      disCountAll: json['discountAmount'],
      totalPaidAmount: json['tuitionPaid'],
      remainingAmount: json['remainingAmount'],
      paidPercentage: json['paidPercentage'],
      remainingpercentage: json['remainingPercentage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'studentName': studentName,
      'academicYearName': academicYearName,
      'tuitionRequired': totalNonRequired,
      'disCountAll': disCountAll,
      'tuitionPaid': totalPaidAmount,
      'remainingAmount': remainingAmount,
      'paidPercentage': paidPercentage,
      'remainingPercentage': remainingpercentage,
    };
  }
}
