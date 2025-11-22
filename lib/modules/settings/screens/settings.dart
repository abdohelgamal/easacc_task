import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/core/utils/extension_methods.dart';
import 'package:easacc_task/presentation/app_size_config.dart';
import 'package:easacc_task/presentation/components/common_appbar.dart';
import 'package:easacc_task/presentation/components/my_button.dart';
import 'package:easacc_task/presentation/components/my_textfield.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController link = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    link.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Settings'),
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
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              MySecondaryButton(
                text: 'Go to devices list screen',
                onPressed: () {
                  RouteManager.goTo(RouteManager.scanDevices);
                },
              ),
              Divider(),
              MyTextField(
                controller: link,
                hintText: 'Please enter a link',
                inputType: TextInputType.emailAddress,
                validation: (value) {
                  if (value == null || value.isEmpty) {
                    return 'A link is required';
                  } else {
                    if (!value.isValidUrl) {
                      return 'Please enter a valid link';
                    }
                    return null;
                  }
                },
              ),
              MyPrimaryButton(
                text: 'Continue',
                onPressed: () {
                  if (!link.text.startsWith('https://') &&
                      !link.text.startsWith('http://')) {
                    link.text = 'http://${link.text}';
                  }
                  if (_formKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                    RouteManager.goTo(
                      RouteManager.webview,
                      arguments: link.text,
                    );
                  }
                },
              ),
              MyDestructiveButton(
                text: 'Logout',
                onPressed: () {
                  RouteManager.replaceUntilOrAll(RouteManager.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
