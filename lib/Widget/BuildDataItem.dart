import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/theming/styles.dart';

class DataItemCard extends StatelessWidget {
  final String title;
  final String value;

  const DataItemCard({Key? key, required this.title, required this.value})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0.sp,
      child: Padding(
        padding: EdgeInsets.all(10.0.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: TextStyles.font16blueSemiBold),
            SizedBox(height: MediaQuery.of(context).size.height / 40),
            Text(value, style: TextStyles.font13DarkBlueRegular),
          ],
        ),
      ),
    );
  }
}
