import 'package:flutter/material.dart';

class CustomtextSgininOrSginup extends StatelessWidget {
  final String text;
  final String textinkwell;
  final void Function() onTap;

  const CustomtextSgininOrSginup(
      {super.key,
      required this.text,
      required this.textinkwell,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            textinkwell,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 18),
          ),
        )
      ],
    );
  }
}
