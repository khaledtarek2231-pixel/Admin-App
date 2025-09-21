import 'package:flutter/material.dart';

class Customtexttitle extends StatelessWidget {
  final String texttitle;
  const Customtexttitle({super.key, required this.texttitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 20, bottom: 15),
      child: Text(
        texttitle,
        style: const TextStyle(
            color: Colors.red, fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}
