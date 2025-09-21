import 'package:admin_app/controller/orders/getMyCurLocationSte_Controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/functions/google_maps_polyline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TracingOrderToGetLocation extends StatelessWidget {
  const TracingOrderToGetLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TracingGetMyStreamLocationController());
    return Scaffold(
        appBar: AppBar(
          title: const Text('Orders Tracing'),
        ),
        body: GetBuilder<TracingGetMyStreamLocationController>(
            builder: (controller) => Handlingdataview(
                  statusRequest: controller.statusRequest,
                  widget: Column(
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          child: Card(
                            margin: const EdgeInsets.all(2),
                            child: GoogleMap(
                              polylines: polylineSet,
                              markers: controller.markers.toSet(),
                              mapType: MapType.normal,
                              initialCameraPosition: controller.getposition!,
                              onMapCreated:
                                  (GoogleMapController googlemapcontroller) {
                                controller.gmc = googlemapcontroller;
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )));
  }
}
