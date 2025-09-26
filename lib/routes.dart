import 'package:admin_app/core/middelwaer/middelwaer.dart';
import 'package:admin_app/view/notification.dart';
import 'package:admin_app/view/screen/categories/categoriesAdd.dart';
import 'package:admin_app/view/screen/categories/categoriesEdite.dart';
import 'package:admin_app/view/screen/categories/categoriesView.dart';
import 'package:admin_app/view/screen/home.dart';
import 'package:admin_app/view/screen/homescreen.dart';
import 'package:admin_app/view/screen/items/itemsAdd.dart';
import 'package:admin_app/view/screen/items/itemsEdite.dart';
import 'package:admin_app/view/screen/items/itemsView.dart';
import 'package:admin_app/view/screen/settingslogout.dart';
import 'package:admin_app/view/screen/onboarding.dart';
import 'package:admin_app/view/screen/orders/archive.dart';
import 'package:admin_app/view/screen/forgetpasswordpage/forgetpassword.dart';
import 'package:admin_app/view/screen/auth/login.dart';
import 'package:admin_app/view/screen/forgetpasswordpage/resetpassword.dart';
import 'package:admin_app/view/screen/forgetpasswordpage/successreserpassword.dart';
import 'package:admin_app/view/screen/auth/successsginup.dart';
import 'package:admin_app/view/screen/forgetpasswordpage/verifycode.dart';
import 'package:admin_app/view/screen/auth/verifycodesginup.dart';
import 'package:admin_app/view/screen/language.dart';
import 'package:admin_app/view/screen/orders/details.dart';
import 'package:admin_app/view/screen/orders/pending.dart';
import 'package:admin_app/view/screen/orders/tracinglocationstream.dart';
import 'package:admin_app/view/screen/users.dart';
import 'package:get/get.dart';
import 'core/constant/routes.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(
      name: "/", page: () => const MyLanguage(), middlewares: [MyMiddelwaer()]),
  // GetPage(name: "/", page: () => const TestDataview()),

  GetPage(name: AppRoutes.login, page: () => const Login()),

  // GetPage(name: AppRoutes.sginup, page: () => const SginUp()),
  GetPage(name: AppRoutes.successsgin, page: () => const SuccessSginup()),
  GetPage(name: AppRoutes.forGetPassword, page: () => const Forgetpassword()),
  GetPage(name: AppRoutes.verifycode, page: () => const Verifycode()),
  GetPage(
      name: AppRoutes.verifycodesginup, page: () => const VerifycodeSginUp()),
  GetPage(name: AppRoutes.resetpassword, page: () => const ResetPassword()),

  GetPage(
      name: AppRoutes.successresetpassword,
      page: () => const SuccessResetPassword()),
  // GetPage(name: AppRoutes.onboarding, page: () => const OnBoarding()),
  GetPage(name: AppRoutes.homepage, page: () => const HomePage()),
  // GetPage(name: AppRoutes.settings, page: () => const SettingsPage()),
  // GetPage(name: AppRoutes.homescreen, page: () => const HomeScreen()),

  GetPage(name: AppRoutes.pendingorders, page: () => const PendingOrders()),
  GetPage(name: AppRoutes.archiveorders, page: () => const ArchiveOrders()),
  GetPage(
      name: AppRoutes.detailsorder, page: () => const DetailsPendingOrders()),
  GetPage(name: AppRoutes.categoriesView, page: () => const CategoriesView()),
  GetPage(name: AppRoutes.categoriesAdd, page: () => const CategoriesAdd()),
  GetPage(name: AppRoutes.categoriesEdite, page: () => const CategoriesEdite()),

  GetPage(name: AppRoutes.itemsView, page: () => const ItemsView()),
  GetPage(name: AppRoutes.itemsAdd, page: () => const ItemsAdd()),
  GetPage(name: AppRoutes.itemsEdite, page: () => const ItemsEdite()),
  GetPage(
      name: AppRoutes.pendingOrdersadmin, page: () => const PendingOrders()),
  GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
  GetPage(
      name: AppRoutes.tracinglocation,
      page: () => const TracingOrderToGetLocation()),
  GetPage(name: AppRoutes.users, page: () => const UsersPage()),
  GetPage(name: AppRoutes.notifications, page: () => const NotificationPage()),
  GetPage(
      name: AppRoutes.settingsLogOutPage,
      page: () => const SettingsLogOutPage()),
];
