import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:telephony/telephony.dart';
import 'package:untitled5/core/alert_dialog.dart';
import 'package:untitled5/core/color.dart';
import 'package:untitled5/core/google_auth_api.dart';
import 'package:untitled5/core/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:untitled5/model/message_model.dart';

import '../main.dart';

class HomeController extends GetxController {
  final Telephony telephony = Telephony.instance;

  RxString sender = ''.obs;
  RxString textReceive = ''.obs;
  RxString date = ''.obs;

  RxString name = ''.obs;
  RxString photo = ''.obs;
  RxString email = ''.obs;
  RxString token = ''.obs;

  RxInt intValue = 0.obs;
  RxString userEmail1 = ''.obs;
  RxString userSender1 = ''.obs;
  RxString userEmail2 = ''.obs;
  RxString userSender2 = ''.obs;
  RxString userCodes1 = ''.obs;
  RxString userCodes2 = ''.obs;

  RxBool isStart = false.obs;

  RxList<TextEditingController> codeControllers = RxList.empty();

  RxBool isLoading = false.obs;
  int get codeLength => codeControllers.length;
  RxList<String> codes1 = RxList.empty();
  RxList<String> codes2 = RxList.empty();

  TextEditingController emailController = TextEditingController();
  TextEditingController senderController = TextEditingController();

  RxList<MessageModel> messages = RxList.empty();

  int get length => messages.length;

  GlobalKey<FormState> formState = GlobalKey<FormState>();

  MyServices services = Get.find();

  increaseCodesCount() {
    codeControllers.add(TextEditingController());
  }

  decreaseCodesCount(int index) {
    codeControllers.removeAt(index);
  }

  addCodes(int val) {
    String codes = '';
    for (TextEditingController text in codeControllers) {
      if (text.text.isNotEmpty) {
        codes += '#${text.text}';
      }
    }
    services.sharedPreferences
        .setString(val == 1 ? 'user_codes1' : 'user_codes2', codes);
  }

  getCodes(int val) {
    if (val == 1) {
      codes1.clear();
      for (String code
          in services.sharedPreferences.getString('user_codes1')!.split('#')) {
        codes1.add(code);
        log('code1 :$code');
      }
      if (codes1.isNotEmpty) {
        codes1.removeAt(0);
      }
    } else {
      codes2.clear();
      for (String code
          in services.sharedPreferences.getString('user_codes2')!.split('#')) {
        codes2.add(code);
        log('code2 :$code');
      }
      if (codes2.isNotEmpty) {
        codes2.removeAt(0);
      }
    }
  }

  getCodeController(int val) {
    getCodes(val);
    log('hi $val');

    if (val == 1) {
      for (String code in codes1) {
        codeControllers.add(TextEditingController(text: code));
        log('text : ${TextEditingController(text: code).text}');
      }
    } else {
      for (String code in codes2) {
        codeControllers.add(TextEditingController(text: code));
      }
    }
  }

  addReceiver() {
    if (formState.currentState!.validate()) {
      if (intValue.value == 1) {
        services.sharedPreferences
            .setString('user_email1', emailController.text);
        services.sharedPreferences
            .setString('user_sender1', senderController.text);
        addCodes(1);
        log('receiver 1 added successfully!!!');
        Fluttertoast.showToast(
          msg: 'receiver 1 saved',
          backgroundColor: AppColor.style1secondary2,
          textColor: AppColor.style1main2,
        );
      } else {
        services.sharedPreferences
            .setString('user_email2', emailController.text);
        services.sharedPreferences
            .setString('user_sender2', senderController.text);
        log('receiver 2 added successfully!!!');
        addCodes(2);
        Fluttertoast.showToast(
          msg: 'receiver 2 saved',
          backgroundColor: AppColor.style1secondary2,
          textColor: AppColor.style1main2,
        );
      }
      log('value : ${intValue.value}');
      clearController();
      getReceivers();
      Get.back();
    }
  }

  getReceivers() {
    userEmail1(services.sharedPreferences.getString('user_email1'));
    userEmail2(services.sharedPreferences.getString('user_email2'));
    userSender1(services.sharedPreferences.getString('user_sender1'));
    userSender2(services.sharedPreferences.getString('user_sender2'));
    userCodes1(services.sharedPreferences.getString('user_codes1'));
    userCodes2(services.sharedPreferences.getString('user_codes2'));

    log(userEmail1.value);
    log(userEmail2.value);
    log(userSender1.value);
    log(userSender2.value);
    log(userCodes1.value);
    log(userCodes2.value);
  }

  getReceiverByValue() {
    clearController();
    if (intValue.value == 1) {
      emailController.text = userEmail1.value;
      senderController.text = userSender1.value;
    } else {
      emailController.text = userEmail2.value;
      senderController.text = userSender2.value;
    }
    getCodeController(intValue.value);
  }

  clearController() {
    emailController.clear();
    senderController.clear();
    codeControllers.clear();
    codes1.clear();
    codes2.clear();
  }

  addToMessage(String email, String sender, String textReceived, int simNumber,
      String date) {
    MessageModel messageModel = MessageModel(
        sender: sender,
        textReceived: textReceived,
        simNumber: simNumber,
        email: email,
        date: date);
    messages.add(messageModel);
  }

