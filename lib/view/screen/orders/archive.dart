import 'package:admin_app/controller/orders/archiveorders_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/view/widget/orders/cardarchiveorders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ArchiveOrders extends StatelessWidget {
  const ArchiveOrders({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ArchiveOrdersController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Archive Orders'),
      ),
      body: Container(
          // padding: const EdgeInsets.all(1),
          margin: const EdgeInsets.all(5),
          child: GetBuilder<ArchiveOrdersController>(
              builder: (controller) => Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: ListView.builder(
                        itemCount: controller.data.length,
                        itemBuilder: (context, index) => CardArchiveOrders(
                            ordersModel: controller.data[index])),
                  ))),
    );
  }
}
