import 'package:flutter/material.dart';
import 'package:movies_app/Providers/user_provider.dart';
import 'package:movies_app/Screens/home_screen.dart';
import 'package:movies_app/Widgets/input_field.dart';
import 'package:provider/provider.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passController = TextEditingController();
    final loginProvider = Provider.of<UserProvider>(context, listen: false);
    final formkey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Registration"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: formkey,
        child: Column(
          children: [
            InputField(
              label: "Username",
              icon: Icons.person,
              controller: usernameController,
            ),
            InputField(
              label: "Password",
              icon: Icons.password,
              controller: passController,
            ),
            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await loginProvider.fetch_login(usernameController.text, passController.text,);
                  final user = loginProvider.model;
                  if (user?.id != null) {
                    ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text("Login Successful")));
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(user?.message ?? "Login Failed")));
                  }
                }
              }, child: Text("Log In"),),
          ],
        ),
      ),
    );
  }
}
