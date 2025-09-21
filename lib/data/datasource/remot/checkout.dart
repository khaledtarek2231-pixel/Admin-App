import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class CheckoutOrders {
  Crud crud;
  CheckoutOrders(this.crud);

  checkout(Map data) async {
    var response = await crud.postdata(AppLink.checkoutorders, data);
    return response.fold((l) => l, (r) => r);
  }
}
