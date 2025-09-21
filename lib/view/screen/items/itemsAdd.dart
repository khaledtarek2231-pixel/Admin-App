import 'package:admin_app/controller/items/itemsAdd_controller.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/functions/validinput.dart';
import 'package:admin_app/core/shared/customdropDwonSearch.dart';
import 'package:admin_app/view/widget/cart/custom_buttom_app.dart';
import 'package:admin_app/view/widget/general/customtextformfild.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widget/general/custombuttonge.dart';

class ItemsAdd extends StatelessWidget {
  const ItemsAdd({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsAddController());
    return Scaffold(
        appBar: AppBar(
          title: const Text('Add Items'),
        ),
        body: GetBuilder<ItemsAddController>(
          builder: (controller) => Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 40),
            child: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    CustomFormFild(
                        hintText: "Enter Your item Name",
                        lable: "Item Name",
                        iconData: Icons.add,
                        mycontroller: controller.name,
                        valid: (val) {
                          return validinput(val!, 3, 50, "");
                        },
                        isNumber: false),
                    SizedBox(
                      height: 8,
                    ),
                    CustomFormFild(
                        hintText: "Enter Your Item Name (Arabic)",
                        lable: "Item Name (Arabic)",
                        iconData: Icons.category_outlined,
                        mycontroller: controller.namear,
                        valid: (val) {
                          return validinput(val!, 3, 50, "");
                        },
                        isNumber: false),
                    CustomFormFild(
                        hintText: "Enter Your Item desc Name",
                        lable: "Item desc  ",
                        iconData: Icons.description_outlined,
                        mycontroller: controller.desc,
                        valid: (val) {
                          return validinput(val!, 3, 100, "");
                        },
                        isNumber: false),
                    CustomFormFild(
                        hintText: "Enter Your descAr Name (Arabic)",
                        lable: "Item descAr  (Arabic)",
                        iconData: Icons.description_outlined,
                        mycontroller: controller.descar,
                        valid: (val) {
                          return validinput(val!, 3, 100, "");
                        },
                        isNumber: false),
                    CustomFormFild(
                        hintText: "Enter Your Item itemscount",
                        lable: "Item Count",
                        iconData: Icons.countertops_outlined,
                        mycontroller: controller.itemscount,
                        valid: (val) {
                          return validinput(val!, 1, 10, "");
                        },
                        isNumber: true),
                    // CustomFormFild(
                    //     hintText: "Enter Your Number Item Active",
                    //     lable: "Item Number Active ",
                    //     iconData: Icons.local_activity_outlined,
                    //     mycontroller: controller.active,
                    //     valid: (val) {
                    //       return validinput(val!, 1, 10, "");
                    //     },
                    //     isNumber: true),
                    CustomFormFild(
                        hintText: "Enter Your Item Price",
                        lable: "Price Item",
                        iconData: Icons.price_change_outlined,
                        mycontroller: controller.price,
                        valid: (val) {
                          return validinput(val!, 1, 10, "");
                        },
                        isNumber: true),
                    CustomFormFild(
                        hintText: "Enter Your Item Discount",
                        lable: "Item Discount",
                        iconData: Icons.discount_outlined,
                        mycontroller: controller.discount,
                        valid: (val) {
                          // return validinput(val!, 1, 10, "");
                        },
                        isNumber: true),
                    // CustomFormFild(
                    //     hintText: "Enter Your Items Category",
                    //     lable: "Item Category",
                    //     iconData: Icons.category_outlined,
                    //     mycontroller: controller.itemscat,
                    //     valid: (val) {
                    //       return validinput(val!, 1, 10, "");
                    //     },
                    //     isNumber: true),
                    CustomDropDwonList(
                      title: "Choose Your Category",
                      dropdwonName: controller.dropDwonCateName,
                      dropdwonId: controller.dropDwonCateId,
                      selecdata: controller.listdataCate,
                      onCange: (id) {
                        controller.update();
                      },
                    ),
                    SizedBox(
                      height: 6,
                    ),
                    Text(
                      "    Category ID : (${controller.dropDwonCateId.text})",
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: "sans",
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    CustomButtomApp(
                        isactev: controller.file != null ? true : false,
                        onPressed: () {
                          controller.showbS();
                        },
                        placeOrder: controller.file != null
                            ? "Your Have Been Pic Your Image"
                            : "Pic Your Image"),
                    if (controller.file != null)
                      Card(
                          margin: EdgeInsets.all(10),
                          child: Image.file(controller.file!)),
                    SizedBox(
                      height: 15,
                    ),
                    CustomButtomAApp(
                        onPressed: () {
                          controller.add();
                        },
                        placeOrder: "Upload"),
                  ],
                )),
          ),
        ));
  }
}
