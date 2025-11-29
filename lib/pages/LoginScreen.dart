import 'package:baucapp/business_logic/cubit/mangerCubit.dart';
import 'package:baucapp/pages/Home_page.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/Widget/DialogUtils.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/pages/HomeScreen.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import '../business_logic/cubit/auth_state.dart';
import '../business_logic/cubit/loading_indicator.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../Widget/university_login_screen.dart';
import '../pages/collegepage.dart';
import '../pages/AllDepartmentsScreen.dart';
import '../pages/AboutUsScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      body: SafeArea(
        child: BlocConsumer<AuthenticationCubit, AuthenticationState>(
          listener: (context, state) {
            if (state.status == AuthenticationStatus.authenticated) {
              if (state.role == 'Stud') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              } else if (state.role == 'Univ') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreenPage(),
                  ),
                );
              }
            } else if (state.status == AuthenticationStatus.unauthenticated) {
              if (state.errorMessage != null) {
                DialogUtils.showLoginErrorDialog(context, state.errorMessage!);
              }
            }
          },
          builder: (context, state) {
            if (state.status == AuthenticationStatus.unknown ||
                state.status == AuthenticationStatus.loading) {
              return const LoadingIndicator();
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  _buildUniversityLogo(),
                  const SizedBox(height: 30),
                  const Text(
                    'تسجيل الدخول',
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                      color: UniversityColors.darkGreen,
                      fontStyle: FontStyle.italic,
                      fontFamily: 'ElMessiri',
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'تواصل مع قسم التسجيل\nللحصول على معلومات الدخول',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 23,
                      color: UniversityColors.darkGreen,
                      fontStyle: FontStyle.italic,
                      fontFamily: 'ElMessiri',
                    ),
                  ),
                  const SizedBox(height: 40),
                  _buildUsernameField(),
                  const SizedBox(height: 20),
                  _buildPasswordField(),
                  const SizedBox(height: 30),
                  _buildLoginButton(context), // إضافة زر تسجيل الدخول هنا
                  const SizedBox(height: 20),
                  if (state.status == AuthenticationStatus.unauthenticated &&
                      state.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        state.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showActionButtons(context);
        },
        backgroundColor: UniversityColors.darkGreen,
        child: const Icon(Icons.menu, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildUniversityLogo() {
    return Container(
      width: 150,
      height: 150,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: UniversityColors.white,
      ),
      child: ClipOval(
        child: Image.asset(
          'images/logonew.png',
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) => const Icon(
                Icons.school,
                size: 80,
                color: UniversityColors.primaryGreen,
              ),
        ),
      ),
    );
  }

  Widget _buildUsernameField() {
    return TextField(
      controller: usernameController,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        filled: true,
        fillColor: UniversityColors.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: UniversityColors.white),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 20,
        ),
        hintText: 'اسم المستخدم',
        hintStyle: const TextStyle(
          color: UniversityColors.darkGreen,
          fontSize: 20,
          fontFamily: 'Amiri',
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    return Row(
      children: [
        /* Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: UniversityColors.cardBackground,
            borderRadius: BorderRadius.circular(25),
          ),
          child: IconButton(
            icon: Icon(
              isPasswordVisible ? Icons.visibility_off : Icons.visibility,
              color: UniversityColors.white,
            ),
            onPressed: () {
              setState(() {
                isPasswordVisible = !isPasswordVisible;
              });
            },
          ),
        ),*/
        //const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: passwordController,
            obscureText: !isPasswordVisible,
            decoration: InputDecoration(
              filled: true,
              fillColor: UniversityColors.cardBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(
                  color: UniversityColors.white,
                  width: 40,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 20,
              ),
              hintText: 'كلمة المرور',
              hintStyle: const TextStyle(
                color: UniversityColors.darkGreen,
                fontSize: 20,
                fontFamily: 'Amiri',
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () async {
          if (usernameController.text.isEmpty ||
              passwordController.text.isEmpty) {
            DialogUtils.showWarningDialog(
              context,
              AppLocalizations.of(context)!.wrong,
              AppLocalizations.of(context)!.required,
            );
          } else {
            await context.read<AuthenticationCubit>().login(
              usernameController.text,
              passwordController.text,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: UniversityColors.textDark,
        ),
        child: const Text(
          'تسجيل الدخول',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontStyle: FontStyle.italic,
            fontFamily: 'Amiri',
          ),
        ),
      ),
    );
  }

  void _showActionButtons(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildActionButton(
                context,
                icon: Icons.school,
                label: 'الكليات',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CollegeListScreen(),
                    ),
                  );
                  // Navigator.pop(context); // إغلاق الـ BottomSheet
                },
              ),
              _buildActionButton(
                context,
                icon: Icons.business,
                label: 'الأقسام',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const AllDepartmentsScreen(),
                    ),
                  );
                  // Navigator.pop(context);
                },
              ),
              _buildActionButton(
                context,

                icon: Icons.login,
                label: 'تسجيل الدخول',
                onTap: () async {
                  if (usernameController.text.isEmpty ||
                      passwordController.text.isEmpty) {
                    DialogUtils.showWarningDialog(
                      context,
                      AppLocalizations.of(context)!.wrong,
                      AppLocalizations.of(context)!.required,
                    );
                  } else {
                    await context.read<AuthenticationCubit>().login(
                      usernameController.text,
                      passwordController.text,
                    );
                  }
                  // Navigator.pop(context);
                },
              ),
              _buildActionButton(
                context,
                icon: Icons.contact_mail,
                label: 'تواصل معنا',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const AboutUsScreen(),
                    ),
                  );
                  // Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: UniversityColors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(icon, color: UniversityColors.white),
              const SizedBox(width: 16),
              Center(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: UniversityColors.textLight,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),

              /*  Expanded(
                child: InkWell(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: UniversityColors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
