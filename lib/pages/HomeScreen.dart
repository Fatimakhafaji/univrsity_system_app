import 'package:baucapp/pages/AboutUsScreen.dart';
import 'package:baucapp/pages/AllDepartmentsScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:baucapp/pages/financial_page.dart';
import 'package:baucapp/pages/GradesStudentFinalPage.dart';
import 'package:baucapp/pages/GradesStudentTerPage.dart';
import 'package:baucapp/pages/StudentDataPage.dart';
import 'package:baucapp/pages/collegepage.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:baucapp/theming/font_weight_helper.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _showActionButtons = false;
  final double _buttonSize = 56.0;
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const StudentDataPage(),
    const GradesStudentTerPage(),
    const GradesStudentFinalPage(),
    const FinancialIDataPage(),
  ];
  final List<Widget> _bottomNavPages = [
    const StudentDataPage(), // الرئيسية / صفحة بيانات الطالب
    const CollegeListScreen(), // الكليات
    const AllDepartmentsScreen(), // الأقسام
    const AboutUsScreen(), // تواصل معنا
  ];
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleActionButtons() {
    setState(() {
      _showActionButtons = !_showActionButtons;
      if (_showActionButtons) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _navigateToStudentSpecificPage(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
    _toggleActionButtons(); // إغلاق أزرار الإجراءات بعد التنقل
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      body: Stack(
        children: [
          _bottomNavPages[_currentIndex], // عرض المحتوى الرئيسي للصفحة المختارة
          // عرض أزرار الإجراءات العائمة بشكل شرطي
          if (_showActionButtons)
            Positioned.fill(
              child: GestureDetector(
                onTap: _toggleActionButtons, // إغلاق عند النقر خارج الأزرار
                child: Container(
                  color: Colors.black54, // طبقة شفافة لتعتيم الخلفية
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: 80.h + _buttonSize,
                    ), // تحديد الموضع فوق زر الـ FAB وشريط التنقل السفلي
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildActionButton(
                          icon: Icons.money,
                          label:
                              AppLocalizations.of(context)?.financialIData ??
                              'كشف الحساب',
                          onTap:
                              () => _navigateToStudentSpecificPage(
                                const FinancialIDataPage(),
                              ),
                        ),
                        SizedBox(height: 10.h),
                        _buildActionButton(
                          icon: Icons.grade,
                          label:
                              AppLocalizations.of(context)?.finalresult ??
                              'الدرجات النهائية',
                          onTap:
                              () => _navigateToStudentSpecificPage(
                                const GradesStudentFinalPage(),
                              ),
                        ),
                        SizedBox(height: 10.h),
                        _buildActionButton(
                          icon: Icons.school,
                          label:
                              AppLocalizations.of(context)?.grad ??
                              'درجات الفصل',
                          onTap:
                              () => _navigateToStudentSpecificPage(
                                const GradesStudentTerPage(),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      // الزر العائم (Floating Action Button)
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleActionButtons,
        backgroundColor: UniversityColors.primaryGreen,
        child: Icon(
          _showActionButtons ? Icons.close : Icons.add,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // شريط التنقل السفلي (Bottom Navigation Bar)
      bottomNavigationBar: BottomAppBar(
        color: UniversityColors.darkGreen, // لون خلفية الشريط السفلي
        shape: const CircularNotchedRectangle(), // شكل مستطيل مقطوع للزر العائم
        notchMargin: 8.0, // المسافة حول الزر العائم
        child: SizedBox(
          height: 60.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                icon: Icons.home,
                label: AppLocalizations.of(context)?.home ?? 'الرئيسية',
                index: 0,
              ),
              _buildBottomNavItem(
                icon: Icons.school,
                label: AppLocalizations.of(context)?.colleges ?? 'الكليات',
                index: 1,
              ),
              // مساحة فارغة للزر العائم
              SizedBox(width: _buttonSize + 20.w),
              _buildBottomNavItem(
                icon: Icons.groups,
                label: AppLocalizations.of(context)?.depts ?? 'الأقسام',
                index: 2,
              ),
              _buildBottomNavItem(
                icon: Icons.contact_mail,
                label: 'تواصل معنا',
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة مساعدة لبناء عناصر شريط التنقل السفلي
  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      customBorder: const CircleBorder(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: _currentIndex == index ? Colors.white : Colors.grey[400],
            size: 24.sp,
          ),
          Text(
            label,
            style: TextStyle(
              color: _currentIndex == index ? Colors.white : Colors.grey[400],
              fontSize: 10.sp,
              fontFamily: 'Amiri',
            ),
          ),
        ],
      ),
    );
  }

  // دالة مساعدة لبناء أزرار الإجراءات التي تظهر من الزر العائم
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ScaleTransition(
      scale: _animation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: UniversityColors.darkGreen,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 28.sp),
            ),
          ),
          SizedBox(height: 5.h),
          Text(
            label,
            style: TextStyle(
              color: UniversityColors.white,
              fontSize: 12.sp,
              fontFamily: 'Amiri',
            ),
          ),
        ],
      ),
    );
  }
}

/*backgroundColor: UniversityColors.backgroundColor,
      body:Stack(
       //_pages[_currentIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // الأزرار الإضافية (تظهر عند الضغط على الدائرة)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _showActionButtons ? 120 : 0,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildActionButton(Icons.person, "معلومات", 0),
                  SizedBox(width: 10),
                  _buildActionButton(Icons.grade, "السعي", 1),
                  SizedBox(width: 10),
                  _buildActionButton(Icons.list, "النهائي", 2),
                  SizedBox(width: 10),
                  _buildActionButton(Icons.payment, "حسابات", 3),
                ],
              ),
            ),
          ),
          // زر الدائرة المتحركة
          Container(
            color: UniversityColors.white,
            padding: EdgeInsets.only(bottom: 10),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _showActionButtons = !_showActionButtons;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _buttonSize,
                  height: _buttonSize,
                  decoration: BoxDecoration(
                    color: UniversityColors.primaryGreen,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: 1,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    _showActionButtons ? Icons.close : Icons.menu,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    );
  }*

  Widget _buildActionButton(IconData icon, String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
          _showActionButtons = false;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color:
                  _currentIndex == index
                      ? UniversityColors.primaryGreen
                      : UniversityColors.darkGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white),
          ),
          SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              color:
                  _currentIndex == index
                      ? UniversityColors.primaryGreen
                      : UniversityColors.textDark,
              fontSize: 12,
              fontWeight:
                  _currentIndex == index ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}*/

/*DefaultTabController(
      length: 4, // عدد صفحات العرض
      child: Scaffold(
        backgroundColor: UniversityColors.backgroundColor,
        body: Container(
          color: UniversityColors.backgroundColor, // تعيين خلفية للـ TabBarView
          /*child: const TabBarView(
            children: [Tab1Page(), Tab2Page(), Tab4Page(), Tab3Page()],
          ),*/
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // الأزرار الإضافية (تظهر عند الضغط على الدائرة)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: _showActionButtons ? 120 : 0,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(Icons.person, "معلومات"),
                    SizedBox(width: 10),
                    _buildActionButton(Icons.grade, "السعي"),
                    SizedBox(width: 10),
                    _buildActionButton(Icons.list, "النهائي"),
                    SizedBox(width: 10),
                    _buildActionButton(Icons.payment, "حسابات"),
                  ],
                ),
              ),
            ),
            // شريط التبويبات السفلي
            Container(
              color: UniversityColors.white,
              decoration: BoxDecoration(),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  /*const TabBar(
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white70,
                    labelStyle: TextStyle(fontWeight: FontWeightHelper.bold),
                    tabs: [
                      Tab(text: "معلومات", icon: Icon(Icons.person)),
                      Tab(text: "السعي", icon: Icon(Icons.grade)),
                      Tab(text: "النهائي", icon: Icon(Icons.list)),
                      Tab(text: "حسابات", icon: Icon(Icons.payment)),
                    ],
                  ),*/
                  // زر الدائرة المتحركة
                  Positioned(
                    bottom: 10,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _showActionButtons = !_showActionButtons;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _buttonSize,
                        height: _buttonSize,
                        decoration: BoxDecoration(
                          color: UniversityColors.primaryGreen,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              spreadRadius: 1,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          _showActionButtons
                              ? Icons.close
                              : Icons.circle_notifications_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: UniversityColors.darkGreen,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(color: UniversityColors.textDark, fontSize: 12),
        ),
      ],
    );
  }
}

class Tab1Page extends StatelessWidget {
  const Tab1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const StudentDataPage();
  }
}

class Tab2Page extends StatelessWidget {
  const Tab2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const GradesStudentTerPage();
  }
}

class Tab4Page extends StatelessWidget {
  const Tab4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const GradesStudentFinalPage();
  }
}

class Tab3Page extends StatelessWidget {
  const Tab3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const FinancialIDataPage();
  }
}*/
