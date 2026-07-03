import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:untitled5/core/widget_extension.dart';
import '../controller/home_controller.dart';
import '../core/color.dart';

import 'widget/widget.dart';

class AddReceiver extends GetView<HomeController> {
  const AddReceiver({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        Get.back();
        return controller.clearController();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add Receiver'),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Get.back();
              controller.clearController();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            controller.increaseCodesCount();
          },
          backgroundColor: AppColor.style1secondary1,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        body: Obx(
          () => Form(
            key: controller.formState,
            child: ListView(
              children: [
                const SizedBox(height: 16),
                customTextFormField(
                  hint: 'sender Name',
                  icon: Icons.send_outlined,
                  textController: controller.senderController,
                  validator: (value) => null,
                ).paddingSymmetric(horizontal: 24),
                const SizedBox(height: 16),
                customTextFormField(
                  hint: 'email',
                  icon: Icons.email_outlined,
                  textController: controller.emailController,
                  textInputType: TextInputType.emailAddress,
                  validator: (value) {
                    if (!GetUtils.isEmail(value)) {
                      return "email not valid";
                    }
                  },
                ).paddingSymmetric(horizontal: 24),
                const SizedBox(height: 16),
                ...List.generate(
                  controller.codeLength,
                  (index) {
                    return Column(
                      children: [
                        Row(
                          children: [
                            customTextFormField(
                              hint: 'code',
                              icon: Icons.code,
                              textController: controller.codeControllers[index],
                              validator: (value) {
                                return value.length > 2
                                    ? "code larger than 2 number"
                                    : null;
                              },
                            ).expanded(flex: 1),
                            ElevatedButton(
                              onPressed: () {
                                controller.decreaseCodesCount(index);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor.style1secondary1,
                                shape: const CircleBorder(),
                              ),
                              child: Icon(
                                MdiIcons.minus,
                                color: Colors.white,
                              ),
                            )
                          ],
                        ).paddingSymmetric(horizontal: 24),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    controller.addReceiver();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.style1main2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(color: AppColor.style1secondary2),
                  ),
                ).paddingSymmetric(horizontal: context.width / 2.8)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
