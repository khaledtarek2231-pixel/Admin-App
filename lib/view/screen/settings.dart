// import 'package:admin_app/controller/settings_controller.dart';
// import 'package:admin_app/core/constant/appcolor.dart';
// import 'package:admin_app/core/constant/imagesassets.dart';
// import 'package:admin_app/core/constant/routes.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';

// class SettingsPage extends StatelessWidget {
//   const SettingsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     SettingsControllerData controller = Get.put(SettingsControllerData());
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Settings'),
//       ),
//       body: Container(
//         padding: const EdgeInsets.only(top: 10),
//         child: ListView(
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               clipBehavior: Clip.none,
//               children: [
//                 Container(
//                   height: Get.width / 2,
//                   color: AppColor.primaryColortwo,
//                 ),
//                 Positioned(
//                     top: Get.width / 2.8,
//                     child: Container(
//                       decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(100)),
//                       child: const Padding(
//                         padding: EdgeInsets.all(10),
//                         child: CircleAvatar(
//                           radius: 55,
//                           foregroundImage: AssetImage(Appimages.avtar),
//                         ),
//                       ),
//                     )),
//               ],
//             ),
//             const SizedBox(
//               height: 100,
//             ),
//             Card(
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 5),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     ListTile(
//                       title: const Text(
//                         "Disable Notifications",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: Switch(
//                         activeTrackColor: AppColor.primaryColortwo,
//                         value: true,
//                         onChanged: (value) {},
//                       ),
//                     ),
//                     ListTile(
//                       onTap: () {
//                         Get.toNamed(AppRoutes.pendingorders);
//                       },
//                       title: const Text(
//                         "Pending Orders",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.pending_outlined),
//                     ),
//                     ListTile(
//                       onTap: () {
//                         Get.toNamed(AppRoutes.archiveorders);
//                       },
//                       title: const Text(
//                         "Archive Orders",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.archive_outlined),
//                     ),
//                     ListTile(
//                       onTap: () {
//                         Get.toNamed(AppRoutes.viewaddress);
//                       },
//                       title: const Text(
//                         "Address",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.location_on_outlined),
//                     ),
//                     ListTile(
//                       onTap: () {},
//                       title: const Text(
//                         "About Us",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.data_object_outlined),
//                     ),
//                     ListTile(
//                       onTap: () {
//                         launchUrl(Uri.parse("tel:<+971566195063>"));
//                       },
//                       title: const Text(
//                         "Contact Us",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.phone_callback_outlined),
//                     ),
//                     ListTile(
//                       onTap: () {
//                         controller.logOut();
//                       },
//                       title: const Text(
//                         "Logout",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold),
//                       ),
//                       trailing: const Icon(Icons.logout_outlined),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
