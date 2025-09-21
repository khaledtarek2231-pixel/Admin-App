import 'package:admin_app/controller/onboarding_controller.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomButtonOnBoarding extends GetView<OnboardingControllerImp> {
  const CustomButtonOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 160),
      height: 40,
      child: MaterialButton(
        padding: EdgeInsets.symmetric(horizontal: 100, vertical: 0),
        textColor: Colors.white,
        color: AppColor.primaryColor,
        child: const Text(
          "Continue",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        onPressed: () {
          controller.netx();
        },
      ),
    );
  }
}
