import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/pages/AboutUsScreen.dart';
import 'package:baucapp/pages/AllDepartmentsScreen.dart';
import 'package:baucapp/pages/collegepage.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/pages/HomeScreen.dart';
import 'package:baucapp/pages/Home_page.dart';
import 'LoginScreen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/theming/styles.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height / 3.sp;
    double iconSize = 50.0.sp;

    return Scaffold(
      backgroundColor: ColorsManager.lightGray,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              ColorsManager.mainBlue, // أخضر داكن
              ColorsManager.accentGreen, // أخضر فاتح
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Center(
              child: Padding(
                padding: EdgeInsets.all(20.0.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      child: Image.asset(
                        'images/logonew.png',
                        fit: BoxFit.contain,
                        width: screenWidth,
                        height: screenHeight,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    Text(
                      // AppLocalizations.of(context)?.collegeName ?? '',
                      'ن والقلم وما يسطرون',
                      style: TextStyles.font24BlueBold,
                    ),
                    /*SizedBox(height: screenHeight * 0.05.sp),
                    Container(
                      padding: EdgeInsets.all(4.sp),
                      decoration: BoxDecoration(
                        color: ColorsManager.lightGray,
                        borderRadius: BorderRadius.circular(10.sp),
                      ),
                      child: Text(
                        AppLocalizations.of(context)?.textwelcome ?? '',
                        textAlign: TextAlign.justify,
                        style: TextStyles.font16blueSemiBold.copyWith(
                          color: ColorsManager.mainBlue,
                        ),
                      ),
                    ),*/
                    SizedBox(height: screenHeight * 0.02.sp),
                    Text(
                      'تأسست عام 2014 / 1435 هـ',
                      style: TextStyle(
                        fontSize: 18.sp,
                        color: Colors.white.withOpacity(0.9),
                        fontFamily: 'Tajawal',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(bottom: 20.0.sp),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildIconWithText(context, Icons.school, 'الكليات', () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const CollegeListScreen(),
                      ),
                    );
                  }),
                  _buildIconWithText(context, Icons.business, 'الأقسام', () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const AllDepartmentsScreen(),
                      ),
                    );
                  }),
                  _buildIconWithText(context, Icons.person, 'الطالب', () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder:
                            (context) => BlocBuilder<
                              AuthenticationCubit,
                              AuthenticationState
                            >(
                              builder: (context, state) {
                                if (state.status ==
                                    AuthenticationStatus.authenticated) {
                                  if (state.role == 'Univ') {
                                    return const HomeScreenPage();
                                  } else if (state.role == 'Stud') {
                                    return const HomeScreen();
                                  }
                                }
                                return const LoginScreen();
                              },
                            ),
                      ),
                    );
                  }),
                  _buildIconWithText(context, Icons.info, 'من نحن', () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const AboutUsScreen(),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithText(
    BuildContext context,
    IconData icon,
    String text,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      splashColor: ColorsManager.lightGreen.withOpacity(0.5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorsManager.moreLightGray,
              boxShadow: [
                const BoxShadow(
                  color: Colors.black26,
                  offset: Offset(4, 4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: ColorsManager.moreLightGray,
                  offset: Offset(-4.sp, -4.sp),
                  blurRadius: 8.sp,
                  spreadRadius: 1.sp,
                ),
              ],
            ),
            padding: EdgeInsets.all(12.sp),
            child: Icon(icon, size: 50.0.sp, color: ColorsManager.lightGreen),
          ),
          SizedBox(height: 8.0.sp),
          Text(text, style: TextStyles.font16WhiteSemiBold),
        ],
      ),
    );
  }
}
