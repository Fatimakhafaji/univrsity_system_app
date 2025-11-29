import 'package:baucapp/models/Department.dart';
import 'package:baucapp/web_services/students_web_service.dart';

class DepartmentRepository {
  final StudentsWebServices webService;

  DepartmentRepository(this.webService);

  Future<List<Department>> getDepartments(int collegeId) {
    return webService.fetchDepartments(collegeId);
  }

  // دالة لجلب جميع الأقسام
  Future<List<Department>> getAllDepartments() {
    return webService.fetchAllDepartments();
  }
}
