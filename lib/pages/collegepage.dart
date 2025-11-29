import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/Widget/CollegeListItem.dart';
import 'package:baucapp/Widget/InternetConnectivityWidget.dart';
import 'package:baucapp/business_logic/cubit/CollegeCubit.dart';
import 'package:baucapp/business_logic/cubit/CollegeState.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CollegeListScreen extends StatefulWidget {
  const CollegeListScreen({super.key});

  @override
  _CollegeListScreenState createState() => _CollegeListScreenState();
}

class _CollegeListScreenState extends State<CollegeListScreen> {
  @override
  void initState() {
    super.initState();
    // استدعاء الدالة لجلب الكليات عند تحميل الصفحة
    context.read<CollegeCubit>().fetchColleges();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,

      /*appBar: AppBar(
        backgroundColor: UniversityColors.darkGreen,
        iconTheme: const IconThemeData(
          color: ColorsManager.moreLightGray, // تغيير لون السهم إلى الأبيض
        ),
        title: Text(
          AppLocalizations.of(context)?.colleges ?? '',
          style: const TextStyle(
            color: ColorsManager.moreLightGray, // تعيين لون النص إلى الأبيض
            fontWeight:
                FontWeightHelper.bold, // يمكنك أيضاً جعل الخط عريضًا إذا أردت
            fontFamily: 'Elmessiri',
          ),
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
      ),*/
      body: ClipRRect(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(
            30.0.sp,
          ), // نفس نصف القطر الدائري المستخدم في AppBar
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                UniversityColors.darkGreen, // لون مشابه لـ AppBar
                UniversityColors.darkGreen.withOpacity(0.8), // تدرج لوني خفيف
              ],
            ),
          ),
          child: Column(
            children: [
              // AppBar مع حدود دائرية
              Container(
                color: UniversityColors.darkGreen,
                padding: EdgeInsets.only(top: 40.h, left: 10.w, right: 10.w),
                child: SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: ColorsManager.moreLightGray,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      SizedBox(width: 75),
                      Center(
                        child: Text(
                          AppLocalizations.of(context)?.colleges ?? '',
                          style: const TextStyle(
                            color: ColorsManager.moreLightGray,
                            fontWeight: FontWeightHelper.bold,
                            fontSize: 20,
                            fontFamily: 'Elmessiri',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // المحتوى الرئيسي
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: UniversityColors.backgroundColor, // خلفية الصفحة
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(
                        30.0.sp,
                      ), // حدود دائرية في الأعلى للتوافق
                    ),
                  ),
                  child: Internetconnectivitywidget(
                    child: BlocBuilder<CollegeCubit, CollegeState>(
                      builder: (context, state) {
                        if (state is CollegeLoading) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: UniversityColors.lightGreen,
                            ),
                          );
                        } else if (state is CollegeLoaded) {
                          return ListView.builder(
                            padding: EdgeInsets.all(8.0.sp),
                            itemCount: state.colleges.length,
                            itemBuilder: (context, index) {
                              final college = state.colleges[index];
                              return CollegeListItem(college: college);
                            },
                          );
                        } else if (state is CollegeError) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error,
                                  size: 50.sp,
                                  color: Colors.red,
                                ),
                                SizedBox(height: 20.sp),
                                const Text(
                                  'Failed to load colleges. Please check your internet connection.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 18),
                                ),
                                SizedBox(height: 20.sp),
                                ElevatedButton(
                                  onPressed: () {
                                    context
                                        .read<CollegeCubit>()
                                        .fetchColleges();
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          );
                        }
                        return const Center(
                          child: Text('Please fetch colleges.'),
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
    );
  }
}
