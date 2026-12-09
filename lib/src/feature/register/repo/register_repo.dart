import 'package:firebase_auth/firebase_auth.dart';

class RegisterRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential> registerWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
      return credential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw 'Email sudah terdaftar. Silakan masuk.';
        case 'weak-password':
          throw 'Kata sandi terlalu lemah (minimal 6 karakter).';
        case 'invalid-email':
          throw 'Format email tidak valid.';
        default:
          throw e.message ?? 'Gagal mendaftarkan akun.';
      }
    }
  }
}
