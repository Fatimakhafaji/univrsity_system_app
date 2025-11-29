import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/pages/LoginScreen.dart';
import '../theming/colors.dart';
import '../theming/font_weight_helper.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0), // Padding حول الزر
      child: SizedBox(
        width: double.infinity, // جعل الزر بعرض الشاشة
        child: ElevatedButton.icon(
          icon: const Icon(
            Icons.logout,
            color: ColorsManager.moreLightGray,
          ), // أيقونة مع لون مخصص
          label: Text(
            AppLocalizations.of(context)!.logout,
            style: const TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeightHelper.bold,
              color: ColorsManager.moreLightGray,
            ),
          ),
          onPressed: () {
            context.read<AuthenticationCubit>().logout();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginScreen(),
              ), // الانتقال إلى الصفحة الرئيسية
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            backgroundColor: UniversityColors.darkGreen, // لون الخلفية
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0), // حواف مدورة
            ),
            elevation: 5, // ظل الزر
          ),
        ),
      ),
    );
  }
}
