import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class CartData {
  Crud crud;
  CartData(this.crud);

  addForCart(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.addcart, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

// ------------------------------------------------------------------------------

  deleteFromCart(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.deletecart, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  itemscount(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.itemscount, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  itemsprice(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.itemsprice, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

  viewCart(String usersid) async {
    var response = await crud.postdata(AppLink.cartview, {
      "usersid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }

  coupon(String couponname) async {
    var response = await crud.postdata(AppLink.coupon, {
      "couponname": couponname,
    });
    return response.fold((l) => l, (r) => r);
  }
}
