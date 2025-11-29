import 'package:flutter/material.dart';
import '../theming/university_theme.dart';

/// مكون شاشة تسجيل الدخول لجامعة بلاد الرافدين
///
/// يمكن استخدام هذا المكون في أي تطبيق Flutter
///
/// مثال على الاستخدام:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(
///     builder: (context) => UniversityLoginScreen(
///       onLogin: (username, password) {
///         // منطق تسجيل الدخول
///       },
///       onCollegesPressed: () {
///         // الانتقال إلى شاشة الكليات
///       },
///       onDepartmentsPressed: () {
///         // الانتقال إلى شاشة الأقسام
///       },
///       onContactPressed: () {
///         // الانتقال إلى شاشة التواصل
///       },
///     ),
///   ),
/// );
/// ```
class UniversityLoginScreen extends StatefulWidget {
  /// دالة يتم استدعاؤها عند الضغط على زر تسجيل الدخول
  final Function(String username, String password)? onLogin;

  /// دالة يتم استدعاؤها عند الضغط على زر الكليات
  final VoidCallback? onCollegesPressed;

  /// دالة يتم استدعاؤها عند الضغط على زر الأقسام
  final VoidCallback? onDepartmentsPressed;

  /// دالة يتم استدعاؤها عند الضغط على زر التواصل معنا
  final VoidCallback? onContactPressed;

  /// دالة يتم استدعاؤها عند الضغط على زر الإغلاق
  final VoidCallback? onClosePressed;

  /// مسار صورة شعار الجامعة
  final String? logoAssetPath;

  const UniversityLoginScreen({
    Key? key,
    this.onLogin,
    this.onCollegesPressed,
    this.onDepartmentsPressed,
    this.onContactPressed,
    this.onClosePressed,
    this.logoAssetPath,
  }) : super(key: key);

  @override
  State<UniversityLoginScreen> createState() => _UniversityLoginScreenState();
}

class _UniversityLoginScreenState extends State<UniversityLoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 50),

              // شعار الجامعة
              _buildUniversityLogo(),

              const SizedBox(height: 30),

              // عنوان تسجيل الدخول
              const Text(
                'تسجيل الدخول',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: UniversityColors.primaryGreen,
                ),
              ),

              const SizedBox(height: 10),

              // النص التوضيحي
              const Text(
                'تواصل مع قسم التسجيل\nللحصول على معلومات الدخول',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: UniversityColors.textLight,
                ),
              ),

              const SizedBox(height: 40),

              // حقل اسم المستخدم
              _buildUsernameField(),

              const SizedBox(height: 20),

              // حقل كلمة المرور مع زر إظهار/إخفاء
              _buildPasswordField(),

              const SizedBox(height: 20),

              // زر الأقسام
              _buildDepartmentsButton(),

              const SizedBox(height: 30),

              // زر تسجيل الدخول
              _buildLoginButton(),

              const SizedBox(height: 20),

              // زر التواصل معنا
              _buildContactButton(),

              const SizedBox(height: 50),

              // زر الإغلاق
              _buildCloseButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUniversityLogo() {
    return Container(
      width: 150,
      height: 150,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: UniversityColors.white,
      ),
      child: ClipOval(
        child:
            widget.logoAssetPath != null
                ? Image.asset(widget.logoAssetPath!, fit: BoxFit.cover)
                : const Icon(
                  Icons.school,
                  size: 80,
                  color: UniversityColors.primaryGreen,
                ),
      ),
    );
  }

  Widget _buildUsernameField() {
    return TextField(
      controller: _usernameController,
      decoration: const InputDecoration(
        hintText: 'اسم المستخدم',
        hintStyle: TextStyle(color: UniversityColors.textLight),
      ),
      textAlign: TextAlign.right,
    );
  }

  Widget _buildPasswordField() {
    return Row(
      children: [
        // زر إظهار/إخفاء كلمة المرور
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: UniversityColors.lightGreen,
            borderRadius: BorderRadius.circular(25),
          ),
          child: IconButton(
            icon: Icon(
              _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
              color: UniversityColors.white,
            ),
            onPressed: () {
              setState(() {
                _isPasswordVisible = !_isPasswordVisible;
              });
            },
          ),
        ),

        const SizedBox(width: 10),

        // حقل كلمة المرور
        Expanded(
          child: TextField(
            controller: _passwordController,
            obscureText: !_isPasswordVisible,
            decoration: const InputDecoration(
              hintText: 'كلمة المرور',
              hintStyle: TextStyle(color: UniversityColors.textLight),
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildDepartmentsButton() {
    return Row(
      children: [
        Container(
          width: 60,
          height: 50,
          decoration: BoxDecoration(
            color: UniversityColors.lightGreen,
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Icon(Icons.business, color: UniversityColors.white),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: InkWell(
            onTap: widget.onDepartmentsPressed,
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: UniversityColors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Center(
                child: Text(
                  'الأقسام',
                  style: TextStyle(
                    color: UniversityColors.textDark,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          if (widget.onLogin != null) {
            widget.onLogin!(_usernameController.text, _passwordController.text);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: UniversityColors.darkGreen,
        ),
        child: const Text(
          'تسجيل الدخول',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildContactButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: widget.onContactPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: UniversityColors.lightGreen,
        ),
        child: const Text(
          'تواصل معنا',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildCloseButton() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: UniversityColors.darkGreen,
        borderRadius: BorderRadius.circular(30),
      ),
      child: IconButton(
        icon: const Icon(Icons.close, color: UniversityColors.white, size: 30),
        onPressed: widget.onClosePressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
