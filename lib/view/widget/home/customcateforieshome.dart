// import 'package:admin_app/controller/home_controller.dart';
// import 'package:admin_app/core/functions/transletdatabase.dart';
// import 'package:admin_app/data/model/categoriesmodel.dart';
// import 'package:admin_app/linkapi.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../data/model/itemsmodel.dart';

// class ListCategoriseHome extends GetView<HomeControllerImp> {
//   const ListCategoriseHome({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//         height: 100,
//         child: Stack(
//           children: [
//             ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 separatorBuilder: (context, index) => const SizedBox(
//                       width: 10,
//                     ),
//                 itemCount: controller.categories.length,
//                 itemBuilder: (context, index) {
//                   return Categories(
//                     itemsModel: ItemsModel.fromJson(controller.items[index]),
//                     i: index,
//                     categoriesModel:
//                         CategoriesModel.fromJson(controller.categories[index]),
//                   );
//                 }),
//           ],
//         ));
//   }
// }

// class Categories extends GetView<HomeControllerImp> {
//   final CategoriesModel categoriesModel;
//   final ItemsModel itemsModel;

//   final int? i;
//   const Categories(
//       {super.key,
//       required this.categoriesModel,
//       required this.itemsModel,
//       required this.i});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         controller.gotolistitemscatego(controller.categories, i!,
//             categoriesModel.categoriesId!.toString());
//       },
//       child: Stack(
//         children: [
//           Column(
//             children: [
//               Container(
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(20),
//                       color: Colors.red[200]),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                   ),
//                   height: 70,
//                   width: 70,
//                   child: Image.network(
//                       "${AppLink.imagescategores}/${categoriesModel.categoriesImage}")),
//               Text(
//                 "${transleatDataBase(categoriesModel.categoriesNameAr, categoriesModel.categoriesName)}",
//                 style:
//                     const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//           // if (itemsModel.itemsDiscount != 0)
//           // Positioned(
//           //   top: -20,
//           //   left: -20,
//           //   height: 70,
//           //   width: 50,
//           //   child: Image.asset(
//           //     Appimages.sale,
//           //     width: 60,
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
// }
