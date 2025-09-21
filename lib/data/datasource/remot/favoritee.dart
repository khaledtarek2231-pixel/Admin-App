import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class FavoriteData {
  Crud crud;
  FavoriteData(this.crud);

  addFavoritee(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.addfav, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }

// ------------------------------------------------------------------------------

  removeFavoritee(String usersid, String itemsid) async {
    var response = await crud.postdata(AppLink.removefav, {
      "usersid": usersid,
      "itemsid": itemsid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
