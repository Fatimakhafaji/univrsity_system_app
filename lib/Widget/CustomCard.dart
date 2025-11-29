import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final Color? textColor;

  const CustomCard({
    super.key,
    required this.title,
    this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0.sp),
      ),
      elevation: 5,
      margin: EdgeInsets.symmetric(horizontal: 16.0.sp, vertical: 8.0.sp),
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(15.0.sp),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.0.sp),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: textColor ?? Colors.green[800],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
