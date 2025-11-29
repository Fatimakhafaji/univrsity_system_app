import 'package:baucapp/pages/DepartmentDetailsScreen.dart';
import 'package:baucapp/pages/LoginScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/business_logic/cubit/DepartmentCubit.dart';
import 'package:baucapp/Repository/DepartmentRepository.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/theming/styles.dart';
import 'package:baucapp/web_services/students_web_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CollegeDepartmentsScreen extends StatelessWidget {
  final int collegeId;

  CollegeDepartmentsScreen({super.key, required this.collegeId}) {
    // طباعة للتحقق مما إذا كان رقم الكلية يتم تمريره بشكل صحيح
    // print('College ID passed to CollegeDepartmentsScreen: $collegeId');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        // طباعة للتحقق مما إذا كان رقم الكلية يتم تمريره إلى الكيوبت
        //print('Creating DepartmentCubit for College ID: $collegeId');
        return DepartmentCubit(DepartmentRepository(StudentsWebServices()))
          ..fetchDepartments(collegeId); // استدعاء fetchDepartments مباشرة هنا
      },
      child: Scaffold(
        backgroundColor: UniversityColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: UniversityColors.darkGreen,
          iconTheme: const IconThemeData(
            color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
          ),
          title: Center(
            child: Text(
              AppLocalizations.of(context)?.depts1 ?? '',
              style: const TextStyle(
                color: ColorsManager.moreLightGray, // تعيين لون النص إلى الأبيض
                fontFamily: 'ElMessiri',
                fontWeight:
                    FontWeightHelper
                        .bold, // يمكنك أيضاً جعل الخط عريضًا إذا أردت
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ), // الانتقال إلى الصفحة الرئيسية
                );
              },
            ),
          ], //('FinancialI Data),
        ),
        body: BlocBuilder<DepartmentCubit, DepartmentState>(
          builder: (context, state) {
            if (state is DepartmentLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DepartmentLoaded) {
              if (state.departments.isEmpty) {
                return Center(child: Text('No departments found.'));
              }
              return ListView.builder(
                padding: EdgeInsets.all(8.0.sp),
                itemCount: state.departments.length,
                itemBuilder: (context, index) {
                  final department = state.departments[index];
                  return Card(
                    color: UniversityColors.cardBackground,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0.sp),
                    ),
                    elevation: 5,
                    margin: EdgeInsets.symmetric(vertical: 8.0.sp),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(16.0.sp),
                      title: Text(
                        department.departmentName,
                        style: TextStyle(
                          fontSize: 17.sp,
                          color: UniversityColors.textDark,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Amiri',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => DepartmentDetailsScreen(
                                  department: department,
                                ),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            } else if (state is DepartmentError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return Center(child: Text('No departments found.'));
          },
        ),
      ),
    );
  }
}
