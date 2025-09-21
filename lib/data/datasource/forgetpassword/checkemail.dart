import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class CheckEmail {
  Crud crud;
  CheckEmail(this.crud);

  postdata(String email) async {
    var response = await crud.postdata(AppLink.checkEmail, {
      "email": email,
    });
    return response.fold((l) => l, (r) => r);
  }
}
