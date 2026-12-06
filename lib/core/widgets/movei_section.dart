import 'package:flutter/material.dart';
import 'package:aflamk/core/model/movie_model.dart';
import 'package:aflamk/core/widgets/movie_card.dart';

class MovieSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final bool showUpcoming;
  final VoidCallback? onSeeAll;
  final ValueChanged<Movie>? onMovieTap;
  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
    required this.onSeeAll,
    this.onMovieTap,
    this.showUpcoming = false,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            TextButton(
              onPressed: onSeeAll,
              child: const Text(
                'See All',
                style: TextStyle(color: Color(0xFFE50914), fontSize: 12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 240,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            separatorBuilder: (_, __) {
              return const SizedBox(width: 12);
            },
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  MovieCard(
                    movie: movies[index],
                    onTap: () {
                      onMovieTap?.call(movies[index]);
                    },
                  ),
                  if (showUpcoming)
                    Positioned(
                      top: 8,
                      left: 7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE50914),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          'Soon',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
