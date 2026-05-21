import 'package:ruangcoffe/new_password_screen.dart';
import 'package:ruangcoffe/widget/custom_text_form_field.dart';
import 'package:ruangcoffe/widget/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class PasswordRecoveryScreen extends StatelessWidget {
  const PasswordRecoveryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Password recovery',
                style: Theme.of(context).textTheme.displayLarge, // updated
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Enter your email to recover your password",
                  style: Theme.of(context).textTheme.bodyLarge, // updated
                ),
              ),
              CustomTextFormFild(
                hint: "Email or phone number",
                prefixIcon: IconlyBroken.message,
              ),
              CustomButton(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewPasswordScreen(),
                    ),
                  );
                },
                text: "Next",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
