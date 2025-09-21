import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/functions/checkinternet.dart';
import 'package:admin_app/core/functions/fcmconfig.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:admin_app/data/datasource/auth/loagin.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  login();
  gotosginup();
  gotoforgetpassword();
}

class LoginControllerImp extends LoginController {
  MyServices myServices = Get.find();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email;
  late TextEditingController password;
  late bool isshowPassword = true;
  StatusRequest statusRequest = StatusRequest.none;
  LoaginData loaginData = LoaginData(Get.find());

  var res;

  checknetwork() async {
    res = await checkInternet();
    print(res);
  }

  showPassword() {
    isshowPassword = isshowPassword == true ? false : true;
    update();
  }

  @override
  login() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await loaginData.loagind(email.text, password.text);
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          if (response['data']['admin_approve'] == 1) {
            try {
              // محاولة تخزين القيم فقط إذا لم تكن null

              if (response['data']['admin_id'] != null) {
                myServices.sharedPreferences
                    .setString("id", response['data']['admin_id'].toString());
              } else {
                print("ID is null");
              }
              if (response['data']['admin_name'] != null) {
                myServices.sharedPreferences
                    .setString("username", response['data']['admin_name']);
              } else {
                print("Username is null");
              }
              if (response['data']['admin_email'] != null) {
                myServices.sharedPreferences
                    .setString("email", response['data']['admin_email']);
              } else {
                print("Email is null");
              }
              if (response['data']['admin_phone'] != null) {
                myServices.sharedPreferences
                    .setString("phone", response['data']['admin_phone']);
              } else {
                print("Phone is null");
              }

              // تخزين القيمة الثابتة

              myServices.sharedPreferences.setString("step", "2");

              // الانتقال إلى الصفحة الرئيسية
              await requestPermitoin();
              await fcmconfig();
              String admin = myServices.sharedPreferences.getString("id")!;
              await FirebaseMessaging.instance.subscribeToTopic("admin");
              await FirebaseMessaging.instance.subscribeToTopic("users$admin");

              Get.toNamed(AppRoutes.homepage);
              update();
            } catch (e) {
              // التعامل مع أي خطأ يحدث أثناء التخزين
              print("Error while saving data to SharedPreferences: $e");

              // عرض رسالة تنبيه للمستخدم
              Get.defaultDialog(
                  title: "Error",
                  middleText:
                      "An error occurred while saving your data. Please try again.");
            }
          } else {
            Get.toNamed(AppRoutes.verifycodesginup,
                arguments: {"email": email.text});
          }
        } else {
          Get.defaultDialog(
              title: "Error",
              middleText:
                  "There was an issue with the response from the server.");
        }
      }

      update();
    }
  }

  myrequestpermissons() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('User granted provisional permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  gettoken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("==========================MyToke========================");
    print(token);
  }

  @override
  gotosginup() {
    Get.offNamed(AppRoutes.sginup);
  }

  @override
  void onInit() {
    // requestPermitoin();
    // fcmconfig();

    checknetwork();
    myrequestpermissons();
    gettoken();
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  gotoforgetpassword() {
    Get.toNamed(AppRoutes.forGetPassword);
  }
}
