import 'package:ruangcoffe/sign_in_screen.dart';
import 'package:ruangcoffe/widget/custom_button.dart';
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView( // Wrap everything in SingleChildScrollView
          child: Column(
            children: [
              Image.asset(
                "assets/images/e.png",
                height: 250, // Set a fixed height or dynamic based on screen size
                width: double.infinity,
                fit: BoxFit.fill,
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start, // Align elements to the top
                  children: [
                    Text(
                      "Start Cooking",
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    SizedBox(
                      width: 220,
                      child: Text(
                        "Let’s join our community to cook better food!",
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center, // Optional: for better alignment
                      ),
                    ),
                    const SizedBox(height: 40), // Add some space for the button
                    CustomButton(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      text: "Get Started",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
