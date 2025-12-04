import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_core/firebase_core.dart';
import '../models/user_model.dart';

class AuthService {
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;

  AuthService();

  Future<void> init() async {
    try {
      //await Firebase.initializeApp();
    } catch (_) {}
  }

  Future<UserModel?> signInWithEmail(String email, String password) async {
    return UserModel(
      id: "123",
      email: "emailteste@gmail.com",
      name: "Teste",
      photoUrl:
          "https://png.pngtree.com/thumb_back/fh260/background/20240522/pngtree-abstract-cloudy-background-beautiful-natural-streaks-of-sky-and-clouds-red-image_15684333.jpg",
    );
  }

  Future<UserModel?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await GoogleSignIn().signIn();
      if (account == null) return null;
      final auth = await account.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: auth.accessToken,
        idToken: auth.idToken,
      );
      final userCred = await _auth.signInWithCredential(credential);
      final u = userCred.user;
      if (u == null) return null;
      return UserModel(
        id: u.uid,
        email: u.email,
        name: u.displayName,
        photoUrl: u.photoURL,
      );
    } catch (e) {
      try {
        final account = await GoogleSignIn().signIn();
        if (account == null) return null;
        return UserModel(
          id: account.id,
          email: account.email,
          name: account.displayName,
          photoUrl: account.photoUrl,
        );
      } catch (_) {
        return null;
      }
    }
  }

  Future<UserModel?> signInWithFacebook() async {
    try {
      final result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );
      if (result.status != LoginStatus.success) return null;
      final data = await FacebookAuth.instance.getUserData(
        fields: "name,email,picture.width(200)",
      );
      final picture = data['picture'] as Map?;
      final pictureData = picture?['data'] as Map?;
      return UserModel(
        id: data['id']?.toString() ?? '',
        email: data['email'],
        name: data['name'],
        photoUrl: pictureData?['url'],
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
    try {
      await FacebookAuth.instance.logOut();
    } catch (_) {}
    try {
      await _auth.signOut();
    } catch (_) {}
  }
}
