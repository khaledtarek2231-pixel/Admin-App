import 'package:admin_app/controller/onboarding_controller.dart';
import 'package:admin_app/view/widget/onboarding/custombutton.dart';
import 'package:admin_app/view/widget/onboarding/customdot.dart';
import 'package:admin_app/view/widget/onboarding/customslider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingControllerImp());
    return Scaffold(
        appBar: AppBar(),
        body: const SafeArea(
            child: Column(children: [
          Expanded(flex: 2, child: CustomSliderOnBoarding()),
          Expanded(
              flex: 1,
              child: Column(
                children: [
                  CustomDotOnBoarding(),
                  Spacer(
                    flex: 2,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  CustomButtonOnBoarding(),
                ],
              ))
        ])));
  }
}
