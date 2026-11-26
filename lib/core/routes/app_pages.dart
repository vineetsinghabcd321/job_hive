import 'package:get/route_manager.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/views/login_view.dart';
import 'package:job_hive/features/auth/views/sign_up_view.dart';
import 'package:job_hive/features/auth/views/splash_screen.dart';
import 'package:job_hive/features/bottom_nav/binding/bottom_binding.dart';
import 'package:job_hive/features/bottom_nav/view/main_botton_nav.dart';
import 'package:job_hive/features/home/bindings/home_binding.dart';
import 'package:job_hive/features/home/bindings/job_details_binding.dart';
import 'package:job_hive/features/home/views/apply_success_screen.dart';
import 'package:job_hive/features/home/views/home_view.dart';
import 'package:job_hive/features/home/views/job_details_screen.dart';
import 'package:job_hive/features/profile/bindings/profile_binding.dart';
import 'package:job_hive/features/profile/views/profile_view.dart';

class AppPages {
  static final initialRoute = AppRoutes.splashScreen;

  static final routes = [
    GetPage(name: AppRoutes.splashScreen, page: () => SplashScreen()),
    GetPage(name: AppRoutes.loginView, page: () => LoginView()),
    GetPage(name: AppRoutes.signUpView, page: () => SignUpView()),
    GetPage(
      name: AppRoutes.homeScreen,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.profileScreen, page: () => ProfileView()),
    GetPage(
      name: AppRoutes.mainBottonNav,
      page: () => MainBottonNav(),
      bindings: [BottomBinding(), HomeBinding(), ProfileBinding()],
    ),
    GetPage(
      name: AppRoutes.jobDetailsScreen,
      page: () => JobDetailsScreen(),
      binding: JobDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.applySuccessScreen,
      page: () => ApplySuccessScreen(),
    ),
  ];
}
