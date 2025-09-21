import 'package:admin_app/controller/auth/successsginup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessSginup extends StatelessWidget {
  const SuccessSginup({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSginUpControllerImp controller =
        Get.put(SuccessSginUpControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Success SginUp',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge),
      ),
      body: Container(
        padding:
            const EdgeInsets.only(right: 20, left: 20, bottom: 20, top: 150),
        child: Column(
          children: [
            const Text(
              "Press The IconButton To Login",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Center(
              child: IconButton(
                  onPressed: () {
                    controller.gotologin();
                  },
                  icon: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                    size: 200,
                  )),
            ),
            const Text(
              "Welcome You Sgin Up Has been Successfuly ",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
