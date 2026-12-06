import 'package:aflamk/core/model/movie_details.dart';
import 'package:aflamk/core/model/movie_model.dart';
import 'package:aflamk/core/services/tmdb_services.dart';
import 'package:aflamk/core/services/watchlist_service.dart';
import 'package:flutter/material.dart';

class MovieDetailsScreen extends StatefulWidget {
  final int movieId;
  const MovieDetailsScreen({super.key, required this.movieId});
  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late Future<MovieDetails> _detailsFuture;
  final WatchlistService _watchlistService = WatchlistService();
  bool _isInWatchlist = false;
  bool _isWatchlistLoading = true;
  bool _isUpdatingWatchlist = false;
  @override
  @override
  void initState() {
    super.initState();
    _detailsFuture = TmdbService().getMovieDetails(widget.movieId);
    _checkWatchlistStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Movie Details'),
      ),
      body: FutureBuilder<MovieDetails>(
        future: _detailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE50914)),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Something went wrong:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text(
                'No movie details found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          final movie = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (movie.backdropUrl != null)
                  Image.network(
                    movie.backdropUrl!,
                    width: double.infinity,
                    height: 230,
                    fit: BoxFit.cover,

                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }

                      return Container(
                        width: double.infinity,
                        height: 230,
                        color: const Color(0xFF1C1C24),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFFE50914),
                            strokeWidth: 2.5,
                          ),
                        ),
                      );
                    },

                    errorBuilder: (_, __, ___) {
                      return Container(
                        width: double.infinity,
                        height: 230,
                        color: const Color(0xFF1C1C24),
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: Colors.grey,
                          size: 40,
                        ),
                      );
                    },
                  ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${movie.releaseYear}  •  '
                        '${movie.formattedRuntime}  •  '
                        '⭐ ${movie.rating.toStringAsFixed(1)}',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 15,),
                      _buildWatchlistButton(movie),
                      const SizedBox(height: 24),
                      const Text(
                        'Overview',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        movie.overview.isEmpty
                            ? 'No overview available.'
                            : movie.overview,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Genres',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: movie.genres.map((genre) {
                          return Chip(
                            label: Text(genre),
                            backgroundColor: const Color(0xFF1C1C24),
                            labelStyle: const TextStyle(color: Colors.white),
                            side: BorderSide.none,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      _buildInfo('Status', movie.status),
                      _buildInfo(
                        'Original Language',
                        movie.originalLanguage.toUpperCase(),
                      ),
                      _buildInfo(
                        'Popularity',
                        movie.popularity.toStringAsFixed(1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildWatchlistButton(MovieDetails movie) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _isWatchlistLoading || _isUpdatingWatchlist
            ? null
            : () => _toggleWatchlist(movie),
        style: ElevatedButton.styleFrom(
          backgroundColor: _isInWatchlist
              ? const Color(0xFF1C1C24)
              : const Color(0xFFE50914),
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF1C1C24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: _isWatchlistLoading || _isUpdatingWatchlist
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isInWatchlist
                        ? Icons.bookmark_added
                        : Icons.bookmark_add_outlined,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _isInWatchlist
                        ? 'Remove from Watchlist'
                        : 'Add to Watchlist',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
  Widget _buildInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _checkWatchlistStatus() async {
    try {
      final result = await _watchlistService.isInWatchlist(widget.movieId);

      if (!mounted) return;

      setState(() {
        _isInWatchlist = result;
        _isWatchlistLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isWatchlistLoading = false;
      });

      debugPrint('Watchlist Error: $e');
    }
  }

  Future<void> _toggleWatchlist(MovieDetails movie) async {
    setState(() {
      _isUpdatingWatchlist = true;
    });
    try {
      if (_isInWatchlist) {
        await _watchlistService.removeFromWatchlist(movie.id);
      } else {
        final watchlistMovie = Movie(
          id: movie.id,
          title: movie.title,
          overview: movie.overview,
          posterPath: movie.posterPath,
          backdropPath: movie.backdropPath,
          rating: movie.rating,
          releaseDate: movie.releaseDate,
        );
        await _watchlistService.addToWatchlist(watchlistMovie);
      }
      if (!mounted) return;
      setState(() {
        _isInWatchlist = !_isInWatchlist;
        _isUpdatingWatchlist = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isInWatchlist ? 'Added to Watchlist' : 'Removed from Watchlist',
          ),
          backgroundColor: const Color(0xFF1C1C24),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isUpdatingWatchlist = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update Watchlist: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
