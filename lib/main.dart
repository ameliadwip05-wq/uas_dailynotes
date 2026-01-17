import 'package:flutter/material.dart';
import 'package:uas_dailynotes/screens/home_page.dart';
import 'package:uas_dailynotes/screens/login_page.dart';
import 'package:uas_dailynotes/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storageService = StorageService();
  final bool isLoggedIn = await storageService.isLoggedIn();
  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Notes',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: isLoggedIn ? const HomePage() : const LoginPage(),
    );
  }
}