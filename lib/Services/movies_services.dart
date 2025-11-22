import 'package:dio/dio.dart';
import 'package:movies_app/Models/movies_model.dart';

class MoviesServices {
  static Dio dio = Dio();
  static String Url = "https://yts.lt/api/v2/list_movies.json";
  static Future<MoviesModel> get_movies() async {
    Response response = await dio.get(Url);
    return MoviesModel.fromJson(response.data);
  }
  static Future<MoviesModel> get_filterMovies(String genre) async
  {
    Response response = await dio.get("$Url?genre=$genre");
    return MoviesModel.fromJson(response.data);
  }
}