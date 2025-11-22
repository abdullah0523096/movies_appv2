import 'package:flutter/material.dart';
import 'package:movies_app/Providers/movies_provider.dart';
import 'package:movies_app/Screens/user_profile_screen.dart';
import 'package:movies_app/Widgets/movie_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    List<String> genres = [
      "Action",
      "Drama",
      "Adventure",
      "Horror",
      "Comedy",
      "Sci-Fi",
    ];
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Movies"),
        backgroundColor: Colors.blue,
        actions: [
          Consumer<MoviesProvider>(
            builder: (context, movieProv, _) {
              return DropdownButton<String>(
                hint: const Text("Genre"),
                value: movieProv.selectedGenre,
                underline: SizedBox(),
                items: genres.map((g) {
                  return DropdownMenuItem(value: g, child: Text(g));
                }).toList(),
                onChanged: (value) {
                  movieProv.setGenre(value);
                  movieProv.fetch_moviesFitler();
                },
              );
            },
          ),
          MaterialButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UserProfileScreen()),
              );
            },
            child: Icon(Icons.account_circle_rounded, size: 35),
          ),
        ],
      ),
      body: Consumer<MoviesProvider>(
        builder: (context, value, child) {
          final prov = value.model;
          if (prov == null) {
            value.fetch_movies();
            return Center(child: RefreshProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: prov.movies.length,
              itemBuilder: (context, index) {
                return MovieCard(movie: prov.movies[index]);
              },
            );
          }
        },
      ),
    );
  }
}
