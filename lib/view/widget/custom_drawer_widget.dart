import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:untitled5/controller/home_controller.dart';
import 'package:untitled5/core/widget_extension.dart';
import 'package:untitled5/view/add_receiver.dart';

import '../../core/color.dart';

class CustomDrawerWidget extends GetView<HomeController> {
  const CustomDrawerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Obx(
        () => ListView(
          children: [
            DrawerHeader(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: const BoxDecoration(
                color: AppColor.style1main2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 74,
                    width: 74,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: controller.email.isEmpty
                        ? const Icon(
                            Icons.account_circle,
                            size: 74,
                            color: AppColor.style1secondary2,
                          )
                        : Image.network(controller.photo.value),
                  ).paddingOnly(top: 8),
                  const SizedBox(height: 8),
                  Text(
                    '${controller.name}',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ).paddingDirectional(
                      const EdgeInsetsDirectional.only(start: 8)),
                  Text(
                    controller.email.toString(),
                    style: const TextStyle(
                        color: AppColor.style1secondary2, fontSize: 12),
                  ).paddingDirectional(
                      const EdgeInsetsDirectional.only(start: 8)),
                ],
              ),
            ),
            controller.userEmail1.isNotEmpty
                ? ListTile(
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      controller.setValue(1);
                      controller.getReceiverByValue();
                      Get.to(() => const AddReceiver());
                    },
                    title: Text(controller.userEmail1.value,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(controller.userSender1.value,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    leading: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.sim),
                        const Text("SIM 1"),
                      ],
                    ),
                    trailing: const Icon(Icons.edit_note_sharp),
                    minLeadingWidth: 10,
                  )
                : ListTile(
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      controller.setValue(1);
                      Get.to(() => const AddReceiver());
                    },
                    title: Text("Add Email".tr),
                    leading: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.sim),
                        const Text("SIM 1"),
                      ],
                    ),
                    trailing: const Icon(Icons.add),
                    minLeadingWidth: 10,
                  ),
            const Divider(
              color: Colors.black,
              thickness: 0.1,
            ),
            controller.userEmail2.isNotEmpty
                ? ListTile(
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      controller.setValue(2);
                      controller.getReceiverByValue();
                      Get.to(() => const AddReceiver());
                    },
                    title: Text(controller.userEmail2.value,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text(controller.userSender2.value,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    leading: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.sim),
                        const Text("SIM 2"),
                      ],
                    ),
                    trailing: const Icon(Icons.edit_note_sharp),
                    minLeadingWidth: 10,
                  )
                : ListTile(
                    onTap: () {
                      Scaffold.of(context).closeDrawer();
                      controller.setValue(2);
                      Get.to(() => const AddReceiver());
                    },
                    title: Text("Add Email".tr),
                    leading: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(MdiIcons.sim),
                        const Text("SIM 1"),
                      ],
                    ),
                    trailing: const Icon(Icons.add),
                    minLeadingWidth: 10,
                  ),
            const Divider(
              color: Colors.black,
              thickness: 0.1,
            ),
            ListTile(
              onTap: () {
                Scaffold.of(context).closeDrawer();
                controller.googleSignOut();
              },
              title: Text("Logout".tr),
              leading: Icon(
                MdiIcons.logoutVariant,
              ),
              minLeadingWidth: 10,
            ),
          ],
        ),
      ),
    );
  }
}
