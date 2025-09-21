import 'package:admin_app/controller/homescreen_controller.dart';
import 'package:admin_app/view/widget/home/custombuttonappbarhome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderscreenControllerImp());
    return GetBuilder<OrderscreenControllerImp>(
        builder: (controller) => Scaffold(
              // floatingActionButtonLocation:
              //     FloatingActionButtonLocation.centerDocked,
              // floatingActionButton: FloatingActionButton(
              //   backgroundColor: Colors.white,
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(30),
              //   ),
              //   onPressed: () {
              //     Get.toNamed(AppRoutes.settings);
              //   },
              //   child: const Icon(Icons.settings),
              // ),
              bottomNavigationBar: const CustomButtonAppbarHome(),
              body: controller.listpages.elementAt(controller.cureentpage),
            ));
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