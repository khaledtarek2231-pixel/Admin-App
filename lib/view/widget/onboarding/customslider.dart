import 'package:admin_app/controller/onboarding_controller.dart';
import 'package:admin_app/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSliderOnBoarding extends GetView<OnboardingControllerImp> {
  const CustomSliderOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: controller.pageController,
        onPageChanged: (value) {
          controller.onPageChange(value);
        },
        itemCount: onboardinglist.length,
        itemBuilder: (context, i) => Column(
              children: [
                const SizedBox(
                  height: 25,
                ),
                Text(
                  onboardinglist[i].title!,
                  style: const TextStyle(
                      fontSize: 30, fontWeight: FontWeight.bold),
                  // Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(
                  height: 30,
                ),
                Image.asset(
                  onboardinglist[i].image!,
                  width: 250,
                  height: 280,
                  alignment: Alignment.bottomCenter,
                  fit: BoxFit.fill,
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    onboardinglist[i].body!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      height: 2,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ));
  }
}
