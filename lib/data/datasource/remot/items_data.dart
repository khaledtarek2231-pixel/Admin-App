import 'dart:io';
import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class ItemsData {
  Crud crud;
  ItemsData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.itemsView, {});
    return response.fold((l) => l, (r) => r);
  }

  addData(Map data, File file) async {
    var response =
        await crud.addRequestWithImageOne(AppLink.itemsAdd, data, file);
    return response.fold((l) => l, (r) => r);
  }

  editeData(Map data, [File? file]) async {
    var response;
    if (file == null) {
      response = await crud.postdata(AppLink.itemsEdite, data);
    } else {
      response =
          await crud.addRequestWithImageOne(AppLink.itemsEdite, data, file);
    }
    return response.fold((l) => l, (r) => r);
  }

  deleteData(Map data) async {
    var response = await crud.postdata(AppLink.itemsDelete, data);
    return response.fold((l) => l, (r) => r);
  }
}
