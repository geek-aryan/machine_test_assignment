import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:machine_test_assignment/app/routes/app_routes.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  /// LOGIN
  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      Get.offAllNamed(AppRoutes.home);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", _getErrorMessage(e.code));
    } finally {
      isLoading.value = false;
    }
  }

  /// REGISTER
  Future<void> register(
    String email,
    String password,
    String confirmPassword,
  ) async {
    try {
      isLoading.value = true;

      if (password != confirmPassword) {
        Get.snackbar("Error", "Passwords do not match");
        return;
      }

      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      Get.snackbar("Success", "Account created successfully");
      Get.offAllNamed(AppRoutes.home);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Signup Failed", _getErrorMessage(e.code));
    } finally {
      isLoading.value = false;
    }
  }

  /// LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
    Get.offAllNamed(AppRoutes.login);
  }

  /// SESSION CHECK
  bool get isLoggedIn => _auth.currentUser != null;

  /// ERROR MESSAGES
  String _getErrorMessage(String code) {
    switch (code) {
      case 'email-already-in-use':
        return "Email already registered";

      case 'invalid-email':
        return "Invalid email address";

      case 'weak-password':
        return "Password must be at least 6 characters";

      case 'wrong-password':
        return "Incorrect password";

      case 'user-not-found':
        return "User not found";

      case 'network-request-failed':
        return "Check internet connection";

      case 'invalid-credential':
        return "Invalid credentials";

      default:
        return "Something went wrong";
    }
  }
}
