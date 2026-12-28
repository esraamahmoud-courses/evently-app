import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static bool _isGoogleSignInInitialized = false;

  static Future<void> _initGoogleSignIn() async {
    if (_isGoogleSignInInitialized) return;
    await GoogleSignIn.instance.initialize(
      serverClientId: '494384326515-hbcluucglsfmlseq4k3gi3hj11d48b68.apps.googleusercontent.com',
    );
    _isGoogleSignInInitialized = true;
  }

  static Future<User?> signInWithGoogle() async {
    await _initGoogleSignIn();

    final GoogleSignInAccount googleUser = await GoogleSignIn.instance
        .authenticate();

    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential = await FirebaseAuth.instance
        .signInWithCredential(credential);

    return userCredential.user;
  }

  static Future<User?> registerUserWithEmailAndPassword(
    String email,
    String password,
    String displayName,
  ) async {
    // create new user
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    // set user display name
    await userCredential.user?.updateDisplayName(displayName);
    await userCredential.user?.sendEmailVerification();

    // return user
    return userCredential.user;
  }

  static Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    return userCredential.user;
  }

  static bool isUserLoggedIn() {
    print(FirebaseAuth.instance.currentUser?.email);
    return FirebaseAuth.instance.currentUser != null;
  }

  static String get userName =>
      FirebaseAuth.instance.currentUser?.displayName ?? "Guest";

  static String get userId => FirebaseAuth.instance.currentUser?.uid ?? "";
}
