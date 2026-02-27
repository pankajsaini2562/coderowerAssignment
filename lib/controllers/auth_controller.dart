import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:new_assignment/routes/app_routes.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  Rxn<GoogleSignInAccount> user = Rxn();

  Future<void> login() async {
    final result = await _authService.signIn();
    if (result != null) {
      user.value = result;
      Get.offAllNamed(Routes.dashboard);
    }
  }

  void logout() async {
    await _authService.signOut();
    Get.offAllNamed(Routes.login);
  }
}
