import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class PendingOrdersData {
  Crud crud;
  PendingOrdersData(this.crud);

  pendingOrders() async {
    var response = await crud.postdata(AppLink.adminOviewpennding, {});
    return response.fold((l) => l, (r) => r);
  }
}

class ApproveOrdersData {
  Crud crud;
  ApproveOrdersData(this.crud);

  approveOrders(
    String orderid,
    String userid,
  ) async {
    var response = await crud.postdata(AppLink.adminOapprove, {
      "orderid": orderid,
      "userid": userid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
