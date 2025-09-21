import 'package:admin_app/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomButtomApp extends StatelessWidget {
  final void Function()? onPressed;
  final String placeOrder;
  final bool isactev;
  const CustomButtomApp({
    super.key,
    required this.onPressed,
    required this.placeOrder,
    required this.isactev,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      color: isactev == true ? AppColor.green : AppColor.primaryColortwo,
      onPressed: onPressed,
      child: Text(
        placeOrder,
        style: TextStyle(
          color: isactev == true ? AppColor.black : AppColor.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
