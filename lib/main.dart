import 'dart:io';
import 'package:admin_app/accesstoken.dart';
import 'package:admin_app/binding.dart';
import 'package:admin_app/core/locallization/changelocal.dart';
import 'package:admin_app/core/locallization/translation.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:admin_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  await getAccessToken();
  // await fcmconfig();
  // await requestPermitoin();
  Get.put(LocalController());
  runApp(const MyApp());
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    // إعادة تعريف التحقق من الشهادات لتجاوزها
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LocalController controller = Get.put(LocalController());
    return GetMaterialApp(
      translations: MyTransaction(),
      locale: controller.language,
      debugShowCheckedModeBanner: false,
      title: 'Ecommerce',
      theme: controller.apptheme,
      initialBinding: MyBinding(),
      getPages: routes,
    );
  }
}

// flutter create -t app mydeliveryapp_new
