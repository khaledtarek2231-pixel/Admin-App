import 'package:admin_app/controller/orders/acceptedorder_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/view/widget/orders/cardacceptedorders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AcceptedOrders extends StatelessWidget {
  const AcceptedOrders({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AcceptedOrdersController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accepted Orders'),
      ),
      body: Container(
          margin: const EdgeInsets.all(5),
          child: GetBuilder<AcceptedOrdersController>(
              builder: (controller) => Handlingdataview(
                    statusRequest: controller.statusRequest,
                    widget: ListView.builder(
                        itemCount: controller.data.length,
                        itemBuilder: (context, index) => CardAcceptedOrder(
                            ordersModel: controller.data[index])),
                  ))),
    );
  }
}
