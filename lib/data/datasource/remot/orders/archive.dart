import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class ArchiveOrdersData {
  Crud crud;
  ArchiveOrdersData(this.crud);

  archiveOrders() async {
    var response = await crud.postdata(AppLink.adminarchive, {});
    return response.fold((l) => l, (r) => r);
  }
}

class RatingOrdersData {
  Crud crud;
  RatingOrdersData(this.crud);

  ratingOrders(String orderid, String note, double rate) async {
    var response = await crud.postdata(AppLink.rateOrders,
        {"orderid": orderid, "note": note, "rate": rate.toString()});
    return response.fold((l) => l, (r) => r);
  }
}
