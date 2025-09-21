import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class HomeData {
  Crud crud;
  HomeData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.homepage, {});
    return response.fold((l) => l, (r) => r);
  }
}
