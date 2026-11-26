class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.debugMessage,
    this.statusCode,
  });

  final String message;
  final String? debugMessage;
  final int? statusCode;

  @override
  String toString() => message;
}
