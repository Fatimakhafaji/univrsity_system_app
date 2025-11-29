import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/business_logic/cubit/loading_indicator.dart';
import 'package:baucapp/models/final_Marks_Student.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/theming/styles.dart';

class GradesStudentFinalPage extends StatefulWidget {
  const GradesStudentFinalPage({Key? key}) : super(key: key);

  @override
  _GradesStudentFinalPageState createState() => _GradesStudentFinalPageState();
}

class _GradesStudentFinalPageState extends State<GradesStudentFinalPage> {
  @override
  void initState() {
    super.initState();
    _getAndSetUserData();
  }

  Future<dynamic> _getAndSetUserData() async {
    final userData =
        await context.read<AuthenticationCubit>().getAndSeMarkFinalData();
    return userData;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorsManager.moreLightGray, // تغيير لون الخلفية هنا
      child: Scaffold(
        backgroundColor:
            UniversityColors
                .backgroundColor, // تعيين خلفية شفافة لـ ScaffoldScaffold(
        appBar: AppBar(
          backgroundColor: UniversityColors.darkGreen,
          iconTheme: const IconThemeData(
            color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
          ),
          title: Text(
            AppLocalizations.of(context)?.finalresult ?? '',
            style: const TextStyle(
              color: ColorsManager.moreLightGray, // تعيين لون النص إلى الأبيض
              fontFamily: 'Elmessiri',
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
        body: BlocBuilder<AuthenticationCubit, AuthenticationState>(
          builder: (context, state) {
            if (state.status == AuthenticationStatus.authenticated) {
              final userData = state.final_marks;
              if (userData == null) {
                return const LoadingIndicator();
              }
              // else if (userData.isEmpty)
              // {
              //   return _buildEmptyState();
              // }
              else {
                _buildTableHeader();
                return _buildMarksListTable(userData);
              }
            } else {
              return _buildUnauthenticatedState();
            }
          },
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: UniversityColors.primaryGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            AppLocalizations.of(context)?.subject ?? 'المادة',
            style: TextStyle(
              color: UniversityColors.textDark,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          Text(
            AppLocalizations.of(context)?.grad ?? 'الدرجة',
            style: TextStyle(
              color: UniversityColors.textDark,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          Text(
            AppLocalizations.of(context)?.course ?? 'التقدير',
            style: TextStyle(
              color: UniversityColors.textDark,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarksListTable(FinalMarkModel marks) {
    /* if (marks.resultsAvailable.isNotEmpty) {
      return Center(
        child: Text(
          marks.resultsAvailable.toString(),
          style: TextStyles.font16blueSemiBold,
        ),
      );
    }
    // تأكد من أن `grades` ليست فارغة قبل إنشاء جدول البيانات
    if (marks.grades.isEmpty) {
      return Center(
        child: Text(
          'No grades available',
          style: TextStyles.font16blueSemiBold,
        ),
      );
    }
    return Container(
      //scrollDirection: Axis.horizontal, // للتمرير الأفقي
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: UniversityColors.lightGreen,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Table(
       // scrollDirection: Axis.vertical, // للتمرير الرأسي
        children: [
          TableRow(
            /*columnSpacing: 35.sp, // المسافة بين الأعمدة
            columns: [
              DataColumn(
                label: Text(
                  AppLocalizations.of(context)?.subject ?? '',
                  style: TextStyles.font14BlueSemiBold,
                ),
              ),
              DataColumn(
                label: Text(
                  AppLocalizations.of(context)?.grad ?? '',
                  style: TextStyles.font14BlueSemiBold,
                ),
              ),
              DataColumn(
                label: Text(
                  AppLocalizations.of(context)?.course ?? '',
                  style: TextStyles.font14BlueSemiBold,
                ),
              ),*/
             
              children: [
                Padding(padding: const EdgeInsets.all(15),
                )
              ]
          )
            ],
            rows:
                marks.grades.map((grade) {
                  return DataRow(
                    cells: [
                      DataCell(Text(grade.subjectName)),
                      DataCell(Text(grade.markTer.toString())),
                      DataCell(Text(grade.course)),
                    ],
                  );
                }).toList(),
          ),
        ],
      ),
    );*/
    _buildTableHeader();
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
                                grade.result.toString() ?? 'N/A',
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

  /*Widget _buildMarksListTable(FinalMarkModel marks) {
    if (marks.resultsAvailable.isNotEmpty) {
      return Center(
        child: Text(
          marks.resultsAvailable.toString(),
          style: TextStyles.font16blueSemiBold,
        ),
      );
    }
    // تأكد من أن `grades` ليست فارغة قبل إنشاء جدول البيانات
    if (marks.grades.isEmpty) {
      return Center(
        child: Text(
          'No grades available',
          style: TextStyles.font16blueSemiBold,
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal, // يسمح بالتمرير الأفقي
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,

        child: DataTable(
          columnSpacing: 35.sp, // المسافة بين الأعمدة
          columns: [
            DataColumn(
              label: Text(
                AppLocalizations.of(context)?.subject ?? '',
                style: TextStyles.font14BlueSemiBold,
              ),
            ),

            DataColumn(
              label: Text(
                AppLocalizations.of(context)?.grad ?? '',
                style: TextStyles.font14BlueSemiBold,
              ),
            ),
            DataColumn(
              label: Text(
                AppLocalizations.of(context)?.course ?? '',
                style: TextStyles.font14BlueSemiBold,
              ),
            ),
          ],
          rows:
              marks.grades.map((grade) {
                return DataRow(
                  cells: [
                    DataCell(Text(grade.subjectName)),
                    DataCell(
                      Text(
                        grade.result,
                        style: TextStyle(
                          color:
                              grade.result == 'ضعيف'
                                  ? ColorsManager.red
                                  : ColorsManager.darkBlue,
                        ),
                      ),
                    ),
                    DataCell(Text(grade.course)),
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }

  /*

  Widget _buildEmptyState() {
    return Center(
      child: Text('No marks available.'),
    );
  }*/
*/
  Widget _buildUnauthenticatedState() {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/login');
        },
        child: Text('Login'),
      ),
    );
  }
}
