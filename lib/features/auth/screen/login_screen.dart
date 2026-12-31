import 'package:donate_app/features/auth/controller/login_controller.dart';
import 'package:donate_app/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_button_widget.dart';
import '../../../core/widgets/custom_loadinglndicator_widget.dart';
import '../../../core/widgets/custom_textform_widget.dart';
import '../../../helpers/custom_snackbar_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isObscure = true;
  

  @override
  Widget build(BuildContext context) {
    LoginController loginController = Get.put(LoginController());
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child:   Obx(
              () => loginController.isLoading.value? 
              const CustomLoadingIndicator():
               Column(
                children: [
                  // شعار أو أيقونة ترحيبية
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16), // درجة تقوس الحواف
                        child: Image.asset(
                          'assets/image/Picsart_25-04-15_22-16-01-030.jpg',
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
              
                  const SizedBox(height: 20),
              
                  // حقل البريد الإلكتروني
                  CustomTextformWidget(
                    controller:loginController.emailController,
                    hintText: 'email'.tr,
                    suffixIcon:  Icon(
                      Icons.email_outlined,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
              
                  const SizedBox(height: 16),
              
                  // حقل كلمة المرور
                  CustomTextformWidget(
                    controller:loginController.passwordController,
                    hintText: 'password'.tr,
                    // obscureText: isObscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        setState(() => isObscure = !isObscure);
                      },
                    ),
                  ),
                  // رابط نسيت كلمة المرور
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed(Routes.forgotScreen);
                      },
                      child: Text(
                        'forgot_password?'.tr,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
              
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButtonWidget(
                      onPressed: () {
                        String? email=loginController.emailController.text.trim();
                        String? password=loginController.passwordController.text.trim();
                        if(email.isEmpty){
                          showCustomSnackBar('enter_email_address', context);
                        }else if(password.isEmpty){
                          showCustomSnackBar('enter_password', context);
                        }else {
                          // loginController.logout();
                          
                          loginController.login(email, password).then((response) {
                            if (response.isSuccess) {
                              // ignore: use_build_context_synchronously
                              showCustomSnackBar(response.message, context);
                            } else {
                              // ignore: use_build_context_synchronously
                              showCustomSnackBar(response.message, context);
                            }
                          });
                        }
                      },
                      height: 45,
                      text: 'login'.tr,
                    ),
                  ),
              
                  // زر تسجيل الدخول
              
                  const SizedBox(height: 30),
              
                  // رابط تسجيل جديد
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text("Don't have an account?".tr),
                      TextButton(
                        onPressed: () {
                          Get.toNamed(Routes.registerScreen);
                      
                        },
                        child:  Text(
                          'sign_up'.tr,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
