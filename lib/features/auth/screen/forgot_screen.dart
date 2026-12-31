import 'package:flutter/material.dart';
import '../../../core/widgets/custom_appbar_widget.dart';
import '../../../core/widgets/custom_button_widget.dart';
import '../../../core/widgets/custom_textform_widget.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<ForgotScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          const CustomAppBarWidget(title: "ForgotScreen", isCenterTitle: true),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16), // درجة تقوس الحواف
                  child: Image.asset(
                    'assets/image/Picsart_25-04-15_22-16-01-030.jpg',
                    height: 120,
                    width: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 40),

                // حقل البريد الإلكتروني
                CustomTextformWidget(
                  controller: emailController,
                  hintText: 'Email',
                  suffixIcon: Icon(
                    Icons.email_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                ),

                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: CustomButtonWidget(
                    onPressed: () {
                      emailController.text.trim();

                      // if(email.isEmpty){
                      //   showCustomSnackBar('enter_email_address', context);
                      // }else {
                      //   loginController.login(email, password).then((response) {
                      //     if (response.isSuccess) {
                      //       showCustomSnackBar(response.message, context);
                      //     } else {
                      //       showCustomSnackBar(response.message, context);
                      //     }
                      //   });
                      // }
                    },
                    height: 45,
                    text: 'Send Link',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
