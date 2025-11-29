import 'package:baucapp/pages/DepartmentDetailsScreen.dart';
import 'package:baucapp/pages/LoginScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/Repository/DepartmentRepository.dart';
import 'package:baucapp/business_logic/cubit/DepartmentCubit.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/web_services/students_web_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllDepartmentsScreen extends StatelessWidget {
  const AllDepartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => DepartmentCubit(
            DepartmentRepository(StudentsWebServices()),
          )..fetchAllDepartments(), // استدعاء جلب جميع الأقسام عند إنشاء الشاشة
      child: Scaffold(
        backgroundColor: UniversityColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: UniversityColors.darkGreen,
          iconTheme: const IconThemeData(
            color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
          ),
          title: Center(
            child: Text(
              AppLocalizations.of(context)?.depts ?? '',
              style: const TextStyle(
                color: ColorsManager.moreLightGray,
                fontFamily: 'ElMesiri',
                fontSize: 20, // تعيين لون النص إلى الأبيض
                fontWeight:
                    FontWeightHelper
                        .bold, // يمكنك أيضاً جعل الخط عريضًا إذا أردت
              ),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.power_settings_new_outlined,
                color: UniversityColors.lightGreen,
              ),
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
              return Center(child: CircularProgressIndicator());
            } else if (state is DepartmentLoaded) {
              if (state.departments.isEmpty) {
                return Center(child: Text('No departments found.'));
              }
              return ListView.separated(
                padding: EdgeInsets.all(8.0.sp),
                itemCount: state.departments.length,
                separatorBuilder: (context, index) => SizedBox(height: 8.sp),
                itemBuilder: (context, index) {
                  final department = state.departments[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: UniversityColors.cardBackground,
                      borderRadius: BorderRadius.circular(24.sp),
                      border: Border.all(
                        color: UniversityColors.cardBackground.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.sp,
                        vertical: 12.sp,
                      ),
                      title: Text(
                        department.departmentName,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: UniversityColors.textDark,
                          fontFamily: 'Elmessiri',
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: UniversityColors.primaryGreen,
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
