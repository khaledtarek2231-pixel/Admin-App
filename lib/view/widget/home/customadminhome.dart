import 'package:flutter/material.dart';

class CustomAdminHomeCard extends StatelessWidget {
  final String url;
  final String text;
  final void Function()? ontap;

  const CustomAdminHomeCard(
      {super.key, required this.url, required this.text, required this.ontap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Card(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(
            url,
            width: 100,
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: "snas",
            ),
          ),
        ]),
      ),
    );
  }
}
