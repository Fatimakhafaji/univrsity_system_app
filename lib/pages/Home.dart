import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/pages/AllCollege.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:baucapp/pages/medicalCollege.dart';
import 'package:baucapp/pages/otherCollege.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/Widget/CustomCard.dart'; // استيراد الويدجت الجديدة
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreenPage extends StatelessWidget {
  const HomeScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

      /* body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.green[100]!, // لون أخضر فاتح
              Colors.green[300]!, // لون أخضر متوسط مع ظلال
            ],
            stops: const [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // البطاقة الأولى: كليات طبية
                CustomCard(
                  title:
                      AppLocalizations.of(context)?.scholarshipStudents ??
                      'طلاب المنحة',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScholarshipcollegeScreen(),
                      ),
                    );
                  },
                ),
                // البطاقة الثانية: بقية الكليات
                CustomCard(
                  title:
                      AppLocalizations.of(context)?.remainingStages ??
                      'المراحل المتبقية',
                  onTap: () {
                    // يمكن إضافة التنقل إلى صفحة بقية الكليات هنا
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RemainingStagessScreen(),
                      ),
                    );
                  },
                ),
                // البطاقة الثالثة: عرض كل الكليات
                CustomCard(
                  title:
                      AppLocalizations.of(context)?.firstStageStudents ??
                      'طلاب المرحلة الأولىٍ',
                  onTap: () {
                    // يمكن إضافة التنقل إلى صفحة عرض كل الكليات هنا
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FirstStagesScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),*/
    );
  }
}
