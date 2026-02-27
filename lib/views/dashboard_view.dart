import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/timer_controller.dart';
import '../controllers/theme_controller.dart';
import '../routes/app_routes.dart';
import '../widgets/countdown_widget.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final AuthController auth = Get.find<AuthController>();
  final TimerController timer = Get.put(TimerController());
  final ThemeController theme = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    final user = auth.user.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: theme.toggleTheme,
          ),
          IconButton(icon: const Icon(Icons.logout), onPressed: auth.logout),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(user?.photoUrl ?? ""),
            ),
            const SizedBox(height: 10),
            Text(user?.displayName ?? "", style: const TextStyle(fontSize: 18)),
            Text(user?.email ?? ""),
            const SizedBox(height: 20),

            /// Countdown Timer
            const CountdownWidget(),

            const SizedBox(height: 30),

            /// Navigation Buttons
            ElevatedButton(
              onPressed: () => Get.toNamed(Routes.graph),
              child: const Text("View Weekly Graph"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () => Get.toNamed(Routes.activity),
              child: const Text("View Activities"),
            ),
          ],
        ),
      ),
    );
  }
}
