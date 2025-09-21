import 'dart:io';
import 'package:admin_app/controller/items/itemsView_controller.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/core/shared/fileandimage.dart';
import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/data/datasource/remot/categories_data.dart';
import 'package:admin_app/data/datasource/remot/items_data.dart';
import 'package:admin_app/data/model/categoriesmodel.dart';
import 'package:admin_app/data/model/itemsmodel.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemsAddController extends GetxController {
  ItemsData itemsData = ItemsData(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController namear;
  late TextEditingController desc;
  late TextEditingController descar;
  late TextEditingController itemscount;
  late TextEditingController price;
  late TextEditingController discount;
  late TextEditingController dropDwonCateName;
  late TextEditingController dropDwonCateId;

  List<SelectedListItem> listdataCate = [];

  File? file;

  late StatusRequest statusRequest;
  late ItemsModel itemsModel;
  late CategoriesModel categoriesModel;

  showbS() async {
    file = await showBottomSheetRe(imageuploadcamera, fileuploadgalory);
    update();
  }

  chooseimageFromCamera() async {
    file = await imageuploadcamera();
    update();
  }

  chooseimagefromGallery() async {
    file = await fileuploadgalory(false);

    update();
  }

  add() async {
    if (formstate.currentState!.validate()) {
      if (file == null) {
        Get.snackbar("Info", "No image selected");
        return;
      }
      statusRequest = StatusRequest.loading;
      update();
      Map data = {
        "name": name.text,
        "namear": namear.text,
        "desc": desc.text,
        "descar": descar.text,
        "itemscount": itemscount.text,
        "price": price.text,
        "discount": discount.text,
        "itemscat": dropDwonCateId.text,
      };
      var response = await itemsData.addData(data, file!);
      print(
          "==========================================Controller $response======khaled=====================");
      statusRequest = await handlingdatacontroller(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          Get.offNamed(AppRoutes.itemsView);
          ItemsViewController controller = Get.put(ItemsViewController());
          controller.getdata();
          update();
        } else {
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }
  }

  getAllDataCate() async {
    statusRequest = StatusRequest.loading;
    update();
    CategoriesData categoriesData = CategoriesData(Get.find());
    var response = await categoriesData.getdata();

    print(
        "==========================================Controller $response======khaled=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List<CategoriesModel> data = [];
        List listdata = response['data'];
        data.addAll(listdata.map((e) => CategoriesModel.fromJson(e)));
        for (var i = 0; i < data.length; i++) {
          update();
          listdataCate.add(SelectedListItem(
              name: data[i].categoriesName.toString(),
              value: data[i].categoriesId.toString()));
        }
        update();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    name = TextEditingController();
    namear = TextEditingController();
    desc = TextEditingController();
    descar = TextEditingController();
    itemscount = TextEditingController();
    // active = TextEditingController();
    price = TextEditingController();
    discount = TextEditingController();
    dropDwonCateName = TextEditingController();
    dropDwonCateId = TextEditingController();
    getAllDataCate();
    super.onInit();
  }
}
