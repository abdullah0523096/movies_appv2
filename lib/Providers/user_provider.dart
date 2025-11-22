import 'package:flutter/cupertino.dart';
import 'package:movies_app/Models/user_model.dart';
import 'package:movies_app/Services/user_services.dart';
class UserProvider extends ChangeNotifier {
  UserModel? model;
  Future<void> fetch_login(String username,String password)async
  {
    try {
      model = await UserServices.login(username, password);
      notifyListeners();
    }
    catch (e) {
      model = UserModel(message: "Invalid username or password");
      notifyListeners();
    }
  }
}