import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import '../controller/home_controller.dart';
import '../core/color.dart';
import '../core/widget_extension.dart';
import 'widget/custom_drawer_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    HomeController controller = Get.put(HomeController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('send mail'),
        centerTitle: true,
        actions: [
          Obx(
            () => Container(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: controller.email.isEmpty
                  ? const Icon(
                      Icons.account_circle,
                      size: 36,
                    ).onTap(
                      () {
                        controller.googleSignIn();
                      },
                    )
                  : Image.network(controller.photo.value),
            ).paddingSymmetric(horizontal: 16, vertical: 8),
          ),
        ],
      ),
      drawer: const CustomDrawerWidget(),
      drawerEdgeDragWidth: context.width / 3,
      body: Stack(
        children: [
          Obx(
            () => controller.length == 0
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        MdiIcons.messageBulletedOff,
                        size: 64,
                      ),
                      const SizedBox(height: 8),
                      const Text("No Received Messages"),
                      SizedBox(height: context.height / 8)
                    ],
                  ).center()
                : Obx(
                    () => controller.isLoading.isTrue
                        ? const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(
                                height: 16,
                              ),
                              Text("Resend Message ...")
                            ],
                          ).center()
                        : ListView.separated(
                            itemCount: controller.length,
                            itemBuilder: (context, index) {
                              var item = controller.messages[index];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    margin: index == 0
                                        ? const EdgeInsets.only(top: 16)
                                        : null,
                                    decoration: BoxDecoration(
                                      color: AppColor.style1main2,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: ListTile(
                                      title: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.sender,
                                            style: const TextStyle(
                                                color:
                                                    AppColor.style1secondary2),
                                          ),
                                          Text(
                                            '  (${item.email.substring(0, item.email.length - 10)}...)',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color:
                                                    AppColor.style1secondary2),
                                          ),
                                        ],
                                      ),
                                      subtitle: Text(
                                        item.textReceived,
                                        style: TextStyle(
                                            color: AppColor.style1secondary2
                                                .withOpacity(0.7)),
                                      ),
                                      trailing: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(MdiIcons.sim,
                                              color: AppColor.style1secondary2),
                                          item.simNumber == 1
                                              ? const Text("SIM 1",
                                                  style: TextStyle(
                                                      color: AppColor
                                                          .style1secondary2))
                                              : const Text("SIM 2",
                                                  style: TextStyle(
                                                      color: AppColor
                                                          .style1secondary2)),
                                          Text(
                                            item.date,
                                            style: const TextStyle(
                                              color: AppColor.style1secondary2,
                                            ),
                                          )
                                        ],
                                      ),
                                    ).paddingSymmetric(horizontal: 16),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      controller.resendMessage(item);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.style1main2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                    ),
                                    child: const Text(
                                      'إعادة الإرسال',
                                      style: TextStyle(
                                          color: AppColor.style1secondary2),
                                    ),
                                  ).center(),
                                ],
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) =>
                                    Container(height: 12),
                          ).paddingOnly(left: 16, right: 16, bottom: 70),
                  ),
          ),
          Obx(
            () => controller.isStart.value
                ? Container(
                    color: Colors.red,
                    width: double.infinity,
                    height: 70,
                    child: const Text(
                      "Stop",
                      style: TextStyle(
                        fontSize: 32,
                        color: AppColor.style1secondary2,
                      ),
                    ).center(),
                  )
                    .align(alignment: Alignment.bottomCenter)
                    .onTap(() => controller.stopListening())
                : Container(
                    color: AppColor.style1main2,
                    width: double.infinity,
                    height: 70,
                    child: const Text(
                      "Start",
                      style: TextStyle(
                        fontSize: 32,
                        color: AppColor.style1secondary2,
                      ),
                    ).center(),
                  ),
          )
              .align(alignment: Alignment.bottomCenter)
              .onTap(() => controller.startListening()),
        ],
      ),
    );
  }
}
