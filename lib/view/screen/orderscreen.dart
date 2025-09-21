import 'dart:io';

import 'package:admin_app/controller/homescreen_controller.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/view/widget/custombuttomge.dart';
import 'package:admin_app/view/widget/home/custombuttonappbarhome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderscreenControllerImp());
    return GetBuilder<OrderscreenControllerImp>(
        builder: (controller) => Scaffold(
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: FloatingActionButton(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              onPressed: () {
                Get.toNamed(AppRoutes.settings);
              },
              child: const Icon(Icons.settings),
            ),
            bottomNavigationBar: const CustomButtonAppbarHome(),
            body: WillPopScope(
                child: controller.listpages.elementAt(controller.cureentpage),
                onWillPop: () {
                  Get.defaultDialog(
                    title: "Warning",
                    middleText: "would you like to exit the app.?",
                    titleStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColor.black),
                    middleTextStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColor.red),
                    cancel: CustomButtomGe(
                      onPressed: () {
                        Get.back();
                      },
                      placeOrder: "No",
                      color: AppColor.black,
                    ),
                    confirm: CustomButtomGe(
                      onPressed: () {
                        exit(0);
                      },
                      placeOrder: "Yes",
                      color: AppColor.primaryColor,
                    ),
                  );

                  return Future.value(false);
                })));
  }
}
































// Row(
//               children: [
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("Home"),
//                     ],
//                   ),
//                 ),
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("seetings"),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const Spacer(),
//             Row(
//               children: [
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("Home"),
//                     ],
//                   ),
//                 ),
//                 MaterialButton(
//                   onPressed: () {},
//                   child: const Column(
//                     children: [
//                       Icon(Icons.home),
//                       Text("seetings"),
//                     ],
//                   ),
//                 ),
//               ],
//             )