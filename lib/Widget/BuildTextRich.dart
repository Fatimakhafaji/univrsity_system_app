import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/theming/styles.dart';

class DataItemTextRich extends StatelessWidget {
  final String title;
  final String value;

  const DataItemTextRich ({
    Key? key,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding:  EdgeInsets.all(20.0.sp),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
                text: '$title: ',
                style: TextStyles.font16blueSemiBold
            ),

            TextSpan(
                text: value,
                style: TextStyles.font13DarkBlueRegular
            ),
          ],
        ),
      ),
    );
  }
}
