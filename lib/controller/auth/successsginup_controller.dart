import 'package:admin_app/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class SuccessSginUpcontroller extends GetxController {
  gotologin();
}

class SuccessSginUpControllerImp extends SuccessSginUpcontroller {
  @override
  gotologin() {
    Get.offAllNamed(AppRoutes.login);
  }
}
