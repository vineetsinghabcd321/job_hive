class JobData {
  final List<Datum> data;
  final Links links;
  final Meta meta;

  JobData({required this.data, required this.links, required this.meta});

  factory JobData.fromJson(Map<String, dynamic> json) {
    return JobData(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => Datum.fromJson(item as Map<String, dynamic>))
          .toList(),
      links: Links.fromJson(json['links'] as Map<String, dynamic>? ?? {}),
      meta: Meta.fromJson(json['meta'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class Datum {
  final String slug;
  final String companyName;
  final String title;
  final String description;
  final bool remote;
  final String url;
  final List<String> tags;
  final List<JobType> jobTypes;
  final String location;
  final int createdAt;

  Datum({
    required this.slug,
    required this.companyName,
    required this.title,
    required this.description,
    required this.remote,
    required this.url,
    required this.tags,
    required this.jobTypes,
    required this.location,
    required this.createdAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      slug: json['slug'] as String? ?? '',
      companyName: json['company_name'] as String? ?? 'Unknown company',
      title: json['title'] as String? ?? 'Untitled job',
      description: json['description'] as String? ?? '',
      remote: json['remote'] as bool? ?? false,
      url: json['url'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>? ?? []).cast<String>(),
      jobTypes: (json['job_types'] as List<dynamic>? ?? [])
          .map(_jobTypeFromJson)
          .toList(),
      location: json['location'] as String? ?? 'Not specified',
      createdAt: json['created_at'] as int? ?? 0,
    );
  }

  static JobType _jobTypeFromJson(dynamic value) {
    final jobType = value.toString().toLowerCase();
    if (jobType.contains('part')) return JobType.CONTRACT_PART_TIME;
    if (jobType.contains('full')) return JobType.FULL_TIME;
    if (jobType.contains('permanent')) return JobType.PERMANENT;
    return JobType.EXPERIENCED;
  }
}

enum JobType {
  CONTRACT_PART_TIME,
  EXPERIENCED,
  FULLTIME_PERMANENT,
  FULL_TIME,
  FULL_TIME_EMPLOYEE,
  JOB_TYPE_FULL_TIME,
  PERMANENT,
}

class Links {
  final String? first;
  final dynamic last;
  final dynamic prev;
  final String? next;

  Links({
    required this.first,
    required this.last,
    required this.prev,
    required this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      first: json['first'] as String?,
      last: json['last'],
      prev: json['prev'],
      next: json['next'] as String?,
    );
  }
}

class Meta {
  final int currentPage;
  final String currentPageUrl;
  final int from;
  final String path;
  final int perPage;
  final int to;
  final String terms;
  final String info;

  Meta({
    required this.currentPage,
    required this.currentPageUrl,
    required this.from,
    required this.path,
    required this.perPage,
    required this.to,
    required this.terms,
    required this.info,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      currentPage: json['current_page'] as int? ?? 1,
      currentPageUrl: json['current_page_url'] as String? ?? '',
      from: json['from'] as int? ?? 0,
      path: json['path'] as String? ?? '',
      perPage: json['per_page'] as int? ?? 0,
      to: json['to'] as int? ?? 0,
      terms: json['terms'] as String? ?? '',
      info: json['info'] as String? ?? '',
    );
  }
}
