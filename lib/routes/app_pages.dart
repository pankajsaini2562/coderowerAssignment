import 'package:get/get.dart';

import '../views/login_view.dart';
import '../views/dashboard_view.dart';
import '../views/graph_view.dart';
import '../views/activity_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = <GetPage>[
    GetPage(
      name: Routes.login,
      page: () => LoginView(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: Routes.dashboard,
      page: () => DashboardView(),
      transition: Transition.rightToLeft,
    ),

    GetPage(
      name: Routes.graph,
      page: () => GraphView(),
      transition: Transition.downToUp,
    ),

    GetPage(
      name: Routes.activity,
      page: () => ActivityView(),
      transition: Transition.rightToLeft,
    ),
  ];
}
