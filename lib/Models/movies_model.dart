class MoviesModel {
  final String status;
  final String status_message;
  final List<Movie> movies;
  MoviesModel({required this.status,required this.movies,required this.status_message});
  factory MoviesModel.fromJson(Map<String, dynamic>json)
  {
    List<Movie> tempList = json["data"]["movies"].map<Movie>((e)
    {
      return Movie(id: e["id"], title: e["title"], year: e["year"], rating: e["rating"], image: e["large_cover_image"]);
    }).toList();
    return MoviesModel(status: json["status"], movies: tempList, status_message: json["status_message"]);
  }
}
class Movie {
  final int id;
  final String title;
  final int year;
  final num rating;
  final String image;
  Movie({required this.id,required this.title,required this.year,required this.rating,required this.image});
}