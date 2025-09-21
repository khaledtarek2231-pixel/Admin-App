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

class ItemsEditeController extends GetxController {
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
  String? active;

  File? file;

  late StatusRequest statusRequest;
  late ItemsModel itemsModel;

  changeStatusReq(val) {
    active = val;
    update();
  }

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

  editeitems() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      Map data = {
        "id": itemsModel.itemsId.toString(),
        "name": name.text,
        "namear": namear.text,
        "desc": desc.text,
        "descar": descar.text,
        "itemscount": itemscount.text,
        "price": price.text,
        "active": active.toString(),
        "discount": discount.text,
        "itemscat": dropDwonCateId.text.isNotEmpty
            ? dropDwonCateId.text
            : itemsModel.categoriesId.toString(),
        "oldimage": itemsModel.itemsImage,
      };
      var response = await itemsData.editeData(data, file);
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

  getallItems() async {
    statusRequest = StatusRequest.loading;
    update();
    CategoriesData categoriesData = CategoriesData(Get.find());
    var response = await categoriesData.getdata();
    print(
        "==========================================Controller $response======Ahmed=====================");
    statusRequest = await handlingdatacontroller(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        List<CategoriesModel> data = [];
        List datalist = response['data'];
        data.addAll(datalist.map((e) => CategoriesModel.fromJson(e)));
        for (var i = 0; i < data.length; i++) {
          listdataCate.add(SelectedListItem(
              name: data[i].categoriesName!,
              value: data[i].categoriesId.toString()));
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  chooseimage() async {
    file = await fileuploadgalory();

    update();
  }

  @override
  void onInit() {
    getallItems();
    itemsModel = Get.arguments['itemsModel'];
    name = TextEditingController();
    namear = TextEditingController();
    desc = TextEditingController();
    descar = TextEditingController();
    itemscount = TextEditingController();
    price = TextEditingController();
    discount = TextEditingController();
    dropDwonCateId = TextEditingController();
    dropDwonCateName = TextEditingController();

    active = itemsModel.itemsActive.toString();
    name.text = itemsModel.itemsName!;
    namear.text = itemsModel.itemsNameAr!;
    desc.text = itemsModel.itemsDesc!;
    descar.text = itemsModel.itemsDescAr!;
    itemscount.text = itemsModel.itemsCount.toString();
    price.text = itemsModel.itemsPrice.toString();
    discount.text = itemsModel.itemsDiscount.toString();
    dropDwonCateName.text = itemsModel.categoriesName.toString();

    super.onInit();
  }
}
