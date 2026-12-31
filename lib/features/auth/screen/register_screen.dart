import 'package:donate_app/core/models/user_model.dart';
import 'package:donate_app/core/widgets/custom_appbar_widget.dart';
import 'package:donate_app/features/auth/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/widgets/custom_button_widget.dart';
import '../../../core/widgets/custom_loadinglndicator_widget.dart';
import '../../../core/widgets/custom_textform_widget.dart';
import '../../../helpers/custom_snackbar_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<RegisterScreen> {
  RegisterController registerController = RegisterController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: "register".tr, 
        isCenterTitle: true
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Obx(
              () => registerController.isLoading.value
                  ? const CustomLoadingIndicator()
                  : Column(
                      children: [
                        const SizedBox(height: 20),
                        Form(
                          key: registerController.formKey,
                          child: Column(
                            children: [
                              _buildLabelTextAndStart('full_name'.tr),
                              CustomTextformWidget(
                                controller: registerController.nameController,
                                hintText: 'full_name'.tr,
                                suffixIcon: const Icon(
                                  Icons.person_outline,
                                  color: Colors.grey,
                                ),
                              ),
              
                              const SizedBox(height: 6),
              
                              _buildLabelTextAndStart('phone_number'.tr),
                              CustomTextformWidget(
                                controller: registerController.phoneController,
                                hintText: 'phone_number'.tr,
                                suffixIcon: const Icon(
                                  Icons.phone_outlined,
                                  color: Colors.grey,
                                ),
                              ),
              
                              const SizedBox(height: 6),
              
                              _buildLabelTextAndStart('email'.tr),
                              CustomTextformWidget(
                                controller: registerController.emailController,
                                hintText: 'email'.tr,
                                suffixIcon: const Icon(
                                  Icons.email_outlined,
                                  color: Colors.grey,
                                ),
                              ),
              
                              const SizedBox(height: 6),
              
                              _buildLabelTextAndStart('password'.tr),
                              CustomTextformWidget(
                                controller: registerController.passwordController,
                                hintText: 'password'.tr,
                                // obscureText: registerController.isObscure,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    registerController.isObscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    setState(() => registerController.isObscure = !registerController.isObscure);
                                  },
                                ),
                              ),
              
                              const SizedBox(height: 6),
                              _buildLabelTextAndStart('confirm_password'.tr),
                              CustomTextformWidget(
                                controller: registerController.confirmPasswordController,
                                hintText: 'confirm_password'.tr,
                                // obscureText: registerController.isObscure,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    registerController.isObscure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () => setState(() => registerController.isObscure = !registerController.isObscure),
                                ),
                              ),
              
                              const SizedBox(height: 6),
                              _buildLabelTextAndStart('gender'.tr),
              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Radio<String>(
                                        activeColor: Theme.of(context).primaryColor,
                                        value: 'male'.tr,
                                        groupValue: registerController.selectedGender,
                                        onChanged: (value) {
                                          setState(() {
                                            registerController.selectedGender = value;
                                          });
                                        },
                                      ),
                                      Text("male".tr),
                                      Radio<String>(
                                        activeColor: Theme.of(context).primaryColor,
                                        value: 'female'.tr,
                                        groupValue: registerController.selectedGender,
                                        onChanged: (value) {
                                          setState(() {
                                            registerController.selectedGender = value;
                                          });
                                        },
                                      ),
                                      Text("female".tr),
                                    ],
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    checkColor: Colors.white,
                                    activeColor: Theme.of(context).primaryColor,
                                    value: registerController.isAcceptedPrivacyPolicy,
                                    onChanged: (value) {
                                      setState(() {
                                        registerController.isAcceptedPrivacyPolicy = value!;
                                      });
                                    },
                                  ),
                                  Text("accept_privacy".tr),
                                ],
                              ),
              
                              SizedBox(
                                width: double.infinity,
                                child: CustomButtonWidget(
                                  height: 45,
                                  text: 'sign_up'.tr,
                                  onPressed: () {
                                    String? name = registerController.nameController.text.trim();
                                    String? email = registerController.emailController.text.trim();
                                    String? phone = registerController.phoneController.text.trim();
                                    String? password = registerController.passwordController.text.trim();
                                    String? passwordConfrg = registerController.confirmPasswordController.text.trim();
                                    
                                    if (email.isEmpty) {
                                      showCustomSnackBar('enter_email_address'.tr, context);
                                    } else if(phone.isEmpty) {
                                      showCustomSnackBar('enter_phone'.tr, context);
                                    } else if(name.isEmpty) {
                                      showCustomSnackBar('enter_name'.tr, context);
                                    } else if(password.isEmpty) {
                                      showCustomSnackBar('enter_password'.tr, context);
                                    } else if(password.length < 6) {
                                      showCustomSnackBar('password_should_be'.tr, context);
                                    } else if(passwordConfrg.isEmpty) {
                                      showCustomSnackBar('enter_confirm_password'.tr, context);
                                    } else if(password != passwordConfrg) {
                                      showCustomSnackBar('password_did_not_match'.tr, context);
                                    } else {
                                      UserModel user = UserModel(
                                        name: name,
                                        email: email,
                                        phoneNumber: phone,
                                        password: password,
                                      );
                                      registerController.register(user).then((status) {
                                        if (status.isSuccess) {
                                          showCustomSnackBar('account_created_successfully'.tr, context);
                                        } else {
                                          showCustomSnackBar('failed_to_create_account'.tr, context);
                                        }
                                      });
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
              
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("already_have_account".tr),
                            TextButton(
                              onPressed: () {
                                Get.back();
                              },
                              child: Text(
                                'login'.tr,
                                style: const TextStyle(fontWeight: FontWeight.bold),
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

  Widget _buildLabelTextAndStart(String label) {
    return Column(
      children: [
        Row(
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 3),
            const Text('*', style: TextStyle(color: Colors.red, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 3),
      ],
    );
  }
}