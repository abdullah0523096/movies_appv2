import 'package:flutter/material.dart';
import 'package:movies_app/Models/movies_model.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie});
  final Movie movie;
  @override
  Widget build(BuildContext context) {
    return ListTile(
        leading: SafeArea(child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50)
          ),
          child: Image.network(movie.image,
            width: 60,
            height: 60,
          ),
        )),
        title: Text(movie.title),
        subtitle: Text("Year of Production : ${movie.year}"),
        trailing:Text("Rating : ${movie.rating}")
    );
  }
}
