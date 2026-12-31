import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/response_model.dart';
import 'package:donate_app/core/models/user_model.dart';
import 'package:donate_app/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:firebase_messaging/firebase_messaging.dart';


class RegisterController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  RxBool isLoading = false.obs;
  bool isObscure = true;
  String? selectedGender;
  bool isAcceptedPrivacyPolicy = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<ResponseModel> register(UserModel user) async {
    ResponseModel responseModel;

    try {
      isLoading.value = true;

      // إنشاء المستخدم
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: user.email ?? "",
        password: user.password ?? "",
      );
      if (userCredential.user != null) {
        final uid = userCredential.user!.uid;

        // تحديث الاسم المعروض في auth
        await userCredential.user!.updateDisplayName(user.name);

        // حفظ بيانات المستخدم الكاملة في Firestore
        await userCredential.user!.updateDisplayName(user.name);
        // A client FCM registration token identifies this device; it is not a server credential.
        try {
          user.fcmToken = await FirebaseMessaging.instance.getToken();
        } catch (_) {
          // Registration should not fail when messaging is not available.
        }
        

        await firestore.collection("users").doc(uid).set(user.toMap());

        responseModel = ResponseModel(true, "Account created successfully.");
        Get.offAllNamed(Routes.loginScreen);
      } else {
        responseModel = ResponseModel(false, "Failed to create account.");
      }
    } on FirebaseAuthException catch (e) {
      responseModel = ResponseModel(false, e.message ?? "An error occurred");
    } catch (e) {
      responseModel = ResponseModel(false, "Unexpected error: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }

    return responseModel;
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
