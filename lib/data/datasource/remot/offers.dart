import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class OffersData {
  Crud crud;
  OffersData(this.crud);

  getOffersdata() async {
    var response = await crud.postdata(AppLink.offers, {});
    return response.fold((l) => l, (r) => r);
  }
}
