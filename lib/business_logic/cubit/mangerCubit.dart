import 'package:baucapp/Repository/student_data_repository.dart';
import 'package:baucapp/business_logic/cubit/manger_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/Repository/universetyRepository.dart';

class MangerCubit extends Cubit<mangerState> {
  final StudentDataRepository universutyRepository;

  MangerCubit(this.universutyRepository) : super(MangerInitial());

  // دالة لجلب جميع أنواع البيانات دفعة واحدة
  Future<void> fetchAllData({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    emit(MangerLoading()); // ابدأ بحالة تحميل واحدة للكل
    try {
      final scholarship = await universutyRepository.getScholarship(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      final firstStage = await universutyRepository.getFirstStage(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      final remainingStages = await universutyRepository.getRemainingStages(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );

      // إصدار حالة MangerLoaded واحدة تحتوي على جميع البيانات
      emit(
        MangerLoaded(
          scholarshipData: scholarship,
          firstStageData: firstStage,
          remainingStagesData: remainingStages,
        ),
      );
    } catch (error) {
      emit(MangerError('Error fetching all data: $error'));
      print('Error fetching all data: $error');
    }
  }

  Future<void> fetchScholarship({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    // إذا لم تكن الحالة الحالية MangerLoaded، قم بإصدار MangerLoading
    // هذا يسمح بجلب فردي دون مسح باقي البيانات إذا كانت موجودة
    if (state is! MangerLoaded) {
      emit(MangerLoading());
    }
    try {
      final channel = await universutyRepository.getScholarship(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      // قم بتحديث الحالة الحالية (إذا كانت MangerLoaded) أو ابدأ بحالة جديدة
      if (state is MangerLoaded) {
        emit((state as MangerLoaded).copyWith(scholarshipData: channel));
      } else {
        emit(MangerLoaded(scholarshipData: channel));
      }
    } catch (error) {
      emit(MangerError('Error fetching scholarship: $error'));
      print('Error fetching scholarship data: $error');
    }
  }

  Future<void> fetchFirstStage({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    if (state is! MangerLoaded) {
      emit(MangerLoading());
    }
    try {
      final channel = await universutyRepository.getFirstStage(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      if (state is MangerLoaded) {
        emit((state as MangerLoaded).copyWith(firstStageData: channel));
      } else {
        emit(MangerLoaded(firstStageData: channel));
      }
    } catch (error) {
      emit(MangerError('Error fetching first stage: $error'));
      print('Error fetching first stage data: $error');
    }
  }

  Future<void> fetchRemainingStagess({
    String startDate = '',
    String endDate = '',
    bool isBaqubaFilter = true,
  }) async {
    if (state is! MangerLoaded) {
      emit(MangerLoading());
    }
    try {
      final channel = await universutyRepository.getRemainingStages(
        startDate: startDate,
        endDate: endDate,
        isBaqubaFilter: isBaqubaFilter,
      );
      if (state is MangerLoaded) {
        emit((state as MangerLoaded).copyWith(remainingStagesData: channel));
      } else {
        emit(MangerLoaded(remainingStagesData: channel));
      }
    } catch (error) {
      emit(MangerError('Error fetching remaining stages: $error'));
      print('Error fetching remaining stages data: $error');
    }
  }
}

/* Future<void> fetchScholarship({
    // int idYear,
    String startDate = '',
    String endDate = '',
    //bool isBaqubaFilter,
  }) async {
    emit(MangerLoading());
    try {
      // حالة التحميل
      final channel = await universutyRepository.getScholarship(
        //idYear,
        startDate: startDate,
        endDate: endDate,
        // isBaqubaFilter,
      );
      emit(MangerLoaded(channel, dataType: 'scholarship')); // حالة النجاح
    } catch (error) {
      emit(MangerError('Error fetching colleges: $error')); // حالة الخطأ
      print('Error fetching college data: $error');
    }
  }

  Future<void> fetchRemainingStagess({
    //int idYear,
    String startDate = '',
    String endDate = '',
    //bool isBaqubaFilter,
  }) async {
    emit(MangerLoading());
    try {
      // حالة التحميل
      final channel = await universutyRepository.getRemainingStages(
        // idYear,
        startDate: startDate,
        endDate: endDate,
        // isBaqubaFilter,
      );
      emit(MangerLoaded(channel, dataType: 'remainingStages')); // حالة النجاح
    } catch (error) {
      emit(MangerError('Error fetching colleges: $error')); // حالة الخطأ
      print('Error fetching college data: $error');
    }
  }

  Future<void> fetchFirstStage({
    // int idYear,
    String startDate = '',
    String endDate = '',
    // bool isBaqubaFilter,
  }) async {
    emit(MangerLoading());
    try {
      // حالة التحميل
      final channel = await universutyRepository.getFirstStage(
        //  idYear,
        startDate: startDate,
        endDate: endDate,
        //isBaqubaFilter,
      );
      emit(MangerLoaded(channel, dataType: 'firstStage')); // حالة النجاح
    } catch (error) {
      emit(MangerError('Error fetching colleges: $error')); // حالة الخطأ
      print('Error fetching college data: $error');
    }
  }
}*/
