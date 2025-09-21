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

class CategoriesEditeController extends GetxController {
  CategoriesData categoriesData = CategoriesData(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController name;
  late TextEditingController namear;
  File? file;

  late StatusRequest statusRequest;
  late CategoriesModel categoriesModel;

  edite() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      Map data = {
        "id": categoriesModel.categoriesId.toString(),
        "name": name.text,
        "namear": namear.text,
        "oldimage": categoriesModel.categoriesImage,
      };
      var response = await categoriesData.editeData(data, file);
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

  chooseimage() async {
    file = await fileuploadgalory();

    update();
  }

  @override
  void onInit() {
    categoriesModel = Get.arguments['categoriesModel'];
    name = TextEditingController();
    namear = TextEditingController();
    name.text = categoriesModel.categoriesName!;
    namear.text = categoriesModel.categoriesNameAr!;
    super.onInit();
  }
}
