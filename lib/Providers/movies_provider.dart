import 'package:flutter/cupertino.dart';
import 'package:movies_app/Models/movies_model.dart';
import 'package:movies_app/Services/movies_services.dart';

class MoviesProvider extends ChangeNotifier {
  MoviesModel? model;
  String? selectedGenre;
  bool isLoading = false;

  MoviesProvider() {
    // start initial load when provider is created
    fetch_movies();
  }

  void setGenre(String? genre) {
    selectedGenre = genre;
    notifyListeners();
  }

  /// Fetch filtered movies (only if a genre is selected)
  Future<void> fetch_moviesFitler() async {
    if (selectedGenre == null || selectedGenre!.isEmpty) {
      // nothing to filter — optionally fetch all
      await fetch_movies();
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      final fetched = await MoviesServices.get_filterMovies(selectedGenre!);
      model = fetched;
    } catch (e) {
      // handle/log error if needed
      model = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Fetch all movies
  Future<void> fetch_movies() async {
    try {
      isLoading = true;
      notifyListeners();

      model = await MoviesServices.get_movies();
    } catch (e) {
      model = null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
