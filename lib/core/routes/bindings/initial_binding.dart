import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/network/api_clinet.dart';
import 'package:job_hive/core/network/dio_client.dart';
import 'package:job_hive/features/auth/binding/auth_binding.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    AuthBinding().dependencies();
    Get.lazyPut<Dio>(DioClient.createDio, fenix: true);
    Get.lazyPut<ApiClient>(
      () => ApiClient(Get.find<Dio>()),
      fenix: true,
    );
  }
}
