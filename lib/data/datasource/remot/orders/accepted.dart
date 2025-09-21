import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class AcceptedOrdersData {
  Crud crud;
  AcceptedOrdersData(this.crud);

  acceptedOrders() async {
    var response = await crud.postdata(AppLink.adminOviewaccapted, {});
    return response.fold((l) => l, (r) => r);
  }

  doneOrders(String orderid, String userid, String orderstype) async {
    var response = await crud.postdata(AppLink.adminOprepaer,
        {"orderid": orderid, "userid": userid, "orderstype": orderstype});
    return response.fold((l) => l, (r) => r);
  }
}
