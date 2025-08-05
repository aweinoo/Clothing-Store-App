import 'package:file_picker/file_picker.dart';

// Custom exceptions for API services
class NoInternetException implements Exception {
  final String message;
  NoInternetException(this.message);
}

class BadRequestException implements Exception {
  final String message;
  BadRequestException(this.message);
}

class UnauthorisedException implements Exception {
  final String message;
  UnauthorisedException(this.message);
}

class InternalServerException implements Exception {
  final String message;
  InternalServerException(this.message);
}

class FetchDataException implements Exception {
  final String message;
  FetchDataException(this.message);
}

// Abstract base class for API services
abstract class BaseApiServices {
  // GET request
  Future<dynamic> getGetApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]);

  // POST request
  Future<dynamic> getPostApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]);

  // PATCH request
  Future<dynamic> getPatchApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]);

  // DELETE request
  Future<dynamic> getDeleteApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]);

  // POST with single file upload
  Future<dynamic> getPostMultipartResponse(
    String url,
    dynamic data,
    String imageDataKey,
    dynamic image, [
    dynamic headers,
  ]);

  // POST with multiple file upload
  Future<dynamic> getPostMultipleMultipartResponse(
    String url,
    Map<String, String>? data,
    List<PlatformFile>? images, [
    dynamic headers,
  ]);
}
