import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  AuthController({FirebaseAuth? firebaseAuth, FirebaseFirestore? firestore})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  User? get user => _firebaseAuth.currentUser;
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<String?> getCurrentUserRole() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) return null;

    try {
      // Add a timeout to avoid hanging indefinitely if network/rules block the request.
      final userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get()
          .timeout(const Duration(seconds: 10));
      return userDoc.data()?['role'] as String?;
    } on TimeoutException catch (e) {
      // Timeout: return null so the caller can handle role-missing state.
      // Also print for local debugging.
      print('Timeout while fetching user role: $e');
      return null;
    } on FirebaseException {
      // Re-throw firestore exceptions so callers can present a helpful message
      // (e.g., permission-denied) rather than silently treating as no role.
      rethrow;
    } catch (e) {
      // Any other error: log and return null.
      print('Error fetching user role: $e');
      return null;
    }
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    String? phoneNumber,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await credential.user?.updateDisplayName(name.trim());

    // Create user document in Firestore
    if (credential.user != null) {
      final uid = credential.user!.uid;
      final userData = {
        'uid': uid,
        'fullName': name.trim(),
        'email': email.trim(),
        'phoneNumber': phoneNumber ?? '',
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      };

      // Attempt the write, retrying once after forcing a token refresh
      // to avoid immediate permission-denied errors that occur before
      // the client's auth token contains expected claims.
      int attempts = 0;
      while (true) {
        try {
          await _firestore.collection('users').doc(uid).set(userData);
          break;
        } on FirebaseException catch (e) {
          // If permission denied, try refreshing the ID token once and retry.
          if (e.code == 'permission-denied' && attempts == 0) {
            attempts++;
            try {
              await credential.user!.getIdToken(true);
            } catch (_) {
              // ignore token refresh errors; we'll let the outer error surface
            }
            await Future.delayed(const Duration(seconds: 1));
            continue;
          }
          // Re-throw other Firebase exceptions so callers can handle them.
          rethrow;
        }
      }
    }

    return credential;
  }

  Future<void> signOut() => _firebaseAuth.signOut();

  Future<void> changePassword(
    String CurrentPassword,
    String newPassword,
  ) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'No user is currently signed in.',
      );
    }

    // Re-authenticate the user with their current password
    final credential = EmailAuthProvider.credential(
      email: user.email!,
      password: CurrentPassword,
    );

    await user.reauthenticateWithCredential(credential);

    // Update the password
    await user.updatePassword(newPassword);
  }

  static String errorMessage(Object error) {
    if (error is! FirebaseAuthException) {
      if (error is FirebaseException) {
        switch (error.code) {
          case 'permission-denied':
            return 'Firestore permission denied. Check your users collection rules.';
          case 'unavailable':
            return 'Cannot reach Firestore. Check internet, emulator DNS, or VPN, then try again.';
          default:
            return error.message ?? 'Firebase error: ${error.code}';
        }
      }
      return 'Something went wrong. Please try again.';
    }

    switch (error.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'Check your internet connection and try again.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }
}
