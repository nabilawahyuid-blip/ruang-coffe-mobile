import 'package:ruangcoffe/widget/custom_text_form_field.dart';
import 'package:ruangcoffe/widget/custom_button.dart';
import 'package:ruangcoffe/color/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'sign_in_screen.dart'; // Pastikan SignInScreen diimpor

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({Key? key}) : super(key: key);

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  bool obscure = true;

  bool _contansANumber = false;
  bool _numberofDigits = false;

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
                "Reset Your Password",
                style: Theme.of(context).textTheme.displayLarge,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  "Please enter your new password",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              CustomTextFormFild(
                onChanged: (value) {
                  setState(() {
                    _contansANumber = value.contains(RegExp(r'[0-9]'));
                    _numberofDigits = value.length >= 6;
                  });
                },
                obscureText: obscure,
                hint: "Password",
                prefixIcon: IconlyBroken.lock,
                suffixIcon: obscure ? IconlyBroken.show : IconlyBroken.hide,
                onTapSuffixIcon: () {
                  setState(() {
                    obscure = !obscure;
                  });
                },
              ),
              passwordTerms(
                ateast6: _numberofDigits,
                contains: _contansANumber,
              ),
              CustomButton(
                onTap: () {
                  // Navigasi kembali ke SignInScreen
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignInScreen(),
                    ),
                  );
                },
                text: "Done",
              ),
            ],
          ),
        ),
      ),
    );
  }

  passwordTerms({
    required bool contains,
    required bool ateast6,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Your password must contain:",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: mainText,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: ateast6 ? Color(0xFFE3FFF1) : outline,
              child: Icon(
                Icons.done,
                size: 12,
                color: ateast6 ? primary : SecondaryText,
              ),
            ),
            Text(
              "  At least 6 characters",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: ateast6 ? mainText : SecondaryText,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: contains ? Color(0xFFE3FFF1) : outline,
              child: Icon(
                Icons.done,
                size: 12,
                color: contains ? primary : SecondaryText,
              ),
            ),
            Text(
              "  Contains a number",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: contains ? mainText : SecondaryText,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
