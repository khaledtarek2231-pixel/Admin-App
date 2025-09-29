import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:admin_app/data/datasource/remot/orders/pendingorders.dart';
import 'package:admin_app/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PendingOrdersController extends GetxController {
  MyServices myServices = Get.find();
  PendingOrdersData pendingOrdersData = PendingOrdersData(Get.find());
  ApproveOrdersData approveOrdersData = ApproveOrdersData(Get.find());

  List data = [];
  late StatusRequest statusRequest;
  late OrdersModel ordersModel;

  String getorderType(String val) {
    if (val == "0") {
      return "Delivery";
    } else {
      return "drive-in";
    }
  }

  String getpaymentMethod(String val) {
    if (val == "0") {
      return "Cash";
    } else {
      return "Card";
    }
  }

  String getStatus(String val) {
    if (val == "0") {
      return "Await Approval.";
    } else if (val == "1") {
      return "This Order Has Been Pereper.";
    } else if (val == "2") {
      return "This Order Ready to Picked Up.";
    } else if (val == "3") {
      return "This Order On The Way.";
    } else {
      return "Archive.";
    }
  }

  pendingO() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingOrdersData.pendingOrders();
    print(
        "=====================Pending=====================Controller $response======Pending=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List datalist = response['data'];
        data.addAll(datalist.map((e) => OrdersModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  approveorders(
    String userid,
    String orderid,
  ) async {
    data.clear();
    statusRequest = StatusRequest.success;
    update();
    await approveOrdersData.approveOrders(
      orderid,
      userid,
    );
    Get.snackbar(
      "Successfully".tr,
      "This Order has been Approved By You".tr,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColor.primaryColor,
      colorText: Colors.black,
    );
    refreshPendingOrdersData();
    update();

    update();
  }

  refreshPendingOrdersData() {
    pendingO();
  }

  @override
  void onInit() {
    pendingO();
    super.onInit();
  }
}
