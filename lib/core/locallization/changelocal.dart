import 'package:admin_app/core/constant/apptheme.dart';
import 'package:admin_app/core/functions/fcmconfig.dart';
import 'package:admin_app/core/servies/servies.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class LocalController extends GetxController {
  late final MyServices myServices = Get.find();

  // ✅ عيّن قيمة افتراضية لتفادي LateInitializationError
  Locale language = const Locale('en');
  ThemeData apptheme = themeEnglish;

  bool _isRequestingNotificationPermission = false;

  void changelang(String codelang) {
    Locale locale = Locale(codelang);
    myServices.sharedPreferences.setString("lang", codelang);
    apptheme = codelang == "ar" ? themeArbic : themeEnglish;
    Get.changeTheme(apptheme);
    Get.updateLocale(locale);
    language = locale;
  }

  Future<void> requestNotificationPermission() async {
    if (_isRequestingNotificationPermission) return;

    _isRequestingNotificationPermission = true;
    try {
      await FirebaseMessaging.instance.requestPermission();
    } catch (e) {
      print("🔴 Notification Permission Error: $e");
    } finally {
      _isRequestingNotificationPermission = false;
    }
  }

  Future<void> getPermissionForLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar("الموقع غير مفعل", "يرجى تفعيل خدمة الموقع من الإعدادات");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar("تم رفض الإذن", "لن يتمكن التطبيق من تحديد موقعك");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar(
          "رفض دائم", "لن يمكننا طلب الإذن مجددًا، فعّله يدويًا من الإعدادات");
    }
  }

  @override
  void onInit() async {
    await requestNotificationPermission();
    await fcmconfig();
    await getPermissionForLocation();

    // ✅ التهيئة المضمونة للغة والتصميم
    final sharedPrefLang = myServices.sharedPreferences.getString("lang");

    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
      apptheme = themeArbic;
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
      apptheme = themeEnglish;
    } else {
      final deviceLocale = Get.deviceLocale;
      language = (deviceLocale != null && deviceLocale.languageCode.isNotEmpty)
          ? Locale(deviceLocale.languageCode)
          : const Locale("en");
    }

    super.onInit();
  }
}
