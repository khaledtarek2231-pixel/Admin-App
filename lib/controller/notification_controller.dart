import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:admin_app/data/datasource/remot/notification.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  late StatusRequest statusRequest;
  NotificationData notificationData = NotificationData(Get.find());
  List data = [];
  MyServices myServices = Get.find();

  getAllNotification() async {
    // data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await notificationData.getdata(
      myServices.sharedPreferences.getString("id")!,
    );
    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.serverfailure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getAllNotification();
    super.onInit();
  }
}
