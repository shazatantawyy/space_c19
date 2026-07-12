import 'package:flutter/material.dart';
import 'package:space/core/colors/app_colors.dart';
import 'package:space/core/images/app_images.dart';
import 'package:space/screens/home_screen.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = "loginScreen";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        alignment: Alignment.centerRight,
        children: [
          Positioned(
            width: 740,
            height: 746,
            top: 33,
            left: -398,
            child: Image.asset(
              AppImages.loginImagePath,
              fit: BoxFit.cover,
              alignment: .centerRight,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                  "Explore\nThe\nUniverse ",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                color: AppColors.white
                ,),
              ),
            ),
          )
        ],
      ),
      bottomNavigationBar:  Padding(
          padding: const EdgeInsets.all(16),
          child: InkWell(
            onTap: (){
              Navigator.pushNamed(context, HomeScreen.routeName);
            },
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(29),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: const [
                  Text(
                    "Explore",
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Spacer(),

                  Icon(
                    Icons.arrow_forward,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          )
      )
    );
  }
}
