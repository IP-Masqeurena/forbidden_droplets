import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String convertUsernameToEmail(String username) {
    return "$username@fdtracker.app";
  }

  Future<User?> signUp(String username, String password) async {
    String fakeEmail = convertUsernameToEmail(username);

    var result = await _auth.createUserWithEmailAndPassword(
      email: fakeEmail,
      password: password,
    );

    return result.user;
  }

  Future<User?> signIn(String username, String password) async {
    String fakeEmail = convertUsernameToEmail(username);

    var result = await _auth.signInWithEmailAndPassword(
      email: fakeEmail,
      password: password,
    );

    return result.user;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;
}