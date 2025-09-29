import 'package:admin_app/controller/settings_controller.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/locallization/changelocal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsLogOutPage extends StatelessWidget {
  const SettingsLogOutPage({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsControllerData controller = Get.put(SettingsControllerData());
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'.tr),
      ),
      body: Container(
        // padding: const EdgeInsets.only(top: 10),
        child: ListView(
          children: [
            // Stack(
            //   alignment: Alignment.center,
            //   clipBehavior: Clip.none,
            //   children: [
            //     Container(
            //       height: Get.width / 2,
            //       color: AppColor.redtwo,
            //     ),
            //     Positioned(
            //         top: Get.width / 2.8,
            //         child: Container(
            //           decoration: BoxDecoration(
            //               color: Colors.white,
            //               borderRadius: BorderRadius.circular(100)),
            //           child: const Padding(
            //             padding: EdgeInsets.all(10),
            //             child: CircleAvatar(
            //               radius: 55,
            //               foregroundImage: AssetImage(Appimages.authlogo3),
            //             ),
            //           ),
            //         )),
            //   ],
            // ),
            const SizedBox(
              height: 60,
            ),
            Card(
              elevation: 30.4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      onTap: () {
                        Get.toNamed(AppRoutes.approvalOrdersPage);
                      },
                      title: Text(
                        "Order Approval".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.pending_outlined),
                    ),
                    ListTile(
                      onTap: () {
                        Get.toNamed(AppRoutes.pendingorders);
                      },
                      title: Text(
                        "Pending Orders".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.pending_outlined),
                    ),
                    ListTile(
                      onTap: () {
                        Get.toNamed(AppRoutes.acceptedorders);
                      },
                      title: Text(
                        "Accepted Orders".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: Icon(Icons.ads_click_sharp),
                    ),
                    ListTile(
                      onTap: () {
                        Get.toNamed(AppRoutes.archiveorders);
                      },
                      title: Text(
                        "Archive Orders".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.archive_outlined),
                    ),
                    // ListTile(
                    //   onTap: () {
                    //     Get.toNamed(AppRoutes.viewaddress);
                    //   },
                    //   title: Text(
                    //     "Address".tr,
                    //     style: const TextStyle(
                    //         color: Colors.black,
                    //         fontSize: 16,
                    //         fontWeight: FontWeight.bold),
                    //   ),
                    //   trailing: const Icon(Icons.location_on_outlined),
                    // ),

                    ListTile(
                      onTap: () {
                        launchUrl(Uri.parse("tel:<+971566195063>"));
                      },
                      title: Text(
                        "Contact Us".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.phone_callback_outlined),
                    ),
                    ListTile(
                      onTap: () {
                        controller.logOut();
                      },
                      title: Text(
                        "Logout".tr,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      trailing: const Icon(Icons.logout_outlined),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Card(
              elevation: 30.4,
              child: Column(
                children: [
                  Text(
                    "Change Language".tr,
                    style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        fontFamily: "snas",
                        color: AppColor.primaryColortwo),
                  ),
                  GetBuilder<LocalController>(
                    builder: (controller) => ListTile(
                      title: controller.language.languageCode == "ar"
                          ? const Text(
                              "العربية",
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "snas",
                                  color: AppColor.red),
                            )
                          : const Text(
                              "العربية",
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "snas",
                                  color: AppColor.black),
                            ),
                      trailing: controller.language.languageCode == "ar"
                          ? const Icon(
                              Icons.check,
                              color: Colors.green,
                              size: 30,
                            )
                          : const Icon(
                              Icons.language,
                              size: 30,
                            ),
                      onTap: () {
                        if (controller.language.languageCode == "ar") {
                          Get.snackbar(
                            "Notice".tr,
                            "You are already in Arabic".tr,
                            snackPosition: SnackPosition.TOP,
                          );
                        } else {
                          controller.changelang("ar");
                          Get.offAllNamed(AppRoutes.homepage);
                        }
                      },
                    ),
                  ),
                  GetBuilder<LocalController>(
                    builder: (controller) => ListTile(
                      title: controller.language.languageCode == "en"
                          ? const Text(
                              "English",
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "snas",
                                  color: AppColor.red),
                            )
                          : const Text(
                              "English",
                              style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "snas",
                                  color: AppColor.black),
                            ),
                      trailing: controller.language.languageCode == "en"
                          ? const Icon(
                              Icons.check,
                              color: Colors.green,
                              size: 30,
                            )
                          : const Icon(
                              Icons.language,
                              size: 30,
                            ),
                      onTap: () {
                        if (controller.language.languageCode == "en") {
                          Get.snackbar(
                            "Notice".tr,
                            "You are already in English".tr,
                            snackPosition: SnackPosition.TOP,
                          );
                        } else {
                          controller.changelang("en");
                          Get.offAllNamed(AppRoutes.homepage);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
