import 'package:flutter/material.dart';
import 'package:ruangcoffe/color/colors.dart';
import 'package:ruangcoffe/widget/custom_button.dart';
import 'package:ruangcoffe/widget/custom_text_form_field.dart';
import 'package:iconly/iconly.dart';
import 'sign_up_screen.dart';
import 'password_recovery_screen.dart'; // Pastikan PasswordRecoveryScreen diim // Import the HomeScreen
import 'home_scren.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool obscure = false;
  final key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Form(
                      key: key,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Welcome Back!",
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
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please enter the email";
                              }
                              return null;
                            },
                            hint: "Email or phone number",
                            prefixIcon: IconlyBroken.message,
                          ),
                          CustomTextFormFild(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please enter the password";
                              }
                              return null;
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () {
                                  // Pindah ke PasswordRecoveryScreen saat diklik
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PasswordRecoveryScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Forgot password?',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomButton(
                          text: "Sign In",
                          color: primary,
                          onTap: () {
                            if (key.currentState!.validate()) {
                              // Navigate to the HomeScreen after successful validation
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(), // Navigate to HomeScreen
                                ),
                              );
                            }
                          },
                        ),
                        Text(
                          'Or continue with',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(color: SecondaryText),
                        ),
                        CustomButton(
                          onTap: () {},
                          text: "G google",
                          color: Secondary,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account?",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(color: mainText),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUpScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign Up",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(color: primary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
