import 'package:admin_app/controller/orders/detials_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/core/constant/routes.dart';
import 'package:admin_app/view/widget/general/custombutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DetailsPendingOrders extends StatelessWidget {
  const DetailsPendingOrders({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersDetailsPending());
    return Scaffold(
        appBar: AppBar(
          title: const Text('Orders Details'),
        ),
        body: GetBuilder<OrdersDetailsPending>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                    child: ListView(
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 20,
                            ),
                            child: Table(
                              children: [
                                const TableRow(children: [
                                  Text(
                                    "Item",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  ),
                                  Text(
                                    "QYT",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  ),
                                  Text(
                                    "Price",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColor),
                                  )
                                ]),
                                ...List.generate(
                                    controller.data.length,
                                    (index) => TableRow(children: [
                                          Text(
                                            "${controller.data[index].itemsName}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "${controller.data[index].countitems}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "${controller.data[index].totalitemsprice}\$",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )
                                        ]))
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10, bottom: 10),
                            child: Column(
                              children: [
                                if (controller.ordersModel.ordersPrice! >
                                    controller.ordersModel.orderTotalprice!)
                                  Text(
                                    " Total Price befor discount : ${controller.ordersModel.ordersPrice}\$",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      decorationThickness: 3.43,
                                      decorationColor: AppColor.red,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.black,
                                    ),
                                  ),
                                if (controller
                                        .ordersModel.ordersDeliveryprice ==
                                    10)
                                  const Text(
                                    "already incloud Delivery Price + 10\$",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.black),
                                  ),
                                Text(
                                  " Total Price : ${controller.ordersModel.orderTotalprice}\$",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.redtwo),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        controller.ordersModel.ordersType == 0 &&
                                controller.ordersModel.addressId != null
                            ? Column(
                                children: [
                                  const Text(
                                    "Address",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primaryColortwo),
                                  ),
                                  Card(
                                      child: ListTile(
                                    title: Text(
                                      "${controller.ordersModel.addressName}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(
                                      "${controller.ordersModel.addressStreet}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    trailing: Text(
                                      "${controller.ordersModel.addressCity}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Your Cureent Location",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20.3,
                                      color: AppColor.primaryColor,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      height: 350,
                                      child: Card(
                                        margin: const EdgeInsets.all(2),
                                        child: GoogleMap(
                                          markers: controller.markers.toSet(),
                                          mapType: MapType.normal,
                                          initialCameraPosition:
                                              controller.getposition!,
                                          onMapCreated: (GoogleMapController
                                              ccontroller) {
                                            controller.completcontroller
                                                ?.complete(ccontroller);
                                          },
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            : const Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 160),
                                child: Text(
                                  "You Have Deleted You Address",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25.3,
                                    color: AppColor.primaryColor,
                                  ),
                                ),
                              ),
                        if (controller.ordersModel.ordersType == 0 &&
                            controller.ordersModel.orderStatus == 3)
                          CustomButton(
                              text: "Go To Navigation",
                              onPressed: () {
                                Get.toNamed(AppRoutes.tracinglocation,
                                    arguments: {
                                      "ordersmodel": controller.ordersModel,
                                    });
                              })
                      ],
                    ),
                  ),
                )));
  }
}
