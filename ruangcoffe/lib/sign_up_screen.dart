import 'package:flutter/material.dart';
import 'package:ruangcoffe/color/colors.dart';
import 'package:ruangcoffe/widget/custom_text_form_field.dart';
import 'package:ruangcoffe/widget/custom_button.dart';
import 'package:iconly/iconly.dart';
import 'package:ruangcoffe/verification_code.dart';
import 'package:ruangcoffe/services/user_model.dart';
import 'package:ruangcoffe/services/user_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool obscure = false;
  final key = GlobalKey<FormState>();
  bool _contansANumber = false;
  bool _numberofDigits = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final UserService userService = UserService();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      extendBody: true,
      body: SingleChildScrollView(
        reverse: true,
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Form(
                  key: key,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Welcome",
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          "Please enter your account here",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                      CustomTextFormFild(
                        controller: emailController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please enter the email";
                          } else {
                            return null;
                          }
                        },
                        hint: "Email or phone number",
                        prefixIcon: IconlyBroken.message,
                      ),
                      CustomTextFormFild(
                        controller: passwordController,
                        onChanged: (value) {
                          setState(() {
                            _numberofDigits = value.length >= 6;
                            _contansANumber = value.contains(RegExp(r'\d'));
                          });
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Please enter the password";
                          } else if (!_numberofDigits) {
                            return "Password must be at least 6 characters";
                          } else if (!_contansANumber) {
                            return "Password must contain a number";
                          }
                          return null;
                        },
                        obscureText: obscure,
                        hint: "Password",
                        prefixIcon: IconlyBroken.lock,
                        suffixIcon: obscure == true
                            ? IconlyBroken.show
                            : IconlyBroken.hide,
                        onTapSuffixIcon: () {
                          setState(() {
                            obscure = !obscure;
                          });
                        },
                      ),
                      passwordTerms(
                          contains: _contansANumber, ateast6: _numberofDigits),
                    ],
                  ),
                ),
                CustomButton(
                    onTap: () {
                      if (key.currentState!.validate()) {
                        final newUser = User(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          email: emailController.text,
                          password: passwordController.text,
                        );

                        userService.createUser(newUser);
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VerificationCode(),
                            ));
                      }
                    },
                    text: "Sign Up")
              ],
            ),
          ),
        ),
      ),
    ));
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
              "Your password must contain :",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: mainText),
            )
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: ateast6 == false ? outline : Color(0xFFE3FFF1),
              child: Icon(
                Icons.done,
                size: 12,
                color: ateast6 == false ? SecondaryText : primary,
              ),
            ),
            Text(
              "  At least 6 characters",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(color: ateast6 == false ? SecondaryText : mainText),
            )
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: contains == false ? outline : Color(0xFFE3FFF1),
              child: Icon(
                Icons.done,
                size: 12,
                color: contains == false ? SecondaryText : primary,
              ),
            ),
            Text(
              "  Contains a number",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: contains == false ? SecondaryText : mainText),
            )
          ],
        ),
      ],
    );
  }
}
