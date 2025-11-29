// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:baucapp/Repository/universetyRepository.dart';
import 'package:baucapp/business_logic/cubit/mangerCubit.dart';
import 'package:baucapp/models/Academicbiography.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/Repository/student_data_repository.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/models/Account.dart';
import 'package:baucapp/models/College.dart';
import 'package:baucapp/models/StudentMarks.dart';
import 'package:baucapp/models/UserDataViewModel.dart';
import 'package:baucapp/models/final_Marks_Student.dart';
import 'package:baucapp/models/MangerData.dart';
//import 'package:http/http.dart' as context;
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit(this._studentsRepository /*this._universetyRepository*/)
    : super(const AuthenticationState()) {
    checkToken();
  }

  final StudentDataRepository _studentsRepository;
  //final UniversetyRepository _universetyRepository;

  void setUser(UserDataViewModel userData) {
    emit(state.copyWith(userData: userData));
  }

  void setMarks(StudentMarkModel marks) {
    emit(state.copyWith(marks: marks));
  }

  void setAccounts(Account accounts) {
    emit(state.copyWith(accounts: accounts, academic: null));
  }

  void setFinalMarks(FinalMarkModel final_marks) {
    emit(state.copyWith(final_marks: final_marks));
  }

  void setAcademic(List<Academic> academic) {
    emit(state.copyWith(academic: academic));
  }

  /*void setFirstStageuniv(List<mangerdataviewModel> manger) {
    emit(state.copyWith(manger: manger));
  }

  void setScholarshipcollegeuniv(List<mangerdataviewModel> manger) {
    emit(state.copyWith(manger: manger));
  }

  void setRemainingStagesuniv(List<mangerdataviewModel> manger) {
    emit(state.copyWith(manger: manger));
  }*/

  Future<FinalMarkModel?> _fetchStudentMaksFinal() async {
    try {
      final userDataList = await _studentsRepository.getFinalForStudent();

      return userDataList;
    } catch (error) {
      print('Error fetching student data: $error');
      rethrow;
    }
  }

  Future<dynamic> getAndSeMarkFinalData() async {
    if (state.role != 'Stud') return;
    try {
      final userData = await _fetchStudentMaksFinal();
      setFinalMarks(userData!);
    } catch (error) {
      if (kDebugMode) {
        print('Error getting and setting user data: $error');
      }
    }
  }

  Future<StudentMarkModel?> _fetchStudentMaksTer() async {
    try {
      final userDataList = await _studentsRepository.getMarkForStudent();

      return userDataList;
    } catch (error) {
      print('Error fetching student data: $error');
      rethrow;
    }
  }

  Future<dynamic> getAndSeMarkTerData() async {
    if (state.role != 'Stud') return;
    try {
      final userData = await _fetchStudentMaksTer();
      setMarks(userData!);
    } catch (error) {
      if (kDebugMode) {
        print('Error getting and setting user data: $error');
      }
    }
  }

  Future<dynamic> getAndSetUserData() async {
    try {
      final userData = await _fetchStudentData();
      if (userData != null) {
        setUser(userData);
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error getting and setting user data: $error');
      }
    }
  }

  Future<UserDataViewModel?> _fetchStudentData() async {
    try {
      final UserDataViewModel? userDataList =
          await _studentsRepository.getUserData();
      //await _studentsRepository.getDeviceToken();
      return userDataList;
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching student data: $error');
      }
      rethrow;
    }
  }

  Future<dynamic> getAndSetFinancial() async {
    try {
      final userData = await _fetchFinancialInfoForStudent();
      if (userData != null) {
        setAccounts(userData);
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error getting and setting user data: $error');
      }
    }
  }

  Future<Account?> _fetchFinancialInfoForStudent() async {
    try {
      final Account? userDataList =
          await _studentsRepository.getFinancialForStudent();
      return userDataList;
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching student data: $error');
      }
      rethrow;
    }
  }

  Future<List<Academic>?> getAndsetInfoUser() async {
    try {
      final userData = await _fetchInfoUser();
      if (userData != null) {
        setAcademic(userData);
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error getting and setting user Info: $error');
      }
    }
  }

  Future<List<Academic>?> _fetchInfoUser() async {
    try {
      final userDataList = await _studentsRepository.getInfoUser();
      return userDataList;
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching student Info: $error');
      }
      rethrow;
    }
  }

  Future<void> checkToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    final String? role = prefs.getString('role');
    if (token != null && role != null) {
      emit(
        AuthenticationState(
          status: AuthenticationStatus.authenticated,
          token: token,
          role: role,
        ),
      );
    } else {
      emit(
        const AuthenticationState(status: AuthenticationStatus.unauthenticated),
      );
    }
  }

  Future<bool> login(String username, String password) async {
    emit(
      state.copyWith(status: AuthenticationStatus.loading, errorMessage: null),
    );
    try {
      final response = await _studentsRepository.login(username, password);
      if (response == null || response.data == null) {
        emit(
          state.copyWith(
            status: AuthenticationStatus.unauthenticated,
            errorMessage: 'لا يوجد استجابة من الخادم',
          ),
        );
        return false;
      }
      final data = response.data as Map<String, dynamic>;
      final token = data['token'] as String?;
      final roles = data['roles'] as List<dynamic>?;
      final isAuthenticated = data['isAuthintaced'] as bool?;
      final role =
          roles != null && roles.isNotEmpty ? roles.first as String : null;
      if (token == null || isAuthenticated != true) {
        emit(
          state.copyWith(
            status: AuthenticationStatus.unauthenticated,
            errorMessage: 'بيانات التوكن أو المصادقة غير صحيحة',
          ),
        );
        return false;
      }
      if (role != 'Stud' && role != 'Univ') {
        emit(
          state.copyWith(
            status: AuthenticationStatus.unauthenticated,
            errorMessage: 'دور المستخدم غير مدعوم: $role',
          ),
        );
        return false;
      }
      final prefs = await SharedPreferences.getInstance();
      await _saveToken(token);
      await prefs.setString('role', role!);
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          token: token,
          role: role,
          errorMessage: null,
        ),
      );
      /*if (role == 'Univ') {
        // تمرير التحكم إلى MangerCubit
        //final mangerCubit = context.read<MangerCubit>();
        await fetchFirstStage();
        await fetchScholarship();
        await fetchRemainingStagess();
        return true;
      }
      if (role == 'Stud') {
        await getAndSetUserData();
        await getAndSetFinancial();
        await getAndSeMarkTerData();
        await getAndSeMarkFinalData();
        await getAndsetInfoUser();
      }*/ //else if (role == "Univ") {}
      return true;
    } catch (error) {
      if (kDebugMode) {
        print('Error during login: $error');
      }
      emit(
        state.copyWith(
          status: AuthenticationStatus.unauthenticated,
          errorMessage: 'حدث خطأ أثناء تسجيل الدخول: $error',
        ),
      );
      return false;
    }
  }

  Future<void> _saveToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userName');
    await prefs.remove('idUserStud');
    emit(
      const AuthenticationState(status: AuthenticationStatus.unauthenticated),
    );
  }

  Future<void> fetchFirstStage(
    int idYear,
    String startDate,
    String endDate,
    bool isBaqubaFilter,
  ) async {
    emit(
      state.copyWith(status: AuthenticationStatus.loading, errorMessage: null),
    );
    try {
      final channels = await _studentsRepository.getFirstStage(
        //idYear,
        startDate: startDate,
        endDate: endDate,
        // isBaqubaFilter,
      );
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          channels: channels,
          errorMessage: null,
        ),
      );
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching all colleges: $error');
      }
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          errorMessage: 'خطأ في جلب كل الكليات: $error',
        ),
      );
    }
  }

  Future<void> fetchScholarship(
    // int idYear,
    String startDate,
    String endDate,
    //bool isBaqubaFilter,
  ) async {
    emit(
      state.copyWith(status: AuthenticationStatus.loading, errorMessage: null),
    );
    try {
      final channels = await _studentsRepository.getScholarship(
        //    idYear,
        startDate: startDate,
        endDate: endDate,
        // isBaqubaFilter,
      );
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          channels: channels,
          errorMessage: null,
        ),
      );
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching Scholarship colleges: $error');
      }
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          errorMessage: 'خطأ في جلب الكليات الطبية: $error',
        ),
      );
    }
  }

  Future<void> fetchRemainingStagess(
    int idYear,
    String startDate,
    String endDate,
    bool isBaqubaFilter,
  ) async {
    emit(
      state.copyWith(status: AuthenticationStatus.loading, errorMessage: null),
    );
    try {
      final channels = await _studentsRepository.getRemainingStages(
        //idYear,
        startDate: startDate,
        endDate: endDate,
        //isBaqubaFilter,
      );
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          channels: channels,
          errorMessage: null,
        ),
      );
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching other colleges: $error');
      }
      emit(
        state.copyWith(
          status: AuthenticationStatus.authenticated,
          errorMessage: 'خطأ في جلب بقية الكليات: $error',
        ),
      );
    }
  }
}
