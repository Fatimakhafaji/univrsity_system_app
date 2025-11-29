import 'package:baucapp/Repository/student_data_repository.dart';
import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/business_logic/cubit/manger_state.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/business_logic/cubit/mangerCubit.dart';
import 'package:baucapp/Repository/universetyRepository.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/web_services/students_web_service.dart';
import 'package:baucapp/Widget/CustomCard.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/*class ScholarshipcollegeScreen extends StatelessWidget {
  const ScholarshipcollegeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              MangerCubit(StudentDataRepository(StudentsWebServices()))
                ..fetchScholarship(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: ColorsManager.mainBlue,
          iconTheme: const IconThemeData(color: ColorsManager.moreLightGray),
          leading: IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthenticationCubit>().logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LogoutButton(),
                ), // الانتقال إلى شاشة الترحيب
              );
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WelcomeScreen(),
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
              colors: [Colors.green[100]!, Colors.green[300]!],
              stops: const [0.0, 1.0],
            ),
          ),
          child: BlocBuilder<MangerCubit, mangerState>(
            builder: (context, state) {
              if (state is MangerLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is MangerLoaded) {
                if (state.channels.isEmpty) {
                  return Center(
                    child: Text(
                      AppLocalizations.of(context)?.noDataAvailable ??
                          'لا توجد بيانات متاحة.',
                    ),
                  );
                }
                return ListView.builder(
                  padding: EdgeInsets.all(8.0.sp),
                  itemCount: state.channels.length,
                  itemBuilder: (context, index) {
                    final college = state.channels[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0.sp),
                      ),
                      elevation: 5,
                      margin: EdgeInsets.symmetric(vertical: 8.0.sp),
                      child: Padding(
                        padding: EdgeInsets.all(16.0.sp),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              college.admissionChannel,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: Colors.green[800],
                              ),
                            ),
                            SizedBox(height: 8.0.sp),
                            Text(
                              '${AppLocalizations.of(context)?.studentCount ?? 'عدد الطلاب'}: ${college.studentCount}',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '${AppLocalizations.of(context)?.totalPaidAmount ?? 'إجمالي المبلغ'}: ${college.totalPaidAmount} IQD',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              } else if (state is MangerError) {
                return Center(
                  child: Text(
                    '${AppLocalizations.of(context)?.error ?? 'خطأ'}: ${state.message}',
                  ),
                );
              }
              return Center(
                child: Text(
                  AppLocalizations.of(context)?.noDataAvailable ??
                      'لا توجد بيانات متاحة.',
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}*/
