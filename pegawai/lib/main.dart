import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pegawai/controller/session_provider.dart';
import 'view/LoginScreen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://llaxrcjxbcrmlqpgcrqd.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxsYXhyY2p4YmNybWxxcGdjcnFkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzcyNzA5ODQsImV4cCI6MjA1Mjg0Njk4NH0.Wk8iyF02dZQqs-bigOAfHsRPJq8B3Xk81RNRIG7_ftY',
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
