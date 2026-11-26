import 'package:job_hive/core/network/api_clinet.dart';
import 'package:job_hive/features/home/models/job_data_model.dart';

class HomeRepository {
  HomeRepository(this.apiClient);

  final ApiClient apiClient;

  Future<JobData> fetchJobs() async {
    final response = await apiClient.get('/job-board-api');
    return JobData.fromJson(response.data as Map<String, dynamic>);
  }
}
