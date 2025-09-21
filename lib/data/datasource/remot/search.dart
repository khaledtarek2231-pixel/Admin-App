import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class SearchItemsData {
  Crud crud;
  SearchItemsData(this.crud);

  getdata(String search) async {
    var response = await crud.postdata(AppLink.search, {
      "search": search,
    });
    return response.fold((l) => l, (r) => r);
  }
}
