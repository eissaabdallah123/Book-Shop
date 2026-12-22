import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:library_app/providers/library_provider.dart';
import 'package:library_app/screens/admin_page.dart';
import 'package:library_app/screens/create_account_page.dart';
import 'package:library_app/screens/user_page.dart';
import 'package:library_app/services/auth_service.dart';
import 'package:library_app/core/app_colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginUser() async {
    String phone = _phoneController.text.trim();
    String password = _passwordController.text;

    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please Enter your phone number and passworrd"),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    String? role = await AuthService().login(phone, password);
    setState(() => _isLoading = false);

    if (!mounted) return;

    if (role == 'admin') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AdminPage()),
      );
    } else if (role == 'user') {
      context.read<LibraryProvider>().setUserData(
        name: 'Eissa Abdallah',
        avatar: null,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const UserPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid phone number or password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: Stack(
        children: [
          _BackgroundDecoration(color: AppColors.primaryColor),
          SafeArea(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  _LoginHeader(
                    darkColor: AppColors.darkTextColor,
                    bodyColor: AppColors.bodyTextColor,
                  ),
                  const SizedBox(height: 48),
                  _LoginFromFields(
                    primaryColor: AppColors.primaryColor,
                    darkColor: AppColors.darkTextColor,
                    bodyColor: AppColors.bodyTextColor,
                    borderColor: AppColors.borderColor,
                    isPasswordVisible: _isPasswordVisible,
                    phoneController: _phoneController,
                    passwordController: _passwordController,
                    onTogglePassword: () {
                      setState(() => _isPasswordVisible = !_isPasswordVisible);
                    },
                  ),
                  const SizedBox(height: 48),

                  _LoginButton(
                    btnColor: AppColors.darkTextColor,
                    isLoading: _isLoading, // <-- مررنا حالة التحميل
                    onPressed: _loginUser,
                  ),
                  const SizedBox(height: 10),
                  _FooterSection(
                    primaryColor: AppColors.primaryColor,
                    bodyColor: AppColors.bodyTextColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//widget box shape circle
class _BackgroundDecoration extends StatelessWidget {
  final Color color;
  const _BackgroundDecoration({required this.color});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -80,
          child: _blob(280, color.withValues(alpha: 0.08)),
        ),
        Positioned(
          bottom: -80,
          right: -60,
          child: _blob(280, color.withValues(alpha: 0.08)),
        ),
      ],
    );
  }

  Widget _blob(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

// login header
class _LoginHeader extends StatelessWidget {
  final Color darkColor, bodyColor;
  const _LoginHeader({required this.darkColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 70),
        Text(
          'Welcome ',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: darkColor,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          'Enter your credentials to access your acount',
          style: TextStyle(fontSize: 16, color: bodyColor, height: 1.5),
        ),
      ],
    );
  }
}

class _LoginFromFields extends StatelessWidget {
  final Color primaryColor, darkColor, bodyColor, borderColor;
  final bool isPasswordVisible;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final VoidCallback onTogglePassword;
  const _LoginFromFields({
    required this.primaryColor,
    required this.darkColor,
    required this.bodyColor,
    required this.borderColor,
    required this.isPasswordVisible,
    required this.phoneController,
    required this.passwordController,
    required this.onTogglePassword,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _lable("Phone number"),
        _inputFiled(
          Icons.phone_android_rounded,
          "Enter your phone number",
          controller: phoneController,
        ),
        const SizedBox(height: 24),
        _lable("Password"),
        _inputFiled(
          Icons.lock_open_rounded,
          "Enter your password",
          controller: passwordController,
          isPassword: true,
          suffix: IconButton(
            onPressed: onTogglePassword,
            icon: Icon(
              isPasswordVisible
                  ? Icons.visibility_rounded
                  : Icons.visibility_off_rounded,
              size: 20,
              color: bodyColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _lable(String text) => Padding(
    padding: const EdgeInsetsGeometry.only(bottom: 10, left: 4),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: bodyColor.withValues(alpha: 0.8),
        letterSpacing: 1.2,
      ),
    ),
  );
  Widget _inputFiled(
    IconData icon,
    String hint, {
    required TextEditingController controller,
    bool isPassword = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: darkColor.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !isPasswordVisible,
        style: TextStyle(color: darkColor, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: bodyColor.withValues(alpha: 0.4),
            fontSize: 15,
          ),
          prefixIcon: Icon(icon, color: primaryColor, size: 22),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}

//login button
class _LoginButton extends StatelessWidget {
  final Color btnColor;
  final bool isLoading;
  final VoidCallback onPressed;

  const _LoginButton({
    required this.btnColor,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
          elevation: 0,
        ),
        //هون بيسال اذا عم نتصل بالسيرفر فبيتعطل الزر
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text(
                "Sign In",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
      ),
    );
  }
}

class _FooterSection extends StatelessWidget {
  final Color primaryColor, bodyColor;
  const _FooterSection({required this.primaryColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("New here?", style: TextStyle(color: bodyColor)),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CreateAccountPage(),
              ),
            );
          },
          child: Text(
            "Create an Account",
            style: TextStyle(color: primaryColor, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}
