import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/core/utils/extension_methods.dart';
import 'package:easacc_task/modules/auth/components/login_button.dart';
import 'package:easacc_task/modules/auth/components/social_login_buttons.dart';
import 'package:easacc_task/presentation/app_size_config.dart';
import 'package:easacc_task/presentation/components/my_textfield.dart';
import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  activate() {
    super.activate();
    passwordController.clear();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          AppSizeConfig().topViewPadding + 16,
          16,
          16,
        ),
        child: Form(
          autovalidateMode: AutovalidateMode.disabled,
          key: _formKey,
          child: Column(
            children: [
              Text(
                'Welcome',
                textAlign: TextAlign.center,
                style: TextStyleFactory.getTextStyle(
                  color: ColorsManager.textBlack,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 32),
              const SocialLoginButtons(),
              const SizedBox(height: 32),
              MyTextField(
                controller: emailController,
                hintText: 'Please enter your email',
                inputType: TextInputType.emailAddress,
                validation: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  } else if (!value.isValidEmail) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              MyTextField(
                controller: passwordController,
                hintText: 'Please enter your password',
                inputType: TextInputType.visiblePassword,
                whenNotObscureIcon: Icons.remove_red_eye_outlined,
                whenObscureIcon: Icons.remove_red_eye,
                validation: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  return value.passwordValidationMessage;
                },
              ),
              const SizedBox(height: 24),
              LoginButton(
                formKey: _formKey,
                emailController: emailController,
                passwordController: passwordController,
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  RouteManager.replaceUntilOrAll(RouteManager.settings);
                },
                child: Text(
                  'Continue as guest',
                  style: TextStyleFactory.getTextStyle(
                    color: ColorsManager.secondary,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
