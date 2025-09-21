import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class SettingsControllerData extends GetxController {
  MyServices myServices = Get.find();
  logOut() {
    String userid = myServices.sharedPreferences.getString("id")!;
    FirebaseMessaging.instance.unsubscribeFromTopic("users");
    FirebaseMessaging.instance.unsubscribeFromTopic("users$userid");
    myServices.sharedPreferences.clear();
    Get.offAllNamed(AppRoutes.login);
  }
}
