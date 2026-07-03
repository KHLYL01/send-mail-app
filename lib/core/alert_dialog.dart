import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

alertDialog({
  String title = 'Warning',
  String middleText = 'Do you really want to logout?',
  VoidCallback? onPressed,
  Widget? content,
}) {
  return Get.defaultDialog(
    title: title,
    middleText: middleText,
    content: content,
    titleStyle: Theme.of(Get.context!).textTheme.headline1!.copyWith(
          fontSize: 24,
        ),
    middleTextStyle: Theme.of(Get.context!).textTheme.headline1!.copyWith(
          fontSize: 16,
        ),
    backgroundColor: Theme.of(Get.context!).scaffoldBackgroundColor,
    actions: [
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
        ),
        onPressed: () {
          Get.back();
        },
        child: const Text(
          'cancel',
        ),
      ),
      const SizedBox(width: 16),
      ElevatedButton(
        onPressed: onPressed ??
            () {
              exit(0);
            },
        child: const Text(
          'logout',
        ),
      ),
    ],
  );
}
