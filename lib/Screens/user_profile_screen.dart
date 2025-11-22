import 'package:flutter/material.dart';
import 'package:movies_app/Providers/user_provider.dart';
import 'package:provider/provider.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              width: 350,
              height: 350,
              child: Card(
                child:Column(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(userProvider.model!.image!,fit: BoxFit.cover,),
                    Text("UserName:${userProvider.model!.username!}"),
                    Text("Email:${userProvider.model!.email!}"),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
