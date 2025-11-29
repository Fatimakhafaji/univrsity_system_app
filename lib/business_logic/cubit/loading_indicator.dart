import 'package:flutter/material.dart';
import 'package:baucapp/theming/my_colors.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: MyColors.myBlue,), // يستخدم لعرض رمز التحميل الدائري
    );
  }
}
