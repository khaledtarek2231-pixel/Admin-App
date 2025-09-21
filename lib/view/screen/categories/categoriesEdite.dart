import 'package:admin_app/controller/categories/CategoriesEdite_controller.dart';
import 'package:admin_app/core/functions/validinput.dart';
import 'package:admin_app/view/widget/cart/custom_buttom_app.dart';
import 'package:admin_app/view/widget/general/customtextformfild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/general/custombuttonge.dart';

class CategoriesEdite extends StatelessWidget {
  const CategoriesEdite({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CategoriesEditeController());
    return Scaffold(
        appBar: AppBar(
          title: const Text('Edite Categories'),
        ),
        body: GetBuilder<CategoriesEditeController>(
          builder: (controller) => Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 40),
            child: Form(
                key: controller.formstate,
                child: ListView(
                  children: [
                    CustomFormFild(
                        hintText: "Enter Your Category Name",
                        lable: "Category Name",
                        iconData: Icons.add,
                        mycontroller: controller.name,
                        valid: (val) {
                          return validinput(val!, 2, 25, "");
                        },
                        isNumber: false),
                    SizedBox(
                      height: 8,
                    ),
                    CustomFormFild(
                        hintText: "Enter Your Category Name (Arabic)",
                        lable: "Category Name (Arabic)",
                        iconData: Icons.category_outlined,
                        mycontroller: controller.namear,
                        valid: (val) {
                          return validinput(val!, 2, 25, "");
                        },
                        isNumber: false),
                    SizedBox(
                      height: 15,
                    ),
                    CustomButtomApp(
                        isactev: controller.file != null ? true : false,
                        onPressed: () {
                          controller.chooseimage();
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
                          controller.edite();
                        },
                        placeOrder: "Save"),
                  ],
                )),
          ),
        ));
  }
}
