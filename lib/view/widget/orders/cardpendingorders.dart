import 'package:admin_app/controller/orders/pendingorder_controller.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

class CardPendingOrder extends GetView<PendingOrdersController> {
  final OrdersModel ordersModel;
  const CardPendingOrder({super.key, required this.ordersModel});

  @override
  Widget build(BuildContext context) {
    Get.put(PendingOrdersController());

    return Card(
      child: Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4.5,
          children: [
            Row(
              children: [
                Text(
                  "Order Number : ${ordersModel.ordersId} ",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  Jiffy.parse(ordersModel.ordersDatetime!).fromNow(),
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColor.red),
                ),
              ],
            ),
            const Divider(),
            Text(
              "Order Address : ${ordersModel.ordersAddress}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Order Tyep : ${controller.getorderType(ordersModel.ordersType.toString())}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Order PaymentMethod : ${controller.getpaymentMethod(ordersModel.ordersPaymentmethod.toString())}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Order Price :  ${ordersModel.ordersPrice} ",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Order DeliveryPrice : ${ordersModel.ordersDeliveryprice}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Order Status : ${controller.getStatus(ordersModel.orderStatus.toString())} ",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 5,
            ),
            const Divider(
              color: AppColor.black,
            ),
            Row(
              children: [
                Text(
                  "Total Price : ${ordersModel.orderTotalprice}",
                  style: const TextStyle(
                      color: AppColor.red,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Column(
                  children: [
                    // ordersModel.addressId != null
                    //     ?
                    Column(
                      children: [
                        MaterialButton(
                          minWidth: 120,
                          color: AppColor.primaryColor,
                          textColor: AppColor.white,
                          onPressed: () {
                            Get.toNamed(AppRoutes.detailsorder, arguments: {
                              "ordersmodel": ordersModel,
                            });
                          },
                          child: const Text(
                            "Details",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        // if (ordersModel.orderStatus == 0)
                        //   MaterialButton(
                        //     minWidth: 120,
                        //     color: AppColor.green,
                        //     textColor: AppColor.black,
                        //     onPressed: () {
                        //       controller.approveorders(
                        //           ordersModel.ordersUserid.toString(),
                        //           ordersModel.ordersId.toString());
                        //     },
                        //     child: const Text(
                        //       "Approve",
                        //       style: TextStyle(
                        //           fontSize: 22, fontWeight: FontWeight.bold),
                        //     ),
                        //   ),
                      ],
                    ),
                    // if (ordersModel.orderStatus == 0)
                    //   MaterialButton(
                    //       color: AppColor.primaryColor,
                    //       textColor: AppColor.white,
                    //       onPressed: () {},
                    //       child: const Row(
                    //         children: [
                    //           Text(
                    //             "Delete ",
                    //             style: TextStyle(
                    //                 color: AppColor.white,
                    //                 fontSize: 20,
                    //                 fontWeight: FontWeight.bold),
                    //           ),
                    //           Icon(
                    //             Icons.delete_outline_rounded,
                    //             color: AppColor.white,
                    //           )
                    //         ],
                    //       )),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
