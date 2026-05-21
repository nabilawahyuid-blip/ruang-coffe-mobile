import 'package:flutter/material.dart';
import 'home_scren.dart'; // Import HomeScreen
import 'onbording.dart'; // Import Onbording screen
import 'package:ruangcoffe/color/colors.dart'; // Import colors file
import 'package:ruangcoffe/select_outlet.dart'; // Import SelectOutlet screen
import 'package:ruangcoffe/detail_outlet.dart'; // Import DetailOutlet screen
import 'package:ruangcoffe/voucher_screen.dart'; // Import VoucherScreen screen
import 'package:ruangcoffe/voucher_delivery_screen.dart'; // Import VoucherDeliveryScreen screen
import 'package:ruangcoffe/news_store_page.dart'; 
import 'package:ruangcoffe/news_detail_page.dart'; 
import 'package:ruangcoffe/poin_page.dart'; 
import 'package:ruangcoffe/produk_detail_page.dart'; 
import 'package:ruangcoffe/detail_poin.dart'; 
import 'package:ruangcoffe/gift_page.dart'; 
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fore & HMNS App',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            color: mainText,
            fontFamily: 'Inter',
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
          displayMedium: TextStyle(
            color: mainText,
            fontFamily: 'Inter',
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
          displaySmall: TextStyle(
            fontFamily: 'Inter',
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(
            color: SecondaryText,
            fontFamily: 'Inter',
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Inter',
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          labelSmall: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      // Set Onboarding as the initial screen
      home: Onbording(), // You can replace this with HomeScreen if you want to skip onboarding

      // Define routes for other screens
      routes: {
        '/home': (context) => HomeScreen(),
        '/voucher': (context) => VoucherScreen(),
        '/voucher_delivery': (context) => VoucherDeliveryScreen(),
        '/select_outlet': (context) => SelectOutlet(),
        '/detail_outlet': (context) => DetailOutlet(),
      },
    );
  }
}
