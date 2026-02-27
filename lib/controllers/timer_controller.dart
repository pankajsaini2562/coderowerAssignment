import 'dart:async';
import 'package:get/get.dart';

class TimerController extends GetxController {
  RxInt seconds = 600.obs;
  Timer? timer;

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (seconds.value > 0) {
        seconds--;
      } else {
        t.cancel();
      }
    });
  }

  void reset() {
    seconds.value = 600;
    startTimer();
  }
}
