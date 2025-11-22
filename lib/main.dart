import 'package:flutter/material.dart';
import 'package:movies_app/Providers/movies_provider.dart';
import 'package:movies_app/Providers/user_provider.dart';
import 'package:movies_app/Screens/login_screen.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(MultiProvider(providers:[
    ChangeNotifierProvider(create: (context) => UserProvider(),),
    ChangeNotifierProvider(create: (context) => MoviesProvider(),),
  ],child: MyApp(),));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
