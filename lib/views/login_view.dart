import 'package:flutter/material.dart';

import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../widgets/animated_button.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final AuthController controller = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 1),
          opacity: 1,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite, size: 80, color: Colors.red),
              const SizedBox(height: 20),
              const Text(
                "Daily Health Tracker",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              AnimatedButton(
                text: "Login with Google",
                onTap: controller.login,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
