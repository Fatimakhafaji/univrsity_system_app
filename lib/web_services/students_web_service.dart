import 'dart:convert';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/models/login_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:baucapp/Helper/cache_helper/cache_helper.dart';
import 'package:baucapp/models/College.dart';
import 'package:baucapp/models/Department.dart';
import 'package:baucapp/networking/api_constants.dart';

class StudentsWebServices {
  late Dio dio;

  StudentsWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: ApiConstants.apiBaseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );
    dio = Dio(options);
  }

  Future<List<College>> fetchColleges() async {
    try {
      final response = await dio.get(ApiConstants.getCollege);
      print('API Response for Colleges: ${response.data}');
      if (response.statusCode == 200) {
        List<College> jsonResponse =
            (response.data as List)
                .map((json) => College.fromJson(json))
                .toList();
        return jsonResponse;
        // return jsonResponse.map((college) => College.fromJson(college)).toList();
      } else {
        throw Exception('Failed to load colleges ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching colleges: $e');
      throw Exception('Failed to load colleges: ${e.toString()}');
    }
  }

  Future<List<Department>> fetchDepartments(int collegeId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.getDeptByCollegeId}/$collegeId',
      );
      if (response.statusCode == 200) {
        List jsonResponse = response.data;
        return jsonResponse
            .map((department) => Department.fromJson(department))
            .toList();
      } else {
        throw Exception('Failed to load departments');
      }
    } catch (e) {
      throw Exception('Failed to load departments: $e');
    }
  }

  Future<List<Department>> fetchAllDepartments() async {
    try {
      final response = await dio.get(ApiConstants.getDept);

      if (response.statusCode == 200) {
        List jsonResponse = response.data;
        return jsonResponse
            .map((department) => Department.fromJson(department))
            .toList();
      } else {
        throw Exception('Failed to load departments');
      }
    } catch (e) {
      throw Exception('Failed to load departments: $e');
    }
  }

  //Future<Map<String, dynamic>?> loginToApp(
  Future<dynamic> loginToApp(String username, String password) async {
    try {
      //Response response = await dio.post(
      Response response = await dio.post(
        ApiConstants.login,
        data: {'username': username, 'password': password},
      );
      /*options:
      Options(headers: {'Content-Type': 'application/json'});*/
      if (response.statusCode == 200) {
        return response;
        //return LoginResponse.fromJson(response.data);
      } else {
        throw Exception('فشل تسجيل الدخول:${response.statusCode}');
      }
    } catch (error) {
      if (kDebugMode) {
        print(error.toString());
      }
    }
    return null;
  }

  Future<Response?> storeDeviceToken(String token) async {
    try {
      final response = await dio.post(
        ApiConstants.postDeviceToken,
        data: {'DeviceToken': token},
      );
      return response;
    } catch (error) {
      rethrow;
    }
  }

  Future<Response?> getDeviceToken() async {
    try {
      // استرجاع التوكن من التخزين المؤقت (CacheHelper)
      final String? token = CacheHelper.getData(key: spToken);

      // تحقق من أن التوكن غير null
      if (token == null) {
        print("JWT Token is null.");
        throw Exception("JWT Token is missing");
      }

      // إرسال طلب GET مع التوكن في الهيدر
      final response = await dio.get(
        ApiConstants.getDeviceToken,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token', // تمرير JWT token هنا
            'Content-Type': 'application/json',
          },
        ),
      );

      return response;
    } catch (error) {
      // تسجيل الخطأ ورمي الاستثناء
      print('Error fetching device token: $error');
      rethrow; // إعادة رمي الاستثناء بعد تسجيله
    }
  }

  Future<Response?> getUserDataStud() async {
    try {
      await CacheHelper.init();
      var rawValue = CacheHelper.getData(key: spIdStud.toString());
      final String token = CacheHelper.getData(key: spToken);
      if (rawValue == null || token == null) {
        print('Error: Missing idStud or token in CacheHelper');
        throw Exception('Missing idStud or token');
      }
      String url = '${ApiConstants.apiBaseUrl}${ApiConstants.getStud}';
      print('Requesting user data from: $url');
      print('Using token: Bearer $token');
      Response response = await dio.get(
        //'${ApiConstants.apiBaseUrl}${ApiConstants.getStud}/$rawValue',
        url,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      print('Response: ${response.statusCode} - ${response.data}');
      if (response.statusCode == 200) {
        return response;
      } else {
        throw Exception(
          'فشل جلب بيانات الطالب: ${response.statusCode} - ${response.data}',
        );
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print(
          'Error in DataStud: ${e.response?.statusCode}- ${e.response?.data} - ${e.message}',
        );
        throw Exception('فشل جلب بيانات الطالب: ${e.message}');
      }
    }
    return null;
  }

  Future<Response?> getFinancialInfoForStudent() async {
    try {
      final String studentId = CacheHelper.getData(key: spIdStud);
      final String token = CacheHelper.getData(key: spToken);
      Response response = await dio.get(
        '${ApiConstants.apiBaseUrl}${ApiConstants.getPushPrice}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        // Parse the response data into a FinancialInfo object
        return response;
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

  Future<Response?> getMarkForStudent() async {
    try {
      final String studentId = CacheHelper.getData(key: spIdStud);
      final String token = CacheHelper.getData(key: spToken);
      Response response = await dio.get(
        '${ApiConstants.apiBaseUrl}${ApiConstants.getMarkStudTer}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        // Parse the response data into a FinancialInfo object
        return response;
      }
    } catch (error) {
      // Handle Dio errors
      if (kDebugMode) {
        print('Error fetching MarkTer info: $error');
      }
      return null;
    }
    return null;
  }

  Future<Response?> getFinalForStudent() async {
    try {
      final String studentId = CacheHelper.getData(key: spIdStud);
      final String token = CacheHelper.getData(key: spToken);
      Response response = await dio.get(
        '${ApiConstants.apiBaseUrl}${ApiConstants.getMarkStudFinal}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        // Parse the response data into a FinancialInfo object
        return response;
      }
    } catch (error) {
      // Handle Dio errors
      if (kDebugMode) {
        print('Error fetching MarkTer info: $error');
      }
      return null;
    }
    return null;
  }

  Future<List<dynamic>> getInfoUser() async {
    try {
      await CacheHelper.init();
      final String? token = CacheHelper.getData(key: spToken);

      if (token == null) {
        print('Error: spToken is null in CacheHelper');
        throw Exception('Missing spToken');
      }

      String url = '${ApiConstants.apiBaseUrl}${ApiConstants.getInfoUser}';
      print('Requesting postponements from: $url');
      print('Using token: Bearer $token');

      Response response = await dio.get(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      print('Response: ${response.statusCode} - ${response.data}');
      if (response.statusCode == 200) {
        if (response.data == null) {
          throw Exception('بيانات المستخدم فارغة. يرجى المحاولة لاحقًا.');
        }

        // التحقق من أن البيانات هي قائمة، وإذا لم تكن كذلك، تحويلها إلى قائمة تحتوي على عنصر واحد
        List<dynamic> dataList;
        if (response.data is List) {
          dataList = response.data as List<dynamic>;
        } else if (response.data is Map) {
          dataList = [response.data as Map<String, dynamic>];
        } else {
          throw Exception(
            'تنسيق بيانات المستخدم غير متوقع: ${response.data.runtimeType}',
          );
        }

        if (dataList.isEmpty) {
          throw Exception('قائمة بيانات المستخدم فارغة.');
        }

        return dataList;
      } else {
        throw Exception(
          'فشل جلب بيانات المستخدم: ${response.statusCode} - ${response.data}',
        );
      }
    } on DioException catch (e) {
      print(
        'Error in getPostponements: ${e.response?.statusCode} - ${e.response?.data} - ${e.message}',
      );
      throw Exception('فشل جلب بيانات التأجيل: ${e.message}');
    } catch (e) {
      print('Unexpected error in getInfoUser: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> fetchScholarshipforuniv({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final String token = CacheHelper.getData(key: spToken);
      String url =
          //startDate.isEmpty && endDate.isEmpty ?
          '${ApiConstants.apiBaseUrl}${ApiConstants.getScholarshipCollege}';
      // : '${ApiConstants.apiBaseUrl}${ApiConstants.getScholarshipCollege}?startDate=$startDate&endDate=$endDate';
      final Map<String, dynamic> queryParams = {};
      if (startDate.isNotEmpty && endDate.isNotEmpty) {
        queryParams['startDate'] = startDate;
        queryParams['endDate'] = endDate;
      }
      queryParams['isBaqubaFilter'] = isBaqubaFilter; // 💡 إضافة فلتر بعقوبة

      // إضافة الـ query parameters إلى الـ URL
      if (queryParams.isNotEmpty) {
        url += '?';
        queryParams.forEach((key, value) {
          url += '$key=$value&';
        });
        url = url.substring(0, url.length - 1); // إزالة الـ '&' الأخيرة
      }

      if (kDebugMode) {
        print('DEBUG: Calling API URL (Scholarship): $url');
        print('DEBUG: Auth Token being sent (Scholarship): $token');
      }
      final response = await dio.get(
        url,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      print('University Data API Response for scholarship: ${response.data}');
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('فشل جلب بيانات المنحة: ${response.statusCode}');
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching scholarship data: $error');
      }
      rethrow;
    }
  }

  Future<List<dynamic>> fetchFirstStageforuniv({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final String token = CacheHelper.getData(key: spToken);
      /*final String url =
          startDate.isEmpty && endDate.isEmpty
              ? '${ApiConstants.apiBaseUrl}${ApiConstants.getFirstStage}'
              : '${ApiConstants.apiBaseUrl}${ApiConstants.getFirstStage}?startDate=$startDate&endDate=$endDate';*/

      String url =
          //startDate.isEmpty && endDate.isEmpty ?
          '${ApiConstants.apiBaseUrl}${ApiConstants.getFirstStage}';
      // : '${ApiConstants.apiBaseUrl}${ApiConstants.getScholarshipCollege}?startDate=$startDate&endDate=$endDate';
      final Map<String, dynamic> queryParams = {};
      if (startDate.isNotEmpty && endDate.isNotEmpty) {
        queryParams['startDate'] = startDate;
        queryParams['endDate'] = endDate;
      }
      queryParams['isBaqubaFilter'] = isBaqubaFilter; // 💡 إضافة فلتر بعقوبة

      // إضافة الـ query parameters إلى الـ URL
      if (queryParams.isNotEmpty) {
        url += '?';
        queryParams.forEach((key, value) {
          url += '$key=$value&';
        });
        url = url.substring(0, url.length - 1); // إزالة الـ '&' الأخيرة
      }

      if (kDebugMode) {
        print('DEBUG: Calling API URL (Scholarship): $url');
        print('DEBUG: Auth Token being sent (Scholarship): $token');
      }

      final response = await dio.get(
        url,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      print('University Data API Response for firststage: ${response.data}');
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          'فشل جلب بيانات المرحلة الأولى: ${response.statusCode}',
        );
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching first stage data: $error ');
      }
      rethrow;
    }
  }

  Future<List<dynamic>> fetchRemainingStagessforuniv({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    try {
      final String token = CacheHelper.getData(key: spToken);
      /*final String url =
          startDate.isEmpty && endDate.isEmpty
              ? '${ApiConstants.apiBaseUrl}${ApiConstants.getRemainingStages}'
              : '${ApiConstants.apiBaseUrl}${ApiConstants.getRemainingStages}?startDate=$startDate&endDate=$endDate';*/
      String url =
          //startDate.isEmpty && endDate.isEmpty ?
          '${ApiConstants.apiBaseUrl}${ApiConstants.getRemainingStages}';
      // : '${ApiConstants.apiBaseUrl}${ApiConstants.getScholarshipCollege}?startDate=$startDate&endDate=$endDate';
      final Map<String, dynamic> queryParams = {};
      if (startDate.isNotEmpty && endDate.isNotEmpty) {
        queryParams['startDate'] = startDate;
        queryParams['endDate'] = endDate;
      }
      queryParams['isBaqubaFilter'] = isBaqubaFilter; // 💡 إضافة فلتر بعقوبة

      // إضافة الـ query parameters إلى الـ URL
      if (queryParams.isNotEmpty) {
        url += '?';
        queryParams.forEach((key, value) {
          url += '$key=$value&';
        });
        url = url.substring(0, url.length - 1); // إزالة الـ '&' الأخيرة
      }

      if (kDebugMode) {
        print('DEBUG: Calling API URL (Scholarship): $url');
        print('DEBUG: Auth Token being sent (Scholarship): $token');
      }
      final response = await dio.get(
        url,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      print(
        'University Data API Response forremaining stage: ${response.data}',
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          'فشل جلب بيانات المراحل المتبقية: ${response.statusCode}',
        );
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error fetching remaining stages data: $error');
      }
      rethrow;
    }
  }
}
