import 'package:baucapp/models/Department.dart';
import 'package:baucapp/pages/LoginScreen.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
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

class DepartmentDetailsScreen extends StatelessWidget {
  final Department department;

  const DepartmentDetailsScreen({super.key, required this.department});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              DepartmentCubit(DepartmentRepository(StudentsWebServices()))
                ..fetchDepartments(department.departmentId),
      child: Scaffold(
        backgroundColor: UniversityColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: UniversityColors.darkGreen,
          iconTheme: const IconThemeData(
            color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
          ),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.power_settings_new,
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
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.green[100]!, // لون خضراء فاتح
                Colors.green[300]!, // لون خضراء متوسط مع ظلال
              ],
              stops: const [0.0, 1.0],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // بطاقة المعلومات الأساسية
                Card(
                  margin: EdgeInsets.all(16.0.sp),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0.sp),
                  ),
                  elevation: 5,
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.all(16.0.sp),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // مكان محجوز للصورة أو الأيقونة
                            Container(
                              width: 50.sp,
                              height: 50.sp,
                              /* decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(8.0.sp),
                              ),*/
                            ),
                            SizedBox(width: 12.sp),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    department.departmentName,
                                    style: TextStyle(
                                      fontFamily: 'Amiri',
                                      color: UniversityColors.textLight,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                                  Text(
                                    department.collegeName,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: UniversityColors.textLight,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    department.headDeptname,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: UniversityColors.textDark,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // بطاقة الوصف
                Expanded(
                  child: Card(
                    margin: EdgeInsets.fromLTRB(16.0.sp, 0, 16.0.sp, 16.0.sp),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0.sp),
                    ),
                    elevation: 5,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(16.0.sp),
                      child: BlocBuilder<DepartmentCubit, DepartmentState>(
                        builder: (context, state) {
                          if (state is DepartmentLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (state is DepartmentLoaded &&
                              state.departments.isNotEmpty) {
                            final dept = state.departments[0];
                            return Text(
                              dept.description,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Amiri',
                              ),
                            );
                          } else if (state is DepartmentError) {
                            return Text(
                              department.description,
                              style:
                                  TextStyles.font14GrayRegular ??
                                  TextStyle(fontSize: 14.sp),
                            );
                          }
                          return Text(
                            department.description,
                            style:
                                TextStyles.font14GrayRegular ??
                                TextStyle(fontSize: 14.sp),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
