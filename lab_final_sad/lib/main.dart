import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'auth_screen.dart';
// Note: If you have generated firebase_options.dart, import it here.
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // IMPORTANT: This line starts Firebase.
  // If you get an error here, it means you didn't add the google-services.json file yet.
  await Firebase.initializeApp(
    // options: DefaultFirebaseOptions.currentPlatform, // Uncomment if using firebase_options.dart
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusConnect',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const AuthScreen(),
    );
  }
}