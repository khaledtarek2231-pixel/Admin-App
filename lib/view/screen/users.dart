import 'package:admin_app/controller/userpage_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    UsersPageController controller = Get.put(UsersPageController());

    return Scaffold(
        appBar: AppBar(
          title: const Text('Users Details'),
        ),
        body: GetBuilder<UsersPageController>(builder: (_) {
          if (controller.data.isEmpty) {
            return Handlingdataview(
                statusRequest: controller.statusRequest,
                widget: Center(
                  child: Text("No Users Found"),
                ));
          }
          return ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context, index) {
                final users = controller.data[index];
                return Container(
                  height: 320,
                  padding: EdgeInsets.only(top: 20, right: 5, bottom: 10),
                  child: Card(
                      child: Container(
                    margin: EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "- Users Details -",
                              style: TextStyle(
                                  fontSize: 25,
                                  fontFamily: "sans",
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.red),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              "  User ID :  ${users.usersId}",
                              style: TextStyle(
                                  fontSize: 25,
                                  fontFamily: "sans",
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.black),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Divider(
                          color: AppColor.primaryColor,
                          height: 10,
                          thickness: 1.5,
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "- User Name : ${users.usersName}",
                          style: TextStyle(
                              fontSize: 20,
                              fontFamily: "sans",
                              fontWeight: FontWeight.bold,
                              color: AppColor.grey),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Divider(),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "- Phone Number : ${users.usersPhone}",
                          style: TextStyle(
                              fontSize: 20,
                              fontFamily: "sans",
                              fontWeight: FontWeight.bold,
                              color: AppColor.grey),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Divider(),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "- User Email : ${users.usersEmail}",
                          style: TextStyle(
                              fontSize: 20,
                              fontFamily: "sans",
                              fontWeight: FontWeight.bold,
                              color: AppColor.grey),
                        ),
                        SizedBox(
                          height: 5,
                        )
                      ],
                    ),
                  )),
                );
              });
        }));
  }
}
