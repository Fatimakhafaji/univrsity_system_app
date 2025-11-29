import 'package:baucapp/models/College.dart';
import 'package:baucapp/web_services/students_web_service.dart';

class CollegeRepository {
  final StudentsWebServices studentsWebServices;
  CollegeRepository(this.studentsWebServices);

  Future<List<College>> getColleges() async {
    return await studentsWebServices.fetchColleges();
  }
}
