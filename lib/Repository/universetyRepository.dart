import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/web_services/students_web_service.dart';

class UniversetyRepository {
  final StudentsWebServices webService;

  UniversetyRepository(this.webService);

  /*Future<List<mangerdataviewModel>> getScholarship() {
    return webService.fetchScholarshipforuniv();
  }

  // دالة لجلب جميع الأقسام
  Future<List<mangerdataviewModel>> getFirstStageforuniv() {
    return webService.fetchfirststage();
  }

  Future<List<mangerdataviewModel>> getothercolleg() {
    return webService.fetchRemainingStagessforuniv();
  }*/
}
