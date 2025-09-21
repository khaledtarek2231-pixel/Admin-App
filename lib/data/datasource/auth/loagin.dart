import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class LoaginData {
  Crud crud;
  LoaginData(this.crud);

  loagind(String email, String password) async {
    var response = await crud.postdata(AppLink.loagin, {
      "email": email,
      "password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
