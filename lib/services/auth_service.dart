import 'package:firebase_auth/firebase_auth.dart';

/// Regroupe Firebase Auth pour ne pas mettre ces appels dans les ecrans.
class AuthService {
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
