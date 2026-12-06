import 'package:aflamk/core/model/movie_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WatchlistService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> addToWatchlist(Movie movie) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('watchlist')
        .doc(movie.id.toString())
        .set({
          'id': movie.id,
          'title': movie.title,
          'overview': movie.overview,
          'posterPath': movie.posterPath,
          'backdropPath': movie.backdropPath,
          'rating': movie.rating,
          'releaseDate': movie.releaseDate,
          'addedAt': FieldValue.serverTimestamp(),
        });
  }

  Future<void> removeFromWatchlist(int movieId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('watchlist')
        .doc(movieId.toString())
        .delete();
  }

  Future<bool> isInWatchlist(int movieId) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('watchlist')
        .doc(movieId.toString())
        .get();

    return doc.exists;
  }

  Future<List<Movie>> getWatchlist() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User is not logged in');
    }

    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('watchlist')
        .orderBy('addedAt', descending: true)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Movie(
        id: data['id'] as int,
        title: data['title'] as String,
        overview: data['overview'] as String,
        posterPath: data['posterPath'] as String?,
        backdropPath: data['backdropPath'] as String?,
        rating: (data['rating'] as num).toDouble(),
        releaseDate: data['releaseDate'] as String,
      );
    }).toList();
  }
  Future<int> getWatchlistCount() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    final snapshot = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('watchlist')
        .count()
        .get();
    return snapshot.count ?? 0;
  }
}