import 'dart:io';

import 'package:admin_app/core/class/crud.dart';
import 'package:admin_app/linkapi.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);

  getdata() async {
    var response = await crud.postdata(AppLink.categoriesView, {});
    return response.fold((l) => l, (r) => r);
  }

  addData(Map data, File file) async {
    var response =
        await crud.addRequestWithImageOne(AppLink.categoriesAdd, data, file);
    return response.fold((l) => l, (r) => r);
  }

  editeData(Map data, [File? file]) async {
    var response;
    if (file == null) {
      response = await crud.postdata(AppLink.categoriesEdite, data);
    } else {
      response = await crud.addRequestWithImageOne(
          AppLink.categoriesEdite, data, file);
    }
    return response.fold((l) => l, (r) => r);
  }

  deleteData(Map data) async {
    var response = await crud.postdata(AppLink.categoriesDelete, data);
    return response.fold((l) => l, (r) => r);
  }
}
