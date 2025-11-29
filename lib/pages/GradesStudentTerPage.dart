import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/business_logic/cubit/loading_indicator.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/theming/styles.dart';

import '../models/StudentMarks.dart';

class GradesStudentTerPage extends StatefulWidget {
  const GradesStudentTerPage({Key? key}) : super(key: key);

  @override
  _GradesStudentTerPageState createState() => _GradesStudentTerPageState();
}

class _GradesStudentTerPageState extends State<GradesStudentTerPage> {
  @override
  void initState() {
    super.initState();
    _getAndSetUserData();
  }

  Future<dynamic> _getAndSetUserData() async {
    /*  final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int? idstud = prefs.getInt('idstud');
    final String token = prefs.getString('token').toString();*/
    final userData =
        await context.read<AuthenticationCubit>().getAndSeMarkTerData();
    return userData;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: UniversityColors.darkGreen,
        iconTheme: const IconThemeData(
          color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
        ),
        title: Text(
          AppLocalizations.of(context)?.marks ?? '',
          style: const TextStyle(
            color: UniversityColors.white, // تعيين لون النص إلى الأبيض
            fontWeight:
                FontWeightHelper.bold, // يمكنك أيضاً جعل الخط عريضًا إذا أردت
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.power_settings_new_outlined,
              color: UniversityColors.cardBackground,
            ),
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
        ],
      ),
      body: Container(
        decoration: BoxDecoration(),
        child: BlocBuilder<AuthenticationCubit, AuthenticationState>(
          builder: (context, state) {
            if (state.status == AuthenticationStatus.authenticated) {
              final userData = state.marks;
              if (userData == null) {
                return const LoadingIndicator();
              }
              // else if (userData.isEmpty)
              // {
              //   return _buildEmptyState();
              // }
              else {
                // _buildTableHeader();
                return _buildMarksTable(userData);
              }
            } else {
              return _buildUnauthenticatedState();
            }
          },
        ),
      ),
    );
  }

  Widget _buildMarksTable(StudentMarkModel marks) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 16.sp,
              vertical: 8.sp,
            ), // مسافة عمودية
            decoration: BoxDecoration(
              border: Border.all(
                color: UniversityColors.primaryGreen.withOpacity(0.5),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.sp),
            ),
            child: Column(
              children: [
                // رأس الجدول مع مسافة داخلية
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 16.sp,
                  ), // زيادة المسافة الرأسية
                  decoration: BoxDecoration(
                    color: UniversityColors.primaryGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(12.sp),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.sp,
                          ), // مسافة أفقية
                          child: Text(
                            'اسم المادة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'Amiri',
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 1.5,
                        height: 24.sp,
                        color: UniversityColors.primaryGreen.withOpacity(0.5),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.sp,
                          ), // مسافة أفقية
                          child: Text(
                            'الدرجة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'Amiri',
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 1.5,
                        height: 24.sp,
                        color: UniversityColors.primaryGreen.withOpacity(0.5),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.sp,
                          ), // مسافة أفقية
                          child: Text(
                            'النظام',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'Amiri',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // محتوى الجدول مع مسافات بين العناصر
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: marks.grades.length,
                  separatorBuilder:
                      (context, index) => Container(
                        height: 8.sp, // زيادة مسافة الفاصل بين الصفوف
                        color: Colors.transparent,
                      ),
                  itemBuilder: (context, index) {
                    final grade = marks.grades[index];
                    return Container(
                      margin: EdgeInsets.symmetric(
                        vertical: 4.sp,
                      ), // مسافة بين العناصر
                      padding: EdgeInsets.symmetric(
                        vertical: 12.sp,
                        horizontal: 4.sp,
                      ), // مسافة داخلية
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.sp,
                              ), // مسافة أفقية
                              child: Text(
                                grade.subjectName ?? 'N/A',
                                textAlign:
                                    TextAlign.right, // محاذاة للنص العربي
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: UniversityColors.textDark,
                                  fontFamily: 'Amiri',
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 1.5,
                            height: 24.sp,
                            color: UniversityColors.primaryGreen.withOpacity(
                              0.3,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.sp,
                              ), // مسافة أفقية
                              child: Text(
                                grade.markTer.toString() ?? 'N/A',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: UniversityColors.textDark,
                                  fontFamily: 'Amiri',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: 1.5,
                            height: 24.sp,
                            color: UniversityColors.primaryGreen.withOpacity(
                              0.3,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.sp,
                              ), // مسافة أفقية
                              child: Text(
                                grade.course ?? 'N/A',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: UniversityColors.textDark,
                                  fontFamily: 'Amiri',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnauthenticatedState() {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/login');
        },
        child: const Text('Login'),
      ),
    );
  }
}
