import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class TestData {
  Crud crud;
  TestData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.test, {});
    return response.fold((l) => l, (r) => r);
  }
}
