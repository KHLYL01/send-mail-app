import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled5/core/color.dart';
import 'package:untitled5/core/services.dart';
import 'package:untitled5/view/HomePage.dart';

// backgroundMessageHandler(SmsMessage message) async {
//   //Handle background message
//   await initialServices();
//   log('on Background');
//   controller.sender(message.address!);
//   controller.textReceive(message.body!);
//
//   if (controller.sender.value == controller.userSender1.value ||
//       controller.sender.value == controller.userSender2.value) {
//     controller.sendMailFromGmail();
//   } else {
//     log('ignore message');
//   }
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      defaultTransition: Transition.fade,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.style1secondary1),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
