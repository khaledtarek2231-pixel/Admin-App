import 'package:admin_app/view/screen/orders/accepted.dart';
import 'package:admin_app/view/screen/orders/archive.dart';
import 'package:admin_app/view/screen/orders/pending.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OrderscreenController extends GetxController {
  changepages(int i);
}

class OrderscreenControllerImp extends OrderscreenController {
  int cureentpage = 0;

  List<Widget> listpages = [
    const PendingOrders(),
    const AcceptedOrders(),
    const ArchiveOrders(),
    // const NotificationPage(),
    // const OffersViewPage(),
  ];

  List pagesName = [
    {"title": "Pending", "icon": Icons.pending},
    {"title": "Accepted", "icon": Icons.done},
    {"title": "Archive", "icon": Icons.archive_outlined},
    // {"title": "Notification", "icon": Icons.notifications},
    // {"title": "Offers", "icon": Icons.favorite_border_outlined},
  ];

  @override
  changepages(int i) {
    cureentpage = i;
    update();
  }
}
// "Home", "Settings", "Profile", "Favoret"
