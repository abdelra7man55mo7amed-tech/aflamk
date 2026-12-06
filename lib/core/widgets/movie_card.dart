
import 'package:aflamk/core/model/movie_model.dart';
import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final double width;
  final double posterHeight;
  final VoidCallback? onTap;
  const MovieCard({
    super.key,
    required this.movie,
    required this .onTap,
    this.width = 125,
    this.posterHeight = 175,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: posterHeight,
                width: width,
                child: movie.posterUrl != null
                    ? Image.network(
                        movie.posterUrl!,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) {
                            return child;
                          }
                          return _loadingPlaceholder();
                        },
                        errorBuilder: (_, __, ___) {
                          return _placeholder();
                        },
                      )
                    : _placeholder(),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    movie.releaseYear,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
                    ),
                  ),
                ),
                const Icon(
                  Icons.star,
                  color: Color(0xFFE50914),
                  size: 13,
                ),
                Text(
                  movie.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _loadingPlaceholder() {
    return Container(
      color: const Color(0xFF1C1C24),
      child: const Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Color(0xFFE50914),
          ),
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFF1C1C24),
      child: const Center(
        child: Icon(
          Icons.movie_outlined,
          color: Colors.grey,
          size: 35,
        ),
      ),
    );
  }
}