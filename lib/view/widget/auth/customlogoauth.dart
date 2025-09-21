import 'package:admin_app/core/constant/imagesassets.dart';
import 'package:flutter/material.dart';

class CustomLogoauth extends StatelessWidget {
  const CustomLogoauth({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      child: Center(
        child: ClipOval(
          child: Image.asset(
            Appimages.authlogoadmin1,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
