import 'dart:async';
import 'package:admin_app/core/class/statuesrequest.dart';
import 'package:admin_app/core/functions/google_maps_polyline.dart';
// import 'package:admin_app/core/functions/handlingdatacont.dart';
import 'package:admin_app/data/datasource/remot/orders/detailsorder.dart';
// import 'package:admin_app/data/model/orderdetailsmodel.dart';
import 'package:admin_app/data/model/ordersmodel.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TracingGetMyStreamLocationController extends GetxController {
  late OrdersModel ordersModel;
  StatusRequest statusRequest = StatusRequest.loading;
  Position? mycurentlo;
  CameraPosition? getposition;
  List<Marker> markers = [];
  GoogleMapController? gmc;
  // List<CartOrderDetailsModel> data = [];
  StreamSubscription<Position>? streamSubscription;
  DetailsOrdersData detailsOrdersData = DetailsOrdersData(Get.find());
  double? destanceLat;
  double? destanceLong;
  double? currentLat;
  double? currentLong;

  getMyStreamLocation() async {
    streamSubscription?.cancel();
    if (ordersModel.ordersType == 0 && ordersModel.addressId != null) {
      getposition = CameraPosition(
        target: LatLng(double.parse(ordersModel.addressLat.toString()),
            double.parse(ordersModel.addressLang.toString())),
        zoom: 13.4746,
      );
      markers.add(Marker(
          markerId: const MarkerId("distance"),
          position: LatLng(double.parse(ordersModel.addressLat.toString()),
              double.parse(ordersModel.addressLang.toString()))));

      streamSubscription =
          Geolocator.getPositionStream().listen((Position? position) {
        print(
            "============================GetMyLatitude===========================");

        print(position!.latitude);
        print(position.longitude);
        currentLat = position.latitude;
        currentLong = position.longitude;
        print(
            "============================GetMyLongitude===========================");
        if (gmc != null) {
          gmc!.animateCamera(
              CameraUpdate.newLatLng(LatLng(currentLat!, currentLong!)));
        }
        markers.removeWhere((element) => element.markerId.value == "current");

        markers.add(Marker(
          markerId: MarkerId("current"),
          position: LatLng(position.latitude, position.longitude),
          icon:
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        ));
        update();

        if (polylineSet.isEmpty) {
          getmyPolyLinePoints();
        }
      });
      // completcontroller = Completer<GoogleMapController>();

      statusRequest = StatusRequest.none;
      update();
    }
  }

//   getmylocation() async {
//     completcontroller = Completer<GoogleMapController>();

//     if (ordersModel.ordersType == 0 && ordersModel.addressId != null) {
//       getposition = CameraPosition(
//         target: LatLng(double.parse(ordersModel.addressLat.toString()),
//             double.parse(ordersModel.addressLang.toString())),
//         zoom: 13.4746,
//       );
//       markers.add(Marker(
//           markerId: const MarkerId("1"),
//           position: LatLng(double.parse(ordersModel.addressLat.toString()),
//               double.parse(ordersModel.addressLang.toString()))));
//       statusRequest = StatusRequest.none;
//       update();
//     }
//   }

//   getmydetailsOrder() async {
//     statusRequest = StatusRequest.loading;
//     var response =
//         await detailsOrdersData.detailsOrders(ordersModel.ordersId.toString());
//     print(
//         "==========================================Controller $response===========================");
//     statusRequest = await handlingdatacontroller(response);
//     if (StatusRequest.success == statusRequest) {
//       if (response['status'] == "success") {
//         List listdata = response['data'];
//         data.addAll(listdata.map(
//           (e) => CartOrderDetailsModel.fromJson(e),
//         ));
//       } else {
//         statusRequest = StatusRequest.serverfailure;
//       }
//     }
//     update();
//   }

  getmyPolyLinePoints() async {
    destanceLat = double.parse(ordersModel.addressLat.toString());
    destanceLong = double.parse(ordersModel.addressLang.toString());
    getPolyLinePoints(currentLat, currentLong, destanceLat, destanceLong);
    update();
  }

  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    // completcontroller = Completer<GoogleMapController>();
    getMyStreamLocation();
    // getmylocation();
    // getmydetailsOrder();

    super.onInit();
  }

  @override
  void onClose() {
    streamSubscription?.cancel();

    super.onClose();
  }
}
