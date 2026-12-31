import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/models/response_model.dart';
import '../../../core/models/user_model.dart';
import '../../../core/storage/app_storage.dart';
import '../../../services/user_service.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  var isLoading = false.obs;
  var isAuthenticated = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  Future<ResponseModel> login(String email, String password) async {
    ResponseModel responseModel;

    try {
      isLoading.value = true;

      // تسجيل الدخول
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      if (userCredential.user != null) {
        final uid = userCredential.user!.uid;
        final userDoc = await firestore.collection("users").doc(uid).get();
        if (userDoc.exists && userDoc.data() != null) {
          final userModel = UserModel.fromMap(userDoc.data()!,uid);
          // print(userModel);11
         

          await AppStorage.setCurrentUserData(userModel);
        

          isAuthenticated.value = true;
          UserService().saveUserTokenToFirestore(uid);

          responseModel = ResponseModel(true, "Login successful.");
                 // التنقل حسب نوع المستخدم
        if (userModel.userType == 'char@ity') {
          Get.offAllNamed(Routes.dashboardCharitScreen);
        } else {
          Get.offAllNamed(Routes.mainScreen);
        }
          // Get.offAllNamed(Routes.mainScreen);
        } else {
          responseModel =
              ResponseModel(false, "User data not found in Firestore.");
        }
      } else {
        responseModel = ResponseModel(false, "Login failed.");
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

  // Future<ResponseModel> login(String email, String password) async {
  //   ResponseModel responseModel;

  //   try {
  //     isLoading.value = true;

  //     UserCredential userCredential = await _auth.signInWithEmailAndPassword(
  //       email: email.trim(),
  //       password: password.trim(),
  //     );

  //     if (userCredential.user != null) {
  //         final uid = userCredential.user!.uid;
  //         final userDoc = await firestore.collection("users").doc(uid).get();

  //       isAuthenticated.value = true;
  //       userDoc.data()?["isAuthenticated"] = true;
  //       await AppStorage.saveUser(UserModel(
  //         userId: userDoc.id,
  //         email:  userDoc.email,
  //         name: userCredential.user?.displayName,
  //         phoneNumber:userCredential.user?.phoneNumber,
  //         userType:userCredential.user?.,
  //       ));

  //       responseModel = ResponseModel(true, "Login successful.");
  //       Get.offAllNamed(Routes.mainScreen);
  //     } else {
  //       responseModel = ResponseModel(false, "Login failed.");
  //     }

  //   } on FirebaseAuthException catch (e) {
  //     responseModel = ResponseModel(false, e.message ?? "An error occurred");
  //   } catch (e) {
  //     responseModel = ResponseModel(false, "Unexpected error: ${e.toString()}");
  //   } finally {
  //     isLoading.value = false;
  //   }

  //   return responseModel;
  // }

  // تسجيل الخروج
  Future<void> logout() async {
    await _auth.signOut();
    isAuthenticated.value = false;
    Get.offAllNamed(Routes.loginScreen); // الانتقال إلى شاشة تسجيل الدخول
    // الانتقال إلى شاشة تسجيل الدخول
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
