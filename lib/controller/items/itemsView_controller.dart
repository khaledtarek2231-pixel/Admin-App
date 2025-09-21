import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/data/datasource/remot/items_data.dart';
import 'package:admin_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsViewController extends GetxController {
  ItemsData itemsData = ItemsData(Get.find());

  List<ItemsModel> data = [];
  late StatusRequest statusRequest;
  ItemsModel? itemsModel;

  getdata() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await itemsData.getdata();
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List datalist = response['data'];
        data.addAll(datalist.map((e) => ItemsModel.fromJson(e)));
        update();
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
    var response = await itemsData.deleteData({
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
            messageText: const Text("Items deleted successfully",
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

  gotoEditePage(ItemsModel itemsModel) {
    Get.toNamed(AppRoutes.itemsEdite, arguments: {"itemsModel": itemsModel});
  }

  @override
  void onInit() {
    getdata();
    super.onInit();
  }
}
