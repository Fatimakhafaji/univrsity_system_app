import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:baucapp/theming/styles.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // استيراد مكتبة FontAwesome

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: UniversityColors.darkGreen,
        iconTheme: const IconThemeData(
          color: UniversityColors.darkGreen, // تغيير لون السهم إلى الأبيض
        ),
        title: Text(
          AppLocalizations.of(context)?.who ?? '',
          style: const TextStyle(
            color: UniversityColors.darkGreen, // تعيين لون النص إلى الأبيض
            fontWeight:
                FontWeightHelper.bold, // يمكنك أيضاً جعل الخط عريضًا إذا أردت
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.sp),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // لضمان تمركز العناصر في الوسط
          children: [
            // اسم الجامعة
            Text(
              AppLocalizations.of(context)?.collegeName ?? '',
              style: TextStyles.font24BlackBold,
            ),
            SizedBox(height: 20.0.sp), // مسافة بين اسم الجامعة والشعار
            // شعار الجامعة
            ClipRRect(
              borderRadius: BorderRadius.circular(20.0.sp),
              child: Image.asset(
                'images/logonew.png',
                width: 280.sp,
                height: 300.sp,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 30.0.sp), // مسافة بين الشعار والنص
            // العبارة "للتواصل معنا"
            Text(
              'للتواصل معنا:',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: UniversityColors.textDark,
              ),
            ),
            SizedBox(height: 10.0.sp), // مسافة بين العبارة والأيقونات
            // الأيقونات
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.web,
                    size: 30.sp,
                    color: UniversityColors.textDark,
                  ),
                  onPressed: () => _launchURL('https://bauc14.edu.iq/'),
                ),
                SizedBox(width: 20.0.sp),
                IconButton(
                  icon: Icon(
                    Icons.facebook,
                    size: 30.sp,
                    color: UniversityColors.textDark,
                  ),
                  onPressed:
                      () => _launchURL(
                        'https://www.facebook.com/share/1Ac3SYKJTi/?mibextid=wwXIfr',
                      ),
                ),
                SizedBox(width: 20.0.sp),
                IconButton(
                  icon: Icon(
                    Icons.camera_alt,
                    size: 30.sp,
                    color: UniversityColors.textDark,
                  ),
                  onPressed:
                      () => _launchURL(
                        'https://www.instagram.com/bauc14?igsh=MWJ2c2VxZWtreDd6aQ==',
                      ),
                ),
                SizedBox(width: 20.0.sp),
                IconButton(
                  icon: FaIcon(
                    FontAwesomeIcons.whatsapp,
                    size: 30.sp,
                    color: UniversityColors.textDark,
                  ),
                  onPressed:
                      () => _launchURL(
                        'https://wa.me/9647845092037',
                      ), // رابط WhatsApp
                ),
                SizedBox(width: 20.0.sp),
                IconButton(
                  icon: FaIcon(
                    FontAwesomeIcons.youtube,
                    size: 30.sp,
                    color: UniversityColors.textDark,
                  ),
                  onPressed:
                      () => _launchURL(
                        'https://youtube.com/@bauc14?si=-TF2yf81mVwzgcog',
                      ), // رابط YouTube
                ),
              ],
            ),
            SizedBox(height: 30.0.sp), // مسافة بين الشعار والنص
            // العبارة "للتواصل معنا"
            Text(
              'أ.د.فراس محمد أسود ',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: UniversityColors.textDark,
                fontFamily: 'Amiri',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة لفتح الروابط في المتصفح
  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
