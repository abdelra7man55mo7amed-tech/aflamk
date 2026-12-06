import 'package:aflamk/core/model/movie_model.dart';
import 'package:aflamk/core/screens/movieDetails_screen.dart';
import 'package:aflamk/core/screens/profile_screen.dart';
import 'package:aflamk/core/screens/search_sereen.dart';
import 'package:aflamk/core/screens/whatchlist_screen.dart';
import 'package:aflamk/core/services/tmdb_services.dart';
import 'package:aflamk/core/widgets/all_movies_screen.dart';
import 'package:aflamk/core/widgets/home_getting.dart';
import 'package:aflamk/core/widgets/home_header.dart';
import 'package:aflamk/core/widgets/movei_section.dart';
import 'package:aflamk/core/widgets/movie_futter.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TmdbService _tmdbService = TmdbService();
  late Future<_HomeData> _homeFuture;

  @override
  void initState() {
    super.initState();
    _homeFuture = _loadHomeData();
  }

  Future<_HomeData> _loadHomeData() async {
    final results = await Future.wait([
      _tmdbService.getTrendingMovies(),
      _tmdbService.getPopularMovies(),
      _tmdbService.getTopRatedMovies(),
      _tmdbService.getUpcomingMovies(),
    ]);
    return _HomeData(
      trending: results[0],
      popular: results[1],
      topRated: results[2],
      upcoming: results[3],
    );
  }

  Future<void> _refresh() async {
    setState(() {
      _homeFuture = _loadHomeData();
    });
    await _homeFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101014),
      body: SafeArea(
        child: FutureBuilder<_HomeData>(
          future: _homeFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFFE50914)),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wifi_off, color: Colors.grey, size: 45),
                      const SizedBox(height: 15),
                      const Text(
                        'Something went wrong',
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        snapshot.error.toString(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _homeFuture = _loadHomeData();
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE50914),
                        ),
                        child: const Text(
                          'Try Again',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(
                child: Text(
                  'No movies found',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            final data = snapshot.data!;
            return RefreshIndicator(
              color: const Color(0xFFE50914),
              backgroundColor: const Color(0xFF1C1C24),
              onRefresh: _refresh,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(),
                      const SizedBox(height: 25),
                      HomeGreeting(),
                      const SizedBox(height: 20),
                      if (data.trending.isNotEmpty)
                        FeaturedMovie(movie: data.trending.first)
                      else if (data.popular.isNotEmpty)
                        FeaturedMovie(movie: data.popular.first),
                      const SizedBox(height: 28),
                      MovieSection(
                        title: 'Trending Now',
                        movies: data.trending,
                        onMovieTap: (movie) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MovieDetailsScreen(movieId: movie.id),
                            ),
                          );
                        },
                        onSeeAll: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => AllMoviesScreen(
                                title: "Trending Now",
                                movies: data.trending,
                                onMovieTap: (movie) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MovieDetailsScreen(movieId: movie.id),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 25),
                      MovieSection(
                        title: 'Popular Movies',
                        movies: data.popular,
                        onMovieTap: (movie) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MovieDetailsScreen(movieId: movie.id),
                            ),
                          );
                        },
                        onSeeAll: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => AllMoviesScreen(
                                title: "Popular movies",
                                movies: data.popular,
                                onMovieTap: (movie) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MovieDetailsScreen(movieId: movie.id),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 25),
                      MovieSection(
                        title: 'Top Rated',
                        movies: data.topRated,
                        onMovieTap: (movie) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MovieDetailsScreen(movieId: movie.id),
                            ),
                          );
                        },
                        onSeeAll: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => AllMoviesScreen(
                                title: "Top Rated",
                                movies: data.topRated,
                                onMovieTap: (movie) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MovieDetailsScreen(movieId: movie.id),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 25),
                      MovieSection(
                        title: 'Uncomping Sone',
                        movies: data.upcoming,
                        onMovieTap: (movie) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MovieDetailsScreen(movieId: movie.id),
                            ),
                          );
                        },
                        onSeeAll: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => AllMoviesScreen(
                                title: "Uncomping Sone",
                                movies: data.upcoming,
                                onMovieTap: (movie) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MovieDetailsScreen(movieId: movie.id),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1C1C24),
        border: Border(top: BorderSide(color: Color(0xFF30303A))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home_filled, 'Home', true),
              _navItem(Icons.search, 'Search', false , onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => SearchScreen()))),
              _navItem(Icons.bookmark_border, 'Watchlist', false , onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => WatchlistScreen()))),
              _navItem(Icons.person_outline, 'Profile', false , onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProfileScreen()))),
            ],
          ),
        ),
      ),
    );
  }

Widget _navItem(
  IconData icon,
  String label,
  bool selected, {
  VoidCallback? onTap,
}) {
  final color = selected ? const Color(0xFFE50914) : Colors.grey;

  return GestureDetector(
    onTap: onTap,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: color, fontSize: 10),
        ),
      ],
    ),
  );
}
}
class _HomeData {
  final List<Movie> trending;
  final List<Movie> popular;
  final List<Movie> topRated;
  final List<Movie> upcoming;
  const _HomeData({
    required this.trending,
    required this.popular,
    required this.topRated,
    required this.upcoming,
  });
}
