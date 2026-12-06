import 'package:aflamk/core/model/movie_model.dart';
import 'package:aflamk/core/widgets/movie_card.dart';
import 'package:flutter/material.dart';

class AllMoviesScreen extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final ValueChanged<Movie>? onMovieTap;

  const AllMoviesScreen({
    super.key,
    required this.title,
    required this.movies,
    required this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(title),
      ),
      body: movies.isEmpty
          ? const Center(
              child: Text(
                'No movies found',
                style: TextStyle(color: Colors.white),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 18,
                childAspectRatio: 0.52,
              ),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                return MovieCard(
                  movie: movies[index],
                  width: double.infinity,
                  posterHeight: 155,
                  onTap: () {
                    onMovieTap?.call(movies[index]);
                  },
                );
              },
            ),
    );
  }
}
