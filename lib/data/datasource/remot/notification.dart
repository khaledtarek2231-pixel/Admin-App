import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class NotificationData {
  Crud crud;
  NotificationData(this.crud);

  getdata(String userid) async {
    var response =
        await crud.postdata(AppLink.notification, {"userid": userid});
    return response.fold((l) => l, (r) => r);
  }
}
