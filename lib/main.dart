import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/routes/app_pages.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/core/routes/bindings/initial_binding.dart';
import 'package:job_hive/features/auth/binding/auth_binding.dart';
import 'package:job_hive/features/auth/views/login_view.dart';
import 'package:job_hive/features/auth/views/sign_up_view.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Supabase.initialize(
    url: 'https://unfqxvklgivaxvzdcyjz.supabase.co',
    publishableKey: 'sb_publishable_jPwkj7lGfVMp9Sn2CbMV7A__k7eH2uy',
  );
  runApp(const JobHive());
}

class JobHive extends StatelessWidget {
  const JobHive({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          theme: ThemeData(primaryColor: Colors.blue),
          debugShowCheckedModeBanner: false,
          initialRoute: '/splashScreen',
          initialBinding: InitialBinding(),
          getPages: AppPages.routes,
        );
      },
    );
  }
}
