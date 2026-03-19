import 'package:ams_student_app/common/constants/app_colors.dart';
import 'package:ams_student_app/common/widget/custom_app_suffix_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondaryColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.secondaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 50.h,
              width: 50.w,
              child: Image.asset('assets/images/images 2.png'),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hey Alex 👋',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColor.white,
                  ),
                ),
                Text(
                  'Ready for your mission?',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.grey2,
                  ),
                ),
              ],
            ),
            Spacer(),
            CustomAppSuffixIcon(
              imageswant: Image.asset(
                'assets/images/Vector1.png',
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: 316.w,
                height: 351.h,
                decoration: BoxDecoration(
                  color: Color(0xff0C1532),
                  border: Border.all(width: 10, color: AppColor.grey2),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Container(
                      height: 40.h,
                      width: 190.w,

                      decoration: BoxDecoration(
                        color: Color(0xff3A486F),
                        border: Border.all(width: 2, color: Color(0xff26375D)),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 24.w,
                            height: 24.h,
                            child: Image.asset('assets/images/Vector2.png'),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Todays Mission',
                            style: TextStyle(color: AppColor.white),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 9),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Container(
                height: 142.h,
                width: 338.w,

                decoration: BoxDecoration(
                  color: AppColor.grey,
                  border: Border.all(width: 2, color: AppColor.grey2),
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColor.grey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_work), label: 'home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'leader board',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
        ],
      ),
    );
  }
}
