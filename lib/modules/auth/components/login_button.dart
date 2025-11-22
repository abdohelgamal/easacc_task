import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/presentation/components/my_button.dart';
import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required GlobalKey<FormState> formKey,
    required this.emailController,
    required this.passwordController,
  }) : _formKey = formKey;

  final GlobalKey<FormState> _formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return MyPrimaryButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          FocusScope.of(context).unfocus();
          RouteManager.replaceUntilOrAll(RouteManager.settings);
        }
      },
      text: 'Login',
    );
  }
}
