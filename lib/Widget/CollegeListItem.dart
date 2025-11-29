import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/models/College.dart';
import 'package:baucapp/pages/CollegeDepartmentsScreen.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/styles.dart';

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/models/College.dart';
import 'package:baucapp/pages/CollegeDepartmentsScreen.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/styles.dart';

class CollegeListItem extends StatelessWidget {
  final College college;

  const CollegeListItem({super.key, required this.college});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.sp, horizontal: 16.sp),
      decoration: BoxDecoration(
        color: UniversityColors.lightGreen,
        borderRadius: BorderRadius.circular(12.sp),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.sp,
          vertical: 12.sp,
        ),
        leading: Container(
          width: 50.sp,
          height: 50.sp,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: UniversityColors.darkGreen,
          ),
          child: Center(
            child:
                college.collegeLogo?.isNotEmpty ?? false
                    ? ClipRRect(
                      borderRadius: BorderRadius.circular(25.sp),
                      child: CachedNetworkImage(
                        imageUrl: college.collegeLogo!,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) => Container(
                              color: Colors.grey[200],
                              child: Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                  color: UniversityColors.primaryGreen,
                                ),
                              ),
                            ),
                        errorWidget:
                            (context, url, error) => Icon(
                              Icons.school,
                              color: Colors.white,
                              size: 24.sp,
                            ),
                      ),
                    )
                    : Icon(Icons.school, color: Colors.white, size: 24.sp),
          ),
        ),
        title: Text(
          college.collegeName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: UniversityColors.textDark,
            fontFamily: 'Elmessiri',
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16.sp,
          color: UniversityColors.primaryGreen,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      CollegeDepartmentsScreen(collegeId: college.collegeId),
            ),
          );
        },
      ),
    );
  }
}
