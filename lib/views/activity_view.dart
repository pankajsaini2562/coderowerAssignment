import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/activity_controller.dart';
import '../widgets/activity_card.dart';

class ActivityView extends StatefulWidget {
  const ActivityView({super.key});

  @override
  State<ActivityView> createState() => _ActivityViewState();
}

class _ActivityViewState extends State<ActivityView> {
  final ActivityController controller = Get.put(ActivityController());
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      controller.fetchActivities();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Activity Logs")),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: controller.refreshActivities,
          child: ListView.builder(
            controller: scrollController,
            itemCount:
                controller.activities.length +
                (controller.isLoading.value ? 1 : 0),
            itemBuilder: (context, index) {
              /// Loader at bottom
              if (index == controller.activities.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final activity = controller.activities[index];

              /// Smooth animation
              return TweenAnimationBuilder(
                duration: const Duration(milliseconds: 400),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: ActivityCard(activity: activity),
              );
            },
          ),
        ),
      ),
    );
  }
}
