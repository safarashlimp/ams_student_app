import 'package:ams_student_app/common/constants/app_colors.dart';
import 'package:ams_student_app/common/widget/custom_text_field.dart';
import 'package:ams_student_app/feature/home/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColor.secondaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: 45,
              height: 30,
              child: Image.asset('assets/images/novox_logo.png'),
            ),
            SizedBox(width: 5),
            Text(
              'Novox',
              style: TextStyle(
                color: AppColor.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 27, vertical: 8),
          child: Column(
            children: [
              SizedBox(
                width: 336.w,
                height: 336.h,
                child: Image.asset('assets/images/Rectangle.png'),
              ),

              CustomTextField(
                controller: emailController,
                label: 'Email Address',
                hintIcon: Icon(Icons.mail_outline_rounded, size: 20),
                hintTexts: 'Enter your email ID',
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: passwordController,
                label: 'Password',
                hintIcon: Icon(Icons.lock, size: 20),
                hintTexts: 'Enter your password',
                visibleIcon: IconButton(
                  icon: Icon(
                    _isObscure ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure; // 👈 toggle
                    });
                  },
                ),
              ),

              SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 350.w,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll<Color?>(
                      AppColor.primaryColor,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColor.white,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.login, color: AppColor.white),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 60.h),
              Text(
                'POWERED BY',
                style: TextStyle(
                  color: AppColor.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 18,
                    height: 12,
                    child: Image.asset('assets/images/novox_logo.png'),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Novox Edtech',
                    style: TextStyle(
                      color: AppColor.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
