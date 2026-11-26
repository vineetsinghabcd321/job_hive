import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/network/api_error_handler.dart';
import 'package:job_hive/core/network/api_exception.dart';
import 'package:job_hive/features/home/models/job_data_model.dart';
import 'package:job_hive/features/home/repositories/home_repository.dart';

class HomeController extends GetxController {
  HomeController(this.homeRepository);

  final HomeRepository homeRepository;
  final RxList<Datum> jobs = <Datum>[].obs;
  // after search job and display jobs list
  final RxList<Datum> filterJobs = <Datum>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<int> selectedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchJobs();
  }

  Future<void> fetchJobs() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final jobData = await homeRepository.fetchJobs();
      jobs.assignAll(jobData.data);
      filterJobs.assignAll(jobData.data);
      print("Api job count ${jobs.length}");
      print("Filter  job count ${filterJobs.length}");
    } on ApiException catch (error) {
      errorMessage.value = error.message;
    } on DioException catch (error) {
      errorMessage.value = ApiErrorHandler.handle(error).message;
    } catch (_) {
      errorMessage.value = 'Something went wrong. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  //Search jobs y title

  void searchJobs(String query) {
    final searchJobs = query.trim().toLowerCase();

    if (searchJobs.isEmpty) {
      filterJobs.assignAll(jobs);
      return;
    }
    final results = jobs.where((job) {
      return (job.title ?? '').toLowerCase().contains(searchJobs);
    }).toList();

    filterJobs.assignAll(results);
  }

  void changeJobType(int index) {
    selectedTab.value = index;

    switch (index) {
      case 0:
        filterJobs.assignAll(jobs);
        break;

      case 1:
        filterJobs.assignAll(
          jobs.where((job) {
            return job.jobTypes.any(
              (type) =>
                  type == JobType.FULL_TIME ||
                  type == JobType.FULLTIME_PERMANENT ||
                  type == JobType.FULL_TIME_EMPLOYEE ||
                  type == JobType.JOB_TYPE_FULL_TIME,
            );
          }).toList(),
        );
        break;

      case 2:
        filterJobs.assignAll(
          jobs
              .where((job) => job.jobTypes.contains(JobType.CONTRACT_PART_TIME))
              .toList(),
        );
        break;

      case 3:
        filterJobs.assignAll(jobs.where((job) => job.remote).toList());
        break;
    }
  }
}
