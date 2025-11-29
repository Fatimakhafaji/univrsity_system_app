
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class DialogUtils {
  static void showWarningDialog(BuildContext context, String title,
      String message) {
    showDialog(
      context: context,
      barrierDismissible: false, // منع إغلاق مربع الحوار عند النقر خارج الإطار
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            title,
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold), // تحسين التصميم
          ),
          content: Text(
            message,
            style: const TextStyle(fontSize: 16), // تنسيق النص
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('إلغاء', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق مربع الحوار
              },
            ),
            TextButton(
              child: const Text('حسنًا', style: TextStyle(color: Colors.blue)),
              onPressed: () {
                Navigator.of(context).pop(); // الإغلاق والعودة
              },
            ),
          ],
        );
      },
    );
  }


  static void showLoginErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false, // منع إغلاق مربع الحوار عند النقر خارجه
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)?.errorregister??''),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text('حسنًا'),
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق مربع الحوار
              },
            ),
          ],
        );
      },
    );
  }


}
