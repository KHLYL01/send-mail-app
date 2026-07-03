import 'dart:developer';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:untitled5/core/services.dart';

class GoogleAuthApi {
  static final googleSignIn =
      GoogleSignIn(scopes: ['https://mail.google.com/']);

  static final MyServices services = Get.find();

  static Future<GoogleSignInAccount?> signIn() async {
    // if (await googleSignIn.isSignedIn()) {
    //   return googleSignIn.currentUser;
    // }
    final user = await googleSignIn.signIn();
    final auth = await user!.authentication;

    services.sharedPreferences.setString('admin_name', user.displayName!);
    services.sharedPreferences.setString('admin_email', user.email);
    services.sharedPreferences.setString('admin_token', auth.accessToken!);
    services.sharedPreferences
        .setString('admin_photo', user.photoUrl.toString());

    log("sign in successfully!!!");
  }

  static Future signOut() {
    services.sharedPreferences.setString('admin_email', '');
    services.sharedPreferences.setString('admin_token', '');
    services.sharedPreferences.setString('admin_name', '');
    services.sharedPreferences.setString('admin_photo', '');
    return googleSignIn.signOut();
  }
}
