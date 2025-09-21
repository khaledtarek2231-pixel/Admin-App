import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class DetailsOrdersData {
  Crud crud;
  DetailsOrdersData(this.crud);

  detailsOrders(String orderid) async {
    var response =
        await crud.postdata(AppLink.adminOdetails, {"orderid": orderid});
    return response.fold((l) => l, (r) => r);
  }
}
