import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:baucapp/Repository/universetyRepository.dart';
import 'package:baucapp/business_logic/cubit/mangerCubit.dart';
import 'package:baucapp/pages/HomeScreen.dart';
import 'package:baucapp/pages/LoginScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/Helper/cache_helper/cache_helper.dart';
import 'package:baucapp/Repository/CollegeRepository.dart';
import 'package:baucapp/Repository/DepartmentRepository.dart';
import 'package:baucapp/Repository/student_data_repository.dart';
import 'package:baucapp/business_logic/cubit/CollegeCubit.dart';
import 'package:baucapp/business_logic/cubit/DepartmentState.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/web_services/students_web_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthenticationCubit>(
            create:
                (_) => AuthenticationCubit(
                  StudentDataRepository(StudentsWebServices()),
                )..checkToken(),
          ),
          BlocProvider<CollegeCubit>(
            create:
                (_) => CollegeCubit(CollegeRepository(StudentsWebServices())),
          ),
          BlocProvider<DepartmentCubit>(
            create:
                (_) => DepartmentCubit(
                  DepartmentRepository(StudentsWebServices()),
                ),
          ),
          BlocProvider<MangerCubit>(
            create:
                (_) =>
                    MangerCubit(StudentDataRepository(StudentsWebServices())),
          ),
        ],

        //mng080h2@hcu.edu.iq
        //11423
        child: MaterialApp(
          title: 'جامعة بلاد الرافدين',
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'), // English
            Locale('ar'), // Arabic
          ],
          locale: const Locale('ar'),
          theme: ThemeData(
            /*primaryColor: ColorsManager.mainBlue,
            scaffoldBackgroundColor: ColorsManager.moreLightGray,*/
            primarySwatch: Colors.green,
            primaryColor: UniversityColors.primaryGreen,
            scaffoldBackgroundColor: UniversityColors.lightGreen,
          ),
          debugShowCheckedModeBanner: false,
          home: AnimatedSplashScreen(
            splashIconSize: 400,
            splash: Image.asset('images/logonew.png'),
            nextScreen: const LoginScreen(),
            duration: 3000, // مدة ظهور الشاشة بالمللي ثانية
            backgroundColor: ColorsManager.moreLightGray,
          ),
        ),
      ),
    );
  }
}
