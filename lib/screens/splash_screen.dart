import 'package:expense_tracker/controllers/splash_controller.dart';
import 'package:expense_tracker/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (context) {
        return Scaffold(
          body: SafeArea(
            child: Container(
              width: Get.width,
              height: Get.height,
              color: darkblue,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/logo.png", width: 150, height: 150),
                  const SizedBox(height: 100.0),
                  Text(
                    'MySpend',
                    style: GoogleFonts.cookie(
                      color: Colors.white,
                      fontSize: 72.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'Manage your daily\nexpenses easily',
                    style: regular.copyWith(
                      color: lightgray,
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
