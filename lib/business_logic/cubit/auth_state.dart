import 'package:baucapp/models/Academicbiography.dart';
import 'package:baucapp/models/Account.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/models/UserDataViewModel.dart';
import 'package:baucapp/models/final_Marks_Student.dart';
import '../../models/StudentMarks.dart';

// تعريف حالة تسجيل الدخول
enum AuthenticationStatus { unknown, loading, authenticated, unauthenticated }

class AuthenticationState {
  final AuthenticationStatus status;
  final String? token;
  final UserDataViewModel? userData;
  final StudentMarkModel? marks;
  final FinalMarkModel? final_marks;
  final Account? accounts;
  final String? errorMessage;
  final List<Academic>? academic;
  final String? role;
  final List<mangerdataviewModel>?
  channels; // إضافة خاصية errorMessage لتخزين رسالة الخطأ

  const AuthenticationState({
    this.status = AuthenticationStatus.unknown,
    this.token,
    this.userData,
    this.marks,
    this.final_marks,
    this.accounts,
    this.errorMessage,
    this.academic,
    //this.manger,
    this.role,
    this.channels,
  });

  AuthenticationState copyWith({
    AuthenticationStatus? status,
    String? token,
    UserDataViewModel? userData,
    StudentMarkModel? marks,
    FinalMarkModel? final_marks,
    Account? accounts,
    String? errorMessage,
    List<Academic>? academic,
    String? role,
    List<mangerdataviewModel>? channels,
    //List<mangerdataviewModel>? manger,
  }) {
    return AuthenticationState(
      status: status ?? this.status,
      token: token ?? this.token,
      userData: userData ?? this.userData,
      marks: marks ?? this.marks,
      final_marks: final_marks ?? this.final_marks,
      accounts: accounts ?? this.accounts,
      errorMessage: errorMessage ?? this.errorMessage,
      academic: academic ?? this.academic,
      role: role ?? this.role,
      // manger: manger ?? this.manger,
    );
  }
}
