class MovieDetails {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double rating;
  final String releaseDate;
  final int runtime;
  final List<String> genres;
  final String status;
  final String originalLanguage;
  final double popularity;
  final int budget;
  final int revenue;
  const MovieDetails({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.rating,
    required this.releaseDate,
    required this.runtime,
    required this.genres,
    required this.status,
    required this.originalLanguage,
    required this.popularity,
    required this.budget,
    required this.revenue,
  });
  factory MovieDetails.fromJson(Map<String, dynamic> json) {
    return MovieDetails(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown Movie',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      rating: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] ?? '',
      runtime: json['runtime'] ?? 0,
      genres: (json['genres'] as List? ?? [])
          .map((genre) => genre['name'].toString())
          .toList(),
      status: json['status'] ?? 'Unknown',
      originalLanguage: json['original_language'] ?? 'Unknown',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      budget: json['budget'] ?? 0,
      revenue: json['revenue'] ?? 0,
    );
  }
  String? get posterUrl {
    if (posterPath == null) return null;
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  String? get backdropUrl {
    if (backdropPath == null) return null;
    return 'https://image.tmdb.org/t/p/w1280$backdropPath';
  }

  String get releaseYear {
    if (releaseDate.length >= 4) {
      return releaseDate.substring(0, 4);
    }
    return 'Unknown';
  }

  String get formattedRuntime {
    if (runtime <= 0) return 'Unknown';
    final hours = runtime ~/ 60;
    final minutes = runtime % 60;
    if (hours == 0) return '${minutes}m';
    return '${hours}h ${minutes}m';
  }
}
