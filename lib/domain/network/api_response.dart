class ApiResponse<T> {
  final bool status;
  final String message;
  final T? data;
  final int? statusCode;

  ApiResponse({
    required this.status,
    required this.message,
    this.data,
    this.statusCode,
  });
}