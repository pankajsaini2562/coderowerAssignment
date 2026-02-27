import '../models/activity_model.dart';
import '../services/api_service.dart';
import 'package:get/get.dart';

class ActivityController extends GetxController {
  final ApiService _apiService = ApiService();

  var activities = <ActivityModel>[].obs;
  var isLoading = false.obs;
  var hasMoreData = true.obs;

  int page = 1;

  @override
  void onInit() {
    super.onInit();
    fetchActivities();
  }

  Future<void> fetchActivities() async {
    // prevent multiple calls
    if (isLoading.value || !hasMoreData.value) return;

    isLoading.value = true;

    try {
      final data = await _apiService.fetchActivities(page);

      if (data.isEmpty) {
        hasMoreData.value = false;
      } else {
        activities.addAll(data);
        page++;
      }
    } catch (e) {
      print("ERROR kya hai : $e");
      Get.snackbar("Error", "Failed to load activities");
    } finally {
      isLoading.value = false;
    }
  }

  /// Optional pull-to-refresh
  Future<void> refreshActivities() async {
    page = 1;
    hasMoreData.value = true;
    activities.clear();
    await fetchActivities();
  }
}
