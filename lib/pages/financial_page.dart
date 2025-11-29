import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baucapp/Widget/BuildTextRich.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/models/Account.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:intl/intl.dart';
import '../business_logic/cubit/loading_indicator.dart';

class FinancialIDataPage extends StatefulWidget {
  const FinancialIDataPage({Key? key}) : super(key: key);
  @override
  _FinancialIDataPageState createState() => _FinancialIDataPageState();
}

class _FinancialIDataPageState extends State<FinancialIDataPage> {
  @override
  void initState() {
    super.initState();
    _getAndSetUserData();
  }

  Future<Account?> _getAndSetUserData() async {
    final userData =
        await context.read<AuthenticationCubit>().getAndSetFinancial();
    if (userData != null) {
      return userData;
    }
    /* if (idstud != null) {

    }*/
    return null;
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
          AppLocalizations.of(context)?.financialIData ?? '',
          style: const TextStyle(
            color: ColorsManager.moreLightGray, // تعيين لون النص إلى الأبيض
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
          ), //('FinancialI Data),
        ],
      ),
      body: BlocBuilder<AuthenticationCubit, AuthenticationState>(
        builder: (context, state) {
          if (state.status == AuthenticationStatus.authenticated) {
            final userData = state.accounts;
            if (userData != null) {
              return Column(
                children: [
                  Expanded(child: _buildUserData(userData)),
                  // const LogoutButton(),
                ],
              );
            } else {
              return const LoadingIndicator();
            }
          } else {
            return const LogoutButton();
          }
        },
      ),
    );
  }

  Widget _buildUserData(Account userData) {
    NumberFormat formatter = NumberFormat.currency(
      locale: 'ar_IQ', // تحديد اللغة للدينار العراقي
      symbol: 'د.ع.', // رمز العملة للدينار العراقي
    );
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.yearname ?? '',
          value: userData.academicYearName.toString(),
          onTap: () => print('year'),
        ),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.moneyll ?? '',
          value: formatter.format(userData.remainingAmount).toString(),
          onTap: () => print('tapped on money'),
        ),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.pushall ?? '',
          value: formatter.format(userData.totalNonRequired).toString(),
          onTap: () => print('tapped on push'),
        ),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.discount ?? '',
          value: formatter.format(userData.disCountAll).toString(),
          onTap: () => print('tapped on disCount'),
        ),
        _buildInteractiveCard(
          title: AppLocalizations.of(context)?.suball ?? '',
          value: formatter.format(userData.totalPaidAmount).toString(),
          onTap: () => print('tapped on total'),
        ),

        // Add more data items here if available
      ],
    );
  }

  Widget _buildInteractiveCard({
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: UniversityColors.cardBackground,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                fontFamily: 'Amiri',
              ),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontFamily: 'Amiri'),
            ),
          ],
        ),
      ),
      /*Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(value),
            ],
          ),
        ),
      ),*/
    );
  }
}
