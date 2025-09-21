import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class UsersDeta {
  Crud crud;
  UsersDeta(this.crud);

  getdatausers() async {
    var response = await crud.postdata(AppLink.users, {});
    return response.fold((l) => l, (r) => r);
  }
}
