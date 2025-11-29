import 'package:baucapp/models/MangerData.dart';

abstract class mangerState {}

class MangerInitial extends mangerState {}

class MangerLoading extends mangerState {}

class MangerLoaded extends mangerState {
  //final List<mangerdataviewModel> channels;
  //final String dataType;
  final List<mangerdataviewModel> scholarshipData;
  final List<mangerdataviewModel> firstStageData;
  final List<mangerdataviewModel> remainingStagesData;

  MangerLoaded({
    /*this.channels, {required this.dataType}*/
    this.scholarshipData = const [],
    this.firstStageData = const [],
    this.remainingStagesData = const [],
  });
  MangerLoaded copyWith({
    List<mangerdataviewModel>? scholarshipData,
    List<mangerdataviewModel>? firstStageData,
    List<mangerdataviewModel>? remainingStagesData,
  }) {
    return MangerLoaded(
      scholarshipData: scholarshipData ?? this.scholarshipData,
      firstStageData: firstStageData ?? this.firstStageData,
      remainingStagesData: remainingStagesData ?? this.remainingStagesData,
    );
  }
}

class MangerError extends mangerState {
  final String message;

  MangerError(this.message);
}
