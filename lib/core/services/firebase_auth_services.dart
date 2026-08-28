import 'package:a_p_r_c/feature/auth/data/model/login_request.dart';
import 'package:a_p_r_c/feature/auth/data/model/register_request.dart';
import 'package:a_p_r_c/feature/auth/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthServices {
  FirebaseAuthServices._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Register
  static Future<UserCredential> register(RegisterRequest request) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: request.email,
      password: request.password,
    );

    UserModel user = UserModel(
      id: credential.user!.uid,
      name: request.name,
      email: request.email,
      phone: request.phone,
      createdAt: DateTime.now(),
    );

    await addUserToFirestore(user);

    await credential.user!.updateDisplayName(request.name);
    return credential;
  }

  /// Login
  static Future<UserCredential> login(LoginRequest request) async {
    return await _auth.signInWithEmailAndPassword(
      email: request.email,
      password: request.password,
    );
  }

  /// Logout
  static Future<void> logout() async {
    await GoogleSignIn().signOut();
    await _auth.signOut();
  }

  /// Reset Password
  static Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Current Firebase User
  static User? currentFirebaseUser() {
    return _auth.currentUser;
  }

  /// Current UID
  static String? currentUserId() {
    return _auth.currentUser?.uid;
  }

  /// Users Collection
  static CollectionReference<UserModel> getUsersCollection() {
    return _firestore
        .collection(UserModel.collectionName)
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  /// Add User
  static Future<void> addUserToFirestore(UserModel user) async {
    await getUsersCollection().doc(user.id).set(user);
  }

  /// Get User
  static Future<UserModel?> getUser(String uid) async {
    final doc = await getUsersCollection().doc(uid).get();

    return doc.data();
  }

  /// Get Current User
  static Future<UserModel> getCurrentUser() async {
    User? firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      throw Exception("No user logged in");
    }

    final doc = await getUsersCollection().doc(firebaseUser.uid).get();

    if (!doc.exists || doc.data() == null) {
      throw Exception("User not found");
    }

    return doc.data()!;
  }

  /// Update User
  static Future<void> updateUser(UserModel user) async {
    await getUsersCollection().doc(user.id).update(user.toJson());
  }

  /// Delete User
  static Future<void> deleteUser(String uid) async {
    await getUsersCollection().doc(uid).delete();
  }

  static Future<void> updateCurrentUserName(String name) async {
    await _auth.currentUser?.updateDisplayName(name);
  }

  static Future<void> updateCurrentUserEmail(String email) async {
    final user = _auth.currentUser!;

    try {
      await user.verifyBeforeUpdateEmail(email);
      //await FirebaseAuth.instance.currentUser!.updateEmail(newEmail);

      print("Verification email sent");
    } on FirebaseAuthException catch (e) {
      print("Code: ${e.code}");
      print("Message: ${e.message}");
      rethrow;
    }
  }

  static Future<void> reauthenticate(String password) async {
    final user = _auth.currentUser!;

    final isGoogle = user.providerData.any((e) => e.providerId == "google.com");

    if (isGoogle) {
      final googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        throw FirebaseAuthException(code: "cancelled");
      }

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await user.reauthenticateWithCredential(credential);
      return;
    }

    final credential = EmailAuthProvider.credential(
      email: user.email!,
      password: password,
    );

    await user.reauthenticateWithCredential(credential);
  }

  static Future<void> sendVerificationEmail() async {
    try {
      final user = _auth.currentUser;

      print("User: ${user?.email}");
      print("Verified: ${user?.emailVerified}");

      await user?.sendEmailVerification();

      print("Verification email sent");
    } on FirebaseAuthException catch (e) {
      print("Code: ${e.code}");
      print("Message: ${e.message}");
      rethrow;
    }
  }

  static Future<void> linkAccountWithGoogle() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: "user-not-found",
        message: "No authenticated user.",
      );
    }

    final googleSignIn = GoogleSignIn(scopes: ['email']);
    await googleSignIn.signOut();
    final googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw FirebaseAuthException(
        code: "cancelled",
        message: "Google sign in cancelled.",
      );
    }

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final alreadyLinked = user.providerData.any(
      (e) => e.providerId == "google.com",
    );

    if (alreadyLinked) {
      throw FirebaseAuthException(code: "provider-already-linked");
    }

    try {
      await user.linkWithCredential(credential);
      await user.reload();
    } on FirebaseAuthException catch (e) {
      if (e.code == "credential-already-in-use") {
        throw FirebaseAuthException(
          code: "email-mismatch",
          message: "This Google account belongs to another user.",
        );
      }
      rethrow;
    }
  }

  static Future<void> setBiometricEnabled(bool enabled) async {
    final uid = currentUserId();

    if (uid == null) return;

    await _firestore.collection(UserModel.collectionName).doc(uid).update({
      "biometricEnabled": enabled,
    });
  }

  static Future<bool> getBiometricEnabled() async {
    final uid = currentUserId();

    if (uid == null) return false;

    final doc = await _firestore
        .collection(UserModel.collectionName)
        .doc(uid)
        .get();

    return doc.data()?["biometricEnabled"] ?? false;
  }
}
