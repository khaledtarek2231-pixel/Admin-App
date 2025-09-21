// import 'package:mydeliveryapp/controller/auth/sginupauth_controller.dart';
// import 'package:mydeliveryapp/core/class/handlingdataview.dart';
// import 'package:mydeliveryapp/core/functions/alertexitback.dart';
// import 'package:mydeliveryapp/core/functions/validinput.dart';
// import 'package:mydeliveryapp/view/widget/auth/customauthtextform.dart';
// import 'package:mydeliveryapp/view/widget/auth/custombodytext.dart';
// import 'package:mydeliveryapp/view/widget/auth/custombuttonauth.dart';
// import 'package:mydeliveryapp/view/widget/auth/customtextauth.dart';
// import 'package:mydeliveryapp/view/widget/auth/customtextsgininorsignup.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SginUp extends StatelessWidget {
//   const SginUp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Get.put(SignUpControllerImp());
//     return WillPopScope(
//       onWillPop: () => alertExite(context),
//       child: Scaffold(
//           appBar: AppBar(
//             centerTitle: true,
//             title: Text('Sign Up',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.headlineLarge),
//           ),
//           body: GetBuilder<SignUpControllerImp>(
//               builder: (controller) => HandlingdataRequest(
//                     statusRequest: controller.statusRequest,
//                     widget: Container(
//                         padding: const EdgeInsets.all(15),
//                         child: Form(
//                           key: controller.formstate,
//                           child: ListView(
//                             children: [
//                               const SizedBox(
//                                 height: 20,
//                               ),
//                               const Customtextauth(text: "Welcome Back"),
//                               const SizedBox(
//                                 height: 20,
//                               ),
//                               const Custombodytextauth(
//                                   body:
//                                       "Sgin Up with Your Email And Your Password Or Contune With Your Social Media."),
//                               const SizedBox(
//                                 height: 30,
//                               ),
//                               Customtextformauth(
//                                 isNumber: false,
//                                 valid: (val) {
//                                   return validinput(val!, 4, 15, "username");
//                                 },
//                                 mycontroller: controller.username,
//                                 hintText: "Enter Your Username",
//                                 lable: "Username",
//                                 iconData: Icons.person_2_outlined,
//                               ),
//                               Customtextformauth(
//                                 isNumber: false,
//                                 valid: (val) {
//                                   return validinput(val!, 10, 35, "email");
//                                 },
//                                 mycontroller: controller.email,
//                                 hintText: "Enter Your Email",
//                                 lable: "Email",
//                                 iconData: Icons.email_outlined,
//                               ),
//                               Customtextformauth(
//                                 isNumber: true,
//                                 valid: (val) {
//                                   return validinput(val!, 8, 12, "phone");
//                                 },
//                                 mycontroller: controller.phone,
//                                 hintText: "Enter Your Phone",
//                                 lable: "Phone",
//                                 iconData: Icons.phone_android_outlined,
//                               ),
//                               GetBuilder<SignUpControllerImp>(
//                                 builder: (controller) => Customtextformauth(
//                                   obscureText: controller.isshowpassword,
//                                   ontap: () {
//                                     controller.showPassword();
//                                   },
//                                   isNumber: false,
//                                   valid: (val) {
//                                     return validinput(val!, 6, 25, "password");
//                                   },
//                                   mycontroller: controller.password,
//                                   hintText: "Enter Your Password",
//                                   lable: "Password",
//                                   iconData: Icons.lock_outline,
//                                 ),
//                               ),
//                               CustomButtonAuth(
//                                 onPressed: () {
//                                   controller.signIn();
//                                 },
//                                 text: "Sign In",
//                               ),
//                               CustomtextSgininOrSginup(
//                                 text: "Have an Account?",
//                                 textinkwell: " >> Sign In",
//                                 onTap: () {
//                                   controller.gotologin();
//                                 },
//                               )
//                             ],
//                           ),
//                         )),
//                   ))),
//     );
//   }
// }
