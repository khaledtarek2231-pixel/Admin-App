import 'package:admin_app/controller/auth/verifycodesginup_controller.dart';
import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/constant/appcolor.dart';
import 'package:admin_app/view/widget/auth/custombodytext.dart';
import 'package:admin_app/view/widget/auth/customtextauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class VerifycodeSginUp extends StatelessWidget {
  const VerifycodeSginUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerifycodeSginupControllerImp());
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Verification Code',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<VerifycodeSginupControllerImp>(
            builder: (controller) => HandlingdataRequest(
                  statusRequest: controller.statusRequest,
                  widget: Container(
                      padding: EdgeInsets.all(15),
                      child: Form(
                        key: controller.formstate,
                        child: ListView(
                          children: [
                            const SizedBox(
                              height: 44,
                            ),
                            const Customtextauth(text: "Check Your Code"),
                            const SizedBox(
                              height: 22,
                            ),
                            Custombodytextauth(
                                body:
                                    "Please Enter Your Digit Code That Has Sent To ${controller.email}"),
                            const SizedBox(
                              height: 34,
                            ),
                            OtpTextField(
                              borderWidth: 05.00,
                              borderRadius: BorderRadius.circular(20),
                              fieldWidth: 50.00,
                              numberOfFields: 5,
                              borderColor: Colors.blue,
                              //set to true to show as box or false to show as dash
                              showFieldAsBox: true,
                              //runs when a code is typed in
                              onCodeChanged: (String code) {
                                //handle validation or checks here
                              },
                              //runs when every textfield is filled
                              onSubmit: (String verificationCode) {
                                controller.gotosuccesssginup(verificationCode);
                              }, // end onSubmit
                            ),
                            const SizedBox(
                              height: 70,
                            ),
                            Center(
                              child: InkWell(
                                onTap: () {
                                  controller.resend();
                                },
                                child: const Text(
                                  "Resend Verifycode",
                                  style: TextStyle(
                                      color: AppColor.colorapp,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                ),
                              ),
                            )
                          ],
                        ),
                      )),
                )));
  }
}
