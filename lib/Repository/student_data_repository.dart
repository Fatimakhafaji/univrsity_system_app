import 'package:baucapp/models/Academicbiography.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/models/login_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:baucapp/Helper/cache_helper/cache_helper.dart';
import 'package:baucapp/models/Account.dart';
import 'package:baucapp/models/StudentMarks.dart';
import 'package:baucapp/models/UserDataViewModel.dart';
import 'package:baucapp/models/final_Marks_Student.dart';
import 'package:baucapp/web_services/students_web_service.dart';

class StudentDataRepository {
  final StudentsWebServices studentsWebServices;
  StudentDataRepository(this.studentsWebServices);

  Future<dynamic> login(String username, String password) async {
    try {
      if (!CacheHelper.isInitialized()) {
        await CacheHelper.init();
      }
      final response = await studentsWebServices.loginToApp(username, password);
      if (response != null && response.data != null) {
        final data = response.data;
        if (data.containsKey('token') &&
            data.containsKey('userName') &&
            data.containsKey('idUserStud')) {
          await CacheHelper.saveData(key: spToken, value: data['token']);
          await CacheHelper.saveData(key: spusername, value: data['userName']);
          await CacheHelper.saveData(key: spIdStud, value: data['idUserStud']);
          return response;
        } else {
          throw Exception('بيانات الاستجابة غير كاملة');
        }
      } else {
        throw Exception('فشل تسجيل الدخول: استجابة غير صالحة');
      }
      // return false;
    } catch (e) {
      print('خطأ في المستودع: $e');
      throw Exception('فشل تسجيل الدخول :$e');
    }
  }

  Future<void> storeDeviceToken(String token) async {
    try {
      await studentsWebServices.storeDeviceToken(token);
    } catch (error) {
      throw Exception("Failed to store token");
    }
  }

  Future<void> getDeviceToken() async {
    try {
      // استدعاء دالة getDeviceToken من studentsWebServices
      final response = await studentsWebServices.getDeviceToken();

      // التحقق من أن الطلب ناجح وأن الاستجابة ليست null
      if (response != null && response.statusCode == 200) {
        // افترض أن التوكن موجود في body الاستجابة
        final String deviceToken = response.data.toString();

        // يمكنك هنا تخزين التوكن في التخزين المؤقت أو التعامل معه
        CacheHelper.saveData(key: spDeviceToken, value: deviceToken);
        print("Device Token stored successfully: $deviceToken");
      } else {
        throw Exception(
          "Failed to retrieve device token. Status code: ${response?.statusCode}",
        );
      }
    } catch (error) {
      // طباعة الخطأ ورمي استثناء في حالة الفشل
      print("Error in getDeviceToken Repository: $error");
      throw Exception("Failed to store token: $error");
    }
  }

  Future<UserDataViewModel?> getUserData() async {
    UserDataViewModel? stud;
    try {
      final response = await studentsWebServices.getUserDataStud();
      if (response != null && response.statusCode == 200) {
        if (response.data != null) {
          if (response.data is List) {
            final userDataList =
                (response.data as List)
                    .map(
                      (studentJson) => UserDataViewModel.fromJson(studentJson),
                    )
                    .toList();
            stud = userDataList.isNotEmpty ? userDataList.first : null;
          } else if (response.data is Map<String, dynamic>) {
            stud = UserDataViewModel.fromJson(response.data);
          }
        }
        return stud;
      }
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        if (kDebugMode) {
          print('Resource not found: ${e.message}');
        }
      } else {
        if (kDebugMode) {
          print('Dio Error: ${e.response?.statusCode} - ${e.message}');
        }
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Unexpected error: $e');
      }
      return null;
    }
  }

  Future<Account?> getFinancialForStudent() async {
    try {
      final response = await studentsWebServices.getFinancialInfoForStudent();
      if (response != null) {
        return Account.fromJson(response.data);
      } else {
        // Handle other status codes if needed
        return null;
      }
    } catch (error) {
      // Handle Dio errors
      if (kDebugMode) {
        print('Error fetching financial info: $error');
      }
      return null;
    }
  }

  Future<StudentMarkModel?> getMarkForStudent() async {
    try {
      final response = await studentsWebServices.getMarkForStudent();
      if (response != null) {
        // Parse the response data into a FinancialInfo object
        return StudentMarkModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (error) {
      // Handle Dio errors
      if (kDebugMode) {
        print('Error fetching MarkTer info: $error');
      }
    }
    return null;
  }

  Future<FinalMarkModel?> getFinalForStudent() async {
    try {
      final response = await studentsWebServices.getFinalForStudent();
      if (response != null) {
        // Parse the response data into a FinancialInfo object
        return FinalMarkModel.fromJson(response.data);
      } else {
        return null;
      }
    } catch (error) {
      // Handle Dio errors
      if (kDebugMode) {
        print('Error fetching MarkTer info: $error');
      }
    }
    return null;
  }

  Future<List<Academic>> getInfoUser() async {
    try {
      final response = await studentsWebServices.getInfoUser();
      return Academic.fromJsonList(response);
    } catch (e) {
      throw Exception(
        ' للطالب الخاصة بمسيرته الدراسية فشل جلب البيانات الأكاديمية: $e',
      );
    }
  }

  Future<List<mangerdataviewModel>> getScholarship({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final response = await studentsWebServices.fetchScholarshipforuniv(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      return mangerdataviewModel.fromJsonList(response);
    } catch (e) {
      throw Exception('فشل جلب بيانات المنحة: $e');
    }
  }

  Future<List<mangerdataviewModel>> getFirstStage({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final response = await studentsWebServices.fetchFirstStageforuniv(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      return mangerdataviewModel.fromJsonList(response);
    } catch (e) {
      throw Exception('فشل جلب بيانات المرحلة الأولى: $e');
    }
  }

  Future<List<mangerdataviewModel>> getRemainingStages({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final response = await studentsWebServices.fetchRemainingStagessforuniv(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      return mangerdataviewModel.fromJsonList(response);
    } catch (e) {
      throw Exception('فشل جلب بيانات المراحل المتبقية: $e');
    }
  }
}
