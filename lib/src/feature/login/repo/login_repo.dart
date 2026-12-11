import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

class LoginRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  static Future<void>? _googleSignInInitialization;

  static const String _webClientId =
      '770503492227-gvnr15gk6s14oh9q3ak06s9n7kjo89el.apps.googleusercontent.com';

  Future<void> _ensureGoogleSignInInitialized() async {
    final initialization = _googleSignInInitialization ??= GoogleSignIn.instance
        .initialize(serverClientId: _webClientId);
    try {
      await initialization;
    } catch (_) {
      if (identical(_googleSignInInitialization, initialization)) {
        _googleSignInInitialization = null;
      }
      rethrow;
    }
  }

  Future<UserCredential> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapAuthError(e);
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        return await _auth.signInWithPopup(GoogleAuthProvider());
      }

      await _ensureGoogleSignInInitialized();

      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;

      if (idToken == null) {
        throw 'Token Google tidak ditemukan.';
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);

      return await _auth.signInWithCredential(credential);
    } on GoogleSignInException catch (e) {
      debugPrint(
        'GoogleSignInException -> code: ${e.code}, desc: ${e.description}',
      );

      if (e.code == GoogleSignInExceptionCode.canceled) {
        if (e.description != null && e.description!.isNotEmpty) {
          throw 'Login Google gagal/dibatalkan: ${e.description}';
        }
        throw 'Login Google dibatalkan.';
      }

      throw e.description ?? 'Gagal masuk dengan Google (${e.code}).';
    } on FirebaseAuthException catch (e) {
      throw _mapAuthError(e);
    } catch (e) {
      throw 'Terjadi kesalahan: $e';
    }
  }

  Future<void> logout() async {
    if (!kIsWeb) {
      await _ensureGoogleSignInInitialized();
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'invalid-credential':
        return 'Email atau kata sandi salah.';
      case 'wrong-password':
        return 'Kata sandi salah.';
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan.';
      default:
        return e.message ?? 'Terjadi kesalahan autentikasi.';
    }
  }
}
