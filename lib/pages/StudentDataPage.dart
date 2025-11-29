import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/Widget/BuildDataItem.dart';
import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/models/UserDataViewModel.dart';
import 'package:baucapp/models/Academicbiography.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import '../business_logic/cubit/loading_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';

class StudentDataPage extends StatefulWidget {
  const StudentDataPage({Key? key}) : super(key: key);

  @override
  _StudentDataPageState createState() => _StudentDataPageState();
}

class _StudentDataPageState extends State<StudentDataPage> {
  @override
  void initState() {
    super.initState();
    _getAndSetUserData();
    _getAndSetuserInfo();
  }

  Future<void> _getAndSetUserData() async {
    final userData =
        await context.read<AuthenticationCubit>().getAndSetUserData();
    return userData;
  }

  Future<List<Academic>?> _getAndSetuserInfo() async {
    final studInfo =
        await context.read<AuthenticationCubit>().getAndsetInfoUser();
    return studInfo;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorsManager.moreLightGray,
      child: Scaffold(
        backgroundColor: UniversityColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: UniversityColors.darkGreen,
          iconTheme: const IconThemeData(
            color: UniversityColors.cardBackground,
          ),
          title: Text(
            AppLocalizations.of(context)!.studData,
            style: const TextStyle(
              color: UniversityColors.white,
              fontWeight: FontWeightHelper.bold,
              fontFamily: 'Elmessiri',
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
          /*   actions: [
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
          ],*/
        ),
        body: BlocBuilder<AuthenticationCubit, AuthenticationState>(
          builder: (context, state) {
            if (state.status == AuthenticationStatus.authenticated) {
              final userData = state.userData;
              final academicData = state.academic;
              if (userData != null && academicData != null) {
                return SingleChildScrollView(
                  child: Center(
                    child: Column(
                      children: [
                        _buildUserData(userData),
                        const SizedBox(height: 20),
                        Text(
                          'السيرة الأكاديمية',
                          style: TextStyle(
                            color: UniversityColors.primaryGreen,
                            fontSize: 30,
                            fontFamily: 'Amiri',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),

                        _buildAcademicBiographyTable(academicData),
                      ],
                    ),
                  ),
                );
              } else {
                return const LoadingIndicator();
              }
            } else {
              return const Center(child: Text('Not Authenticated'));
            }
          },
        ),
      ),
    );
  }

  Widget _buildUserData(UserDataViewModel userData) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: UniversityColors.darkGreen, width: 3),
          ),
          child: Center(
            child: CachedNetworkImage(
              imageUrl: userData.imageStud!,
              fit: BoxFit.cover,
              imageBuilder:
                  (context, imageProvider) => CircleAvatar(
                    radius: 60,
                    backgroundImage: imageProvider,
                    backgroundColor: ColorsManager.moreLightGray,
                  ),
              placeholder:
                  (context, url) => const CircleAvatar(
                    radius: 60,
                    backgroundColor: ColorsManager.moreLightGray,
                    child: CircularProgressIndicator(),
                  ),
              errorWidget: (context, url, error) {
                print('Error loading image: $error'); // طباعة الخطأ
                return const CircleAvatar(
                  radius: 60,
                  backgroundColor: ColorsManager.moreLightGray,
                  child: const Icon(
                    Icons.person,
                    size: 60,
                    color: UniversityColors.primaryGreen,
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.nameStud ?? '',
          value: userData.nameStud,
          onTap: () => print('Tapped on Name'),
        ),
        const Divider(),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.deptname ?? '',
          value: userData.deptName,
          onTap: () => print('Tapped on dept'),
        ),
        const Divider(),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.studyType ?? '',
          value: userData.typeStudy,
          onTap: () => print('Tapped on type'),
        ),
        const Divider(),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.phonnumber ?? '',
          value: userData.phoneNumber,
          onTap: () => print('Tapped on number'),
        ),
        const Divider(),
        /*DataItemCard(
          title: AppLocalizations.of(context)?.email ?? '',
          value: userData.id_Stud,
        ),*/
      ],
    );
  }

  Widget _buildAcademicBiographyTable(List<Academic> academicData) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              border: Border.all(color: UniversityColors.cardBackground),
              borderRadius: BorderRadius.circular(8),
            ),
            child: // Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //  children: [
            Center(
              child: DataTable(
                columnSpacing: 20,
                dataRowHeight: 50,
                columns: const [
                  DataColumn(
                    label: Text(
                      'السنة الدراسية',
                      style: TextStyle(
                        fontFamily: 'Amiri',
                        color: UniversityColors.darkGreen,
                        fontSize: 16, // 💡 تعديل حجم الخط
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'المرحلة',
                      style: TextStyle(
                        fontFamily: 'Amiri',
                        color: UniversityColors.darkGreen,
                        fontSize: 16, // 💡 تعديل حجم الخط
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'الحالة',
                      style: TextStyle(
                        fontFamily: 'Amiri',
                        color: UniversityColors.darkGreen,
                        fontSize: 16, // 💡 تعديل حجم الخط
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                  ),
                ],
                rows:
                    academicData.map((academic) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Container(
                              padding: EdgeInsets.all(8), // فراغ داخلي للخلية
                              child: Text(
                                academic.yearName ?? 'N/A',
                                style: TextStyle(
                                  fontFamily: 'Amiri',
                                  color: UniversityColors.darkGreen,
                                  fontSize: 15,
                                  fontWeight: FontWeightHelper.bold,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: EdgeInsets.all(8), // فراغ داخلي للخلية
                              child: Text(
                                academic.stageName ?? 'N/A',
                                style: TextStyle(
                                  fontFamily: 'Amiri',
                                  color: UniversityColors.darkGreen,
                                  fontSize: 15,
                                  fontWeight: FontWeightHelper.bold,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: EdgeInsets.all(8), // فراغ داخلي للخلية
                              child: Text(
                                academic.stateName ?? 'N/A',
                                style: TextStyle(
                                  fontFamily: 'Amiri',
                                  color: UniversityColors.darkGreen,
                                  fontSize: 15,
                                  fontWeight: FontWeightHelper.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
              ),
            ),
            // ],
            // ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveCard({
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return Container(
      //margin: const EdgeInsets.all(),
      //padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: UniversityColors.cardBackground,
        borderRadius: BorderRadius.circular(25),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(width: 20, height: 10),
              const SizedBox(width: 15),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: UniversityColors.textDark,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Amiri',
                      ),
                    ),
                    Text(
                      value,
                      style: const TextStyle(
                        color: UniversityColors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Amiri',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // ),
      ),
    );
  }
}
