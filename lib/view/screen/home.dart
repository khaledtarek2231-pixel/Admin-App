import 'package:admin_app/core/constant/imagesassets.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/data/model/usersmodel.dart';
import 'package:admin_app/view/widget/home/customadminhome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    UserModel? userModel;

    return Scaffold(
      // backgroundColor: const Color.fromARGB(242, 255, 255, 255),
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 180,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10),
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              children: [
                CustomAdminHomeCard(
                    url: Appimages.avtar,
                    text: "users",
                    ontap: () {
                      Get.toNamed(AppRoutes.users,
                          arguments: {"userModel": userModel});
                    }),
                CustomAdminHomeCard(
                    url: Appimages.cati,
                    text: "Categories",
                    ontap: () {
                      Get.toNamed(AppRoutes.categoriesView);
                    }),
                CustomAdminHomeCard(
                    url: Appimages.prod,
                    text: "Items",
                    ontap: () {
                      Get.toNamed(AppRoutes.itemsView);
                    }),
                CustomAdminHomeCard(
                    url: Appimages.orders,
                    text: "Orders",
                    ontap: () {
                      Get.toNamed(AppRoutes.homeScreen);
                    }),
                CustomAdminHomeCard(
                    url: Appimages.noti, text: "Notifications", ontap: () {}),
                CustomAdminHomeCard(
                    url: Appimages.settings,
                    text: "Settings",
                    ontap: () {
                      Get.toNamed(AppRoutes.settingsLogOutPage);
                    }),
              ],
            )
          ],
        ),
      ),
    );
  }
}
