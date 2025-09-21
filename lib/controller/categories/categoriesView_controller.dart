import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/data/datasource/remot/categories_data.dart';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/data/model/categoriesmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class CategoriesViewController extends GetxController {
  CategoriesData categoriesData = CategoriesData(Get.find());

  List<CategoriesModel> data = [];
  late StatusRequest statusRequest;
  CategoriesModel? categoriesModel;

  getdata() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.getdata();
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List datalist = response['data'];
        data.addAll(datalist.map((e) => CategoriesModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  // deleteCategories(int id, String oldimage) async {
  //   categoriesData.deleteData({
  //     "id": id.toString(),
  //     "oldimage": oldimage,
  //   });
  //   data.removeWhere((element) => element.categoriesId == id);
  //   update();
  // }

  deleteCategories(int id, String oldimage) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.deleteData({
      "id": id.toString(),
      "oldimage": oldimage,
    });
    "==========================================Controller $response===========================";
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.removeWhere((element) => element.categoriesId == id);

        update();

        Get.rawSnackbar(
            title: "Done",
            messageText: const Text("Category deleted successfully",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold)));
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
  }

  goback() {
    Get.offAllNamed(AppRoutes.homepage);
    return Future.value(false);
  }

  gotoEditePage(CategoriesModel categoriesModel) {
    Get.toNamed(AppRoutes.categoriesEdite,
        arguments: {"categoriesModel": categoriesModel});
  }

  @override
  void onInit() {
    getdata();
    super.onInit();
  }
}
