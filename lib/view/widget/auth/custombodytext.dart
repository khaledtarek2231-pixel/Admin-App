import 'package:flutter/material.dart';

class Custombodytextauth extends StatelessWidget {
  final String body;
  const Custombodytextauth({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: Text(
        body,
        style: Theme.of(context).textTheme.bodyLarge,
        textAlign: TextAlign.center,
      ),
    );
  }
}
