import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/Repository/DepartmentRepository.dart';
import 'package:baucapp/models/Department.dart';


abstract class DepartmentState {}
class DepartmentInitial extends DepartmentState {}
class DepartmentLoading extends DepartmentState {}
class DepartmentLoaded extends DepartmentState {
  final List<Department> departments;
  DepartmentLoaded(this.departments);
}
class DepartmentError extends DepartmentState {
  final String message;
  DepartmentError(this.message);
}

class DepartmentCubit extends Cubit<DepartmentState> {
  final DepartmentRepository departmentRepository;

  DepartmentCubit(this.departmentRepository) : super(DepartmentInitial());

  Future<void> fetchDepartments(int collegeId) async {
    try {
      emit(DepartmentLoading());
      final departments = await departmentRepository.getDepartments(collegeId);
      emit(DepartmentLoaded(departments));
    } catch (error) {
      emit(DepartmentError('Error fetching departments: $error'));
    }
  }

  Future<void> fetchAllDepartments() async {
    try {
      emit(DepartmentLoading());
      final departments = await departmentRepository.getAllDepartments();
      emit(DepartmentLoaded(departments));
    } catch (error) {
      emit(DepartmentError('Error fetching all departments: $error'));
    }
  }
}
