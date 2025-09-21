import 'package:admin_app/core/class/handlingdataview.dart';
import 'package:admin_app/core/functions/alertexitback.dart';
import 'package:admin_app/view/widget/auth/customauthtextform.dart';
import 'package:admin_app/view/widget/auth/custombodytext.dart';
import 'package:admin_app/view/widget/auth/custombuttonauth.dart';
import 'package:admin_app/view/widget/auth/customlogoauth.dart';
import 'package:admin_app/view/widget/auth/customtextauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/auth/loginauth_controller.dart';
import '../../../core/functions/validinput.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    return WillPopScope(
      onWillPop: () => alertExite(context),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Log In',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
        ),
        body: GetBuilder<LoginControllerImp>(
          builder: (controller) => HandlingdataRequest(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: EdgeInsets.all(15),
                child: Form(
                  key: controller.formstate,
                  child: ListView(
                    children: [
                      const CustomLogoauth(),
                      const SizedBox(
                        height: 10,
                      ),
                      const Customtextauth(text: "Welcome Back"),
                      const SizedBox(
                        height: 10,
                      ),
                      const Custombodytextauth(
                          body: "Sgin In with Your Admin Email And Password ."),
                      const SizedBox(
                        height: 20,
                      ),
                      Customtextformauth(
                        isNumber: false,
                        valid: (val) {
                          return validinput(val!, 10, 35, "email");
                        },
                        mycontroller: controller.email,
                        hintText: "Enter Your Email",
                        lable: "Email",
                        iconData: Icons.email_outlined,
                      ),
                      GetBuilder<LoginControllerImp>(
                        builder: (controller) => Customtextformauth(
                          obscureText: controller.isshowPassword,
                          ontap: () {
                            controller.showPassword();
                          },
                          isNumber: false,
                          valid: (val) {
                            return validinput(val!, 6, 25, "password");
                          },
                          mycontroller: controller.password,
                          hintText: "Enter Your Password",
                          lable: "Password",
                          iconData: Icons.lock_outline,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          controller.gotoforgetpassword();
                        },
                        child: const Text(
                          "Forget Your Password?",
                          textAlign: TextAlign.end,
                        ),
                      ),
                      CustomButtonAuth(
                        onPressed: () {
                          controller.login();
                        },
                        text: "Sign In",
                      ),
                      // CustomtextSgininOrSginup(
                      //   text: "Don't have an Account?",
                      //   textinkwell: " >> SignUp",
                      //   onTap: () {
                      //     controller.gotosginup();
                      //   },
                      // )
                    ],
                  ),
                ),
              )),
        ),
      ),
    );
  }
}
