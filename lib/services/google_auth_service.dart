import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

import '../screens/home_screen.dart';
import '../widgets/app_scaffold.dart';

final Future<void> _googleSignInInitialization = GoogleSignIn.instance
    .initialize(
      serverClientId: '576716347558-lnvonqokod25p8480icq5auoq3nj35s0.apps.googleusercontent.com',
    );

Future<void> signInWithGoogle(BuildContext context) async {
  try {
    final UserCredential userCredential;
    if (kIsWeb) {
      userCredential = await FirebaseAuth.instance.signInWithPopup(
        GoogleAuthProvider(),
      );
    } else {
      await _googleSignInInitialization;

      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        if (context.mounted) {
          showMessage(context, 'Google tidak memberikan token autentikasi.');
        }
        return;
      }

      final credential = GoogleAuthProvider.credential(idToken: idToken);
      userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
    }

    final user = userCredential.user;

    if (user == null) {
      if (context.mounted) {
        showMessage(context, 'Google Sign-In tidak berhasil mendapatkan akun.');
      }
      return;
    }

    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) =>
              HomeScreen(userName: user.displayName ?? user.email ?? 'User'),
        ),
        (route) => false,
      );
    }
  } on FirebaseAuthException catch (e) {
    if (context.mounted) {
      showMessage(context, 'Firebase error: ${e.message ?? e.code}');
    }
  } on GoogleSignInException catch (e) {
    if (e.code == GoogleSignInExceptionCode.canceled) {
      return;
    }
    if (context.mounted) {
      showMessage(
        context,
        'Google Sign-In error: ${e.description ?? e.code.name}',
      );
    }
  } catch (e) {
    if (context.mounted) {
      showMessage(context, 'Google Sign-In gagal: $e');
    }
  }
}
