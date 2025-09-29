import 'package:admin_app/controller/orders/pendingorder_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/view/widget/orders/cardapprovalorders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderApprovalPage extends StatelessWidget {
  const OrderApprovalPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PendingOrdersController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Approval'),
      ),
      body: Container(
          // padding: const EdgeInsets.all(1),
          margin: const EdgeInsets.all(5),
          child: GetBuilder<PendingOrdersController>(
              builder: (controller) => Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: ListView.builder(
                        itemCount: controller.data.length,
                        itemBuilder: (context, index) => CardApprovalPage(
                            ordersModel: controller.data[index])),
                  ))),
    );
  }
}
