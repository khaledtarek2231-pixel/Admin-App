import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class VerifyCode {
  Crud crud;
  VerifyCode(this.crud);

  verifY(String email, String verifycode) async {
    var response = await crud.postdata(AppLink.verifycode, {
      "email": email,
      "verifycode": verifycode,
    });
    return response.fold((l) => l, (r) => r);
  }

  resend(String email) async {
    var response = await crud.postdata(AppLink.resend, {
      "email": email,
    });
    return response.fold((l) => l, (r) => r);
  }
}
