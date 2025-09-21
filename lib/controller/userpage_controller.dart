import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/class/statuesrequest.dart';

import 'package:admin_app/data/datasource/remot/users.dart';
import 'package:admin_app/data/model/usersmodel.dart';

import 'package:get/get.dart';

class UsersPageController extends GetxController {
  UsersDeta usersDeta = UsersDeta(Get.find());

  List<UserModel> data = [];
  late StatusRequest statusRequest;
  UserModel? userModel;
  getdata() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await usersDeta.getdatausers();
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List datalist = response['data'];
        data = datalist.map((e) => UserModel.fromJson(e)).toList();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  goback() {
    Get.offAllNamed(AppRoutes.homepage);
    return Future.value(false);
  }

  @override
  void onInit() {
    getdata();
    if (Get.arguments != null && Get.arguments["userModel"] != null) {
      userModel = Get.arguments["userModel"];
    }
    super.onInit();
  }
}