  resendMessage(MessageModel message) async {
    sender(message.sender);
    textReceive(message.textReceived);
    isLoading(true);
    await sendMailFromGmail(message.simNumber);
    isLoading(false);
  }

  void startListening() async {
    if (userEmail1.isEmpty && userEmail2.isEmpty) {
      Get.showSnackbar(
        const GetSnackBar(
          icon: Icon(Icons.error_outline, color: AppColor.style1secondary2),
          backgroundColor: Colors.red,
          titleText: Text(
            'Wrong',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          messageText: Text(
            'First, Enter email you want to send to...',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }
    if (token.isEmpty) {
      Get.showSnackbar(
        const GetSnackBar(
          icon: Icon(Icons.error_outline, color: AppColor.style1secondary2),
          backgroundColor: Colors.red,
          titleText: Text(
            'Wrong',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          messageText: Text(
            'Sign In and try again...',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          duration: Duration(seconds: 3),
        ),
      );
      return;
    }
    if (userEmail1.isNotEmpty) {
      getCodes(1);
    }
    if (userEmail2.isNotEmpty) {
      getCodes(2);
    }

    isStart(true);

    telephony.listenIncomingSms(
      onNewMessage: (SmsMessage message) async {
        sender(message.address!);
        textReceive(message.body!);
        date(DateFormat.Hms().format(DateTime.now()));
        log(date.value);
        String code = textReceive.value.substring(textReceive.value.length - 2);
        log(code);
        if ((sender.value == userSender1.value) ||
            (sender.value == userSender2.value)) {
          if (codes1.isEmpty && codes2.isEmpty) {
            addToMessage(userEmail1.value, sender.value, textReceive.value, 1,
                date.value);
            await sendMailFromGmail(1);
          } else {
            if (codes1.contains(code)) {
              addToMessage(userEmail1.value, sender.value, textReceive.value, 1,
                  date.value);
              await sendMailFromGmail(1);
            } else if (codes2.contains(code)) {
              addToMessage(userEmail2.value, sender.value, textReceive.value, 2,
                  date.value);
              await sendMailFromGmail(2);
            } else {
              Get.showSnackbar(
                GetSnackBar(
                  icon: const Icon(
                    Icons.error_outline,
                    color: AppColor.style1secondary2,
                  ),
                  backgroundColor: Colors.red,
                  titleText: const Text(
                    'Wrong',
                    style: TextStyle(
                      color: AppColor.style1secondary2,
                    ),
                  ),
                  messageText: Text(
                    'message which end $code is not match with any codes',
                    style: const TextStyle(color: AppColor.style1secondary2),
                  ),
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          }
        } else {
          log('ignore message');
        }
      },
      listenInBackground: false,
      // onBackgroundMessage: backgroundMessageHandler,
    );
  }

  stopListening() {
    isStart(false);
  }

  sendMailFromGmail(int val) async {
    String receiver = '';
    if (val == 1) {
      receiver = userEmail1.value;
    } else {
      receiver = userEmail2.value;
    }

    log("Authenticated: $email");
    final smtpServer = gmailSaslXoauth2(email.value, token.value);
    log(token.value);

    final message = Message()
      ..from = Address(email.value, name.value)
      ..recipients.add(receiver)
      ..subject = sender.value
      ..text = textReceive.value;
    try {
      final sendReport = await send(message, smtpServer);
      log("message send: $sendReport");
      Get.showSnackbar(
        const GetSnackBar(
          icon: Icon(Icons.done_all, color: AppColor.style1secondary2),
          backgroundColor: AppColor.style1secondary1,
          titleText: Text(
            'Success',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          messageText: Text(
            'message sent successfully',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          duration: Duration(seconds: 3),
        ),
      );
    } on MailerException catch (e) {
      log("Message not send");

      Get.showSnackbar(
        const GetSnackBar(
          icon: Icon(Icons.done_all, color: AppColor.style1secondary2),
          backgroundColor: Colors.red,
          titleText: Text(
            'Error',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          messageText: Text(
            'message not send, The message will be resend again',
            style: TextStyle(color: AppColor.style1secondary2),
          ),
          duration: Duration(seconds: 3),
        ),
      );
      await googleSignIn();
      await sendMailFromGmail(val);
      // log(e.message);
      //
      // for (var p in e.problems) {
      //   log('Problem:${p.code} ${p.msg}');
      // }
    }
  }

  googleSignIn() async {
    await GoogleAuthApi.signIn();
    initialValue();
  }

  googleSignOut() {
    alertDialog(onPressed: () {
      GoogleAuthApi.signOut();
      log('logout successfully');
      initialValue();
      Get.back();
    });
  }

  initialValue() {
    name(services.sharedPreferences.getString('admin_name'));
    photo(services.sharedPreferences.getString('admin_photo'));
    email(services.sharedPreferences.getString('admin_email'));
    token(services.sharedPreferences.getString('admin_token'));

    log(name.value);
    log(photo.value);
    log(email.value);
    log(token.value);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    googleSignIn();
    getReceivers();
    super.onInit();
  }

  void setValue(int value) {
    senderController.text = 'MoTA';
    intValue(value);
  }
}
