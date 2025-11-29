import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/Repository/CollegeRepository.dart';
import 'package:baucapp/business_logic/cubit/CollegeState.dart';


class CollegeCubit extends Cubit<CollegeState> {
  final CollegeRepository collegeRepository;

  CollegeCubit(this.collegeRepository) : super(CollegeInitial());

  Future<void> fetchColleges() async {
    emit(CollegeLoading());
    try {
       // حالة التحميل
      final colleges = await collegeRepository.getColleges();
      emit(CollegeLoaded(colleges)); // حالة النجاح
    } catch (error) {
      emit(CollegeError('Error fetching colleges: $error')); // حالة الخطأ
      print('Error fetching college data: $error');
    }
  }
}