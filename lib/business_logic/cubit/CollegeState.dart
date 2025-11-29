import 'package:baucapp/models/College.dart';

abstract class CollegeState {}

class CollegeInitial extends CollegeState {}

class CollegeLoading extends CollegeState {}

class CollegeLoaded extends CollegeState {
  final List<College> colleges;

  CollegeLoaded(this.colleges);
}

class CollegeError extends CollegeState {
  final String message;

  CollegeError(this.message);
}