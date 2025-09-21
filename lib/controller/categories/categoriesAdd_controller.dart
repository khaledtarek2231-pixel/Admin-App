import 'dart:io';

import 'package:admin_app/controller/categories/categoriesView_controller.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/shared/fileandimage.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/data/datasource/remot/categories_data.dart';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/data/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesAddController extends GetxController {
  CategoriesData categoriesData = CategoriesData(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController name;
  late TextEditingController namear;
  File? file;

  late StatusRequest statusRequest;
  late CategoriesModel categoriesModel;

  chooseimage() async {
    file = await fileuploadgalory();

    update();
  }

  add() async {
    if (formstate.currentState!.validate()) {
      if (file == null) {
        Get.snackbar("Info", "No image selected");
        return;
      }
      statusRequest = StatusRequest.loading;
      update();
      Map data = {
        "name": name.text,
        "namear": namear.text,
      };
      var response = await categoriesData.addData(data, file!);
      print(
          "==========================================Controller $response======khaled=====================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.offNamed(AppRoutes.categoriesView);
          CategoriesViewController controller =
              Get.put(CategoriesViewController());
          controller.getdata();
          update();
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }
  }

  @override
  void onInit() {
    name = TextEditingController();
    namear = TextEditingController();
    super.onInit();
  }
}
