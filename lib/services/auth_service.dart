import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>['email'],  // You can customize this based on your needs
  );

  // Sign-in using Google
  Future<User?> signInWithGoogle() async {
    try {
      // Trigger the Google sign-in flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return null;  // User canceled the sign-in
      }

      // Obtain the authentication details from the GoogleSignInAccount
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a new credential using the Google authentication details
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase using the Google credentials
      final UserCredential userCredential = await _auth.signInWithCredential(credential);

      // Return the signed-in user
      return userCredential.user;
    } catch (error) {
      //print("Error during Google sign-in: $error");
      return null;
    }
  }

  // Sign-out from Google
  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }
}
