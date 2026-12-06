import 'package:firebase_auth/firebase_auth.dart';
class GitHubAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<UserCredential> signInWithGitHub() async {
    final GithubAuthProvider provider = GithubAuthProvider();
    return await _auth.signInWithProvider(provider);
  }
}