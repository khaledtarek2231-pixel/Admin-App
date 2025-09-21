import 'package:admin_app/core/constant/appcolor.dart';
import 'package:flutter/material.dart';

class CustomLineCart extends StatelessWidget {
  final String text;
  const CustomLineCart({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: 370,
      decoration: BoxDecoration(
          color: AppColor.primaryColortwo,
          borderRadius: BorderRadius.circular(10)),
      child: Text(
        text,
        style: const TextStyle(
            fontFamily: "sans",
            color: AppColor.white,
            fontSize: 16,
            fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }
}
