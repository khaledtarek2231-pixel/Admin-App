import 'package:admin_app/controller/items/itemsView_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsView extends StatelessWidget {
  const ItemsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    ItemsViewController controller = Get.put(ItemsViewController());
    return WillPopScope(
        child: Scaffold(
            appBar: AppBar(
              title: const Text('ItemsView'),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Get.toNamed(AppRoutes.itemsAdd);
              },
              child: Icon(Icons.add),
            ),
            body: GetBuilder<ItemsViewController>(
                builder: (controller) => Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: ListView.builder(
                            itemCount: controller.data.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onLongPress: () {
                                  Get.defaultDialog(
                                      title: "Hello Dear",
                                      middleText:
                                          "- Would You Like To Delete This items ?",
                                      titleStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                      middleTextStyle: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20),
                                      actions: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          spacing: 40,
                                          children: [
                                            Container(
                                              padding: EdgeInsets.all(2),
                                              width: 100,
                                              height: 40,
                                              child: MaterialButton(
                                                color: AppColor.primaryColortwo,
                                                textColor: Colors.white,
                                                onPressed: () {
                                                  Get.back();
                                                },
                                                child: const Text(
                                                  "No",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 20),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: EdgeInsets.all(2),
                                              width: 100,
                                              height: 40,
                                              child: MaterialButton(
                                                color: Colors.green,
                                                textColor: Colors.white,
                                                onPressed: () {
                                                  controller.deleteCategories(
                                                      controller
                                                          .data[index].itemsId!,
                                                      controller.data[index]
                                                          .itemsImage!);
                                                  Get.back();
                                                },
                                                child: const Text(
                                                  "Yes",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 20),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                      ]);
                                },
                                child: Card(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                                flex: 2,
                                                child: Container(
                                                  padding: EdgeInsets.only(
                                                      top: 10,
                                                      bottom: 10,
                                                      left: 10),
                                                  child: Image.network(
                                                    height: 100,
                                                    "${AppLink.imagesitems}/${controller.data[index].itemsImage}",
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: const [
                                                          Icon(
                                                              Icons
                                                                  .broken_image,
                                                              size: 50,
                                                              color:
                                                                  Colors.grey),
                                                          Text(
                                                              "Image not available",
                                                              style: TextStyle(
                                                                  fontSize:
                                                                      12)),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                )),
                                            SizedBox(
                                              width: 40,
                                            ),
                                            Expanded(
                                                flex: 5,
                                                child: ListTile(
                                                    subtitle: Text(
                                                      controller.data[index]
                                                          .categoriesName
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: AppColor.black,
                                                          fontSize: 14,
                                                          fontFamily: "sans",
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    title: Text(
                                                      controller
                                                          .data[index].itemsName
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: AppColor.black,
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    trailing: IconButton(
                                                        onPressed: () {
                                                          controller
                                                              .gotoEditePage(
                                                                  controller
                                                                          .data[
                                                                      index]);
                                                        },
                                                        icon:
                                                            Icon(Icons.edit)))),
                                          ],
                                        ),
                                      ]),
                                ),
                              );
                            }))))),
        onWillPop: () {
          return controller.goback();
        });
  }
}
