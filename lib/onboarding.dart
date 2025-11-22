import 'package:flutter/material.dart';
import 'package:note_app/core/const/app_colors.dart';
import 'package:note_app/core/shared/widgets/custom_text.dart';
import 'package:note_app/featuers/home/ui/screen/home_screen.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/rafiki.png',
                  height: 231,
                  width: 282,
                ),
                SizedBox(height: 55),
                CustomText(
                  'All thoughts.\nOne place.',
                  size: 48,
                  fontFamily: 'Otama',
                  weight: FontWeight.w400,
                  align: TextAlign.center,
                ),
                SizedBox(height: 20),
                CustomText(
                  'Dive right in and clear that mind of yours by writing your thoughts down.',
                  size: 16,

                  weight: FontWeight.w400,
                  align: TextAlign.center,
                  color: Colors.grey.shade700,
                ),
                SizedBox(height: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(75, 75),
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,

                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            HomeScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                      ),
                    );
                  },
                  child: Icon(Icons.arrow_forward_ios_outlined),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
