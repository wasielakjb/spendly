import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/firebase_options.dart';

@module
abstract class AppModule {
  @preResolve
  @singleton
  Future<FirebaseApp> getFirebase() => Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  @preResolve
  @singleton
  Future<GoogleSignIn> getGoogleSignIn() async {
    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();
    return googleSignIn;
  }

  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @lazySingleton
  FirebaseFirestore get firestore => FirebaseFirestore.instance;
}
