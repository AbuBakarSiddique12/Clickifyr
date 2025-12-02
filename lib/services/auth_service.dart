import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // optional

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance; // optional

  /// Sign up user and optionally save extra data to Firestore.
  Future<String?> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // optional: update display name
      if (displayName != null && userCred.user != null) {
        await userCred.user!.updateDisplayName(displayName);
      }

      // optional: save to Firestore (only if you added cloud_firestore)
      if (userCred.user != null) {
        await _db.collection('users').doc(userCred.user!.uid).set({
          'email': email,
          'displayName': displayName ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return null; // null == success
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Signup failed';
    } catch (e) {
      return e.toString();
    }
  }

  /// Login
  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed';
    } catch (e) {
      return e.toString();
    }
  }

  /// Send password-reset email
  Future<String?> sendPasswordReset({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Could not send reset email';
    } catch (e) {
      return e.toString();
    }
  }

  /// Sign out
  Future<void> signOut() => _auth.signOut();
}
