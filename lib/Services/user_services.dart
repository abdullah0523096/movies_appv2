import 'package:dio/dio.dart';
import 'package:movies_app/Models/user_model.dart';

class UserServices {
  static Dio dio = Dio();
  static String Url = "https://dummyjson.com/auth/login";
  static Future<UserModel> login(String username,String password)async
  {
    try {
      Response response = await dio.post(Url, data:
      {
        "username": username,
        "password": password
      });
      return UserModel.fromJson(response.data);
    } on DioException catch(e)
    {
      throw Exception(e.response!.data??e.message);
    }
    catch(e)
    {
      throw Exception(e.toString());
    }
  }
}