import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'signup/signin.dart';
import 'signup/signupemail.dart';
import 'signup/signupverify.dart';
import 'views/getstart.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: ThemeData.light(),
      home: const SignInScreen(),
      routes: {
        '/signup': (_) => const SignupEmailInputScreen(),
        '/signuplogin': (_) => const SignupDetailScreen(),
        '/login': (_) => const SignInScreen(),
        '/getstarted': (_) => const GetStartedScreen(),
      },
    );
  }
}
