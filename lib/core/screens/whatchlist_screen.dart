import 'package:aflamk/core/model/movie_model.dart';
import 'package:aflamk/core/screens/movieDetails_screen.dart';
import 'package:aflamk/core/services/watchlist_service.dart';
import 'package:aflamk/core/widgets/movie_card.dart';
import 'package:flutter/material.dart';
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});
  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}
class _WatchlistScreenState extends State<WatchlistScreen> {
  final WatchlistService _watchlistService = WatchlistService();
  late Future<List<Movie>> _watchlistFuture;
  @override
  void initState() {
    super.initState();
    _watchlistFuture = _watchlistService.getWatchlist();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Watchlist',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<List<Movie>>(
        future: _watchlistFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFE50914),
              ),
            );
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Failed to load Watchlist',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          final movies = snapshot.data ?? [];
          if (movies.isEmpty) {
            return const Center(
              child: Text(
                'Your Watchlist is empty',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: movies.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 18,
              childAspectRatio: 0.52,
            ),
            itemBuilder: (context, index) {
              return MovieCard(
                movie: movies[index],
                width: double.infinity,
                posterHeight: 155,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsScreen(
                        movieId: movies[index].id,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}