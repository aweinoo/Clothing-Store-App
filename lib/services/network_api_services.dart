import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:file_picker/file_picker.dart';

import 'base_api_services.dart';

class NetworkApiServices extends BaseApiServices {
  ///common function for get, post, patch, delete and multipart api calls

  ///get
  @override
  Future<dynamic> getGetApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      // Convert headers to Map<String, String> if provided
      Map<String, String>? headerMap;
      if (headers != null) {
        headerMap = Map<String, String>.from(headers);
      }

      // Add query parameters if data is provided
      Uri uri = Uri.parse(url);
      if (data != null && data is Map<String, dynamic>) {
        uri = uri.replace(
          queryParameters: Map<String, String>.from(
            data.map((key, value) => MapEntry(key, value.toString())),
          ),
        );
      }

      final response = await http.get(uri, headers: headerMap);
      responseJson = returnResponse(response);

      if (kDebugMode) {
        print('GET $url');
        print('Response: ${response.statusCode}');
      }
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in GET request: $e');
      }
      return throwError("$e");
    }
    return responseJson;
  }

  ///post
  @override
  Future<dynamic> getPostApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      // Convert headers to Map<String, String> if provided
      Map<String, String>? headerMap;
      if (headers != null) {
        headerMap = Map<String, String>.from(headers);
      }

      // Handle different data types
      dynamic body;
      if (data is Map) {
        // If data is a Map and content-type is application/json, convert to JSON string
        if (headerMap != null &&
            headerMap['content-type']?.toLowerCase().contains(
                  'application/json',
                ) ==
                true) {
          body = json.encode(data);
        } else {
          // Otherwise, treat as form data
          body = Map<String, String>.from(
            data.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            ),
          );
        }
      } else {
        // Use data as is if it's not a Map
        body = data;
      }

      Response response = await post(
        Uri.parse(url),
        body: body,
        headers: headerMap,
      );

      responseJson = returnResponse(response);

      if (kDebugMode) {
        print('POST $url');
        print('Response: ${response.statusCode}');
      }
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in POST request: $e');
      }
      return throwError("$e");
    }
    return responseJson;
  }

  ///patch
  @override
  Future<dynamic> getPatchApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      // Convert headers to Map<String, String> if provided
      Map<String, String>? headerMap;
      if (headers != null) {
        headerMap = Map<String, String>.from(headers);
      }

      // Handle different data types
      dynamic body;
      if (data is Map) {
        // If data is a Map and content-type is application/json, convert to JSON string
        if (headerMap != null &&
            headerMap['content-type']?.toLowerCase().contains(
                  'application/json',
                ) ==
                true) {
          body = json.encode(data);
        } else {
          // Otherwise, treat as form data
          body = Map<String, String>.from(
            data.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            ),
          );
        }
      } else {
        // Use data as is if it's not a Map
        body = data;
      }

      Response response = await patch(
        Uri.parse(url),
        body: body,
        headers: headerMap,
      );

      responseJson = returnResponse(response);

      if (kDebugMode) {
        print('PATCH $url');
        print('Response: ${response.statusCode}');
      }
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in PATCH request: $e');
      }
      return throwError("$e");
    }
    return responseJson;
  }

  ///delete
  @override
  Future<dynamic> getDeleteApiResponse(
    String url,
    dynamic data, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      // Convert headers to Map<String, String> if provided
      Map<String, String>? headerMap;
      if (headers != null) {
        headerMap = Map<String, String>.from(headers);
      }

      // Handle different data types
      dynamic body;
      if (data is Map) {
        // If data is a Map and content-type is application/json, convert to JSON string
        if (headerMap != null &&
            headerMap['content-type']?.toLowerCase().contains(
                  'application/json',
                ) ==
                true) {
          body = json.encode(data);
        } else {
          // Otherwise, treat as form data
          body = Map<String, String>.from(
            data.map(
              (key, value) => MapEntry(key.toString(), value.toString()),
            ),
          );
        }
      } else {
        // Use data as is if it's not a Map
        body = data;
      }

      Response response = await delete(
        Uri.parse(url),
        body: body,
        headers: headerMap,
      );

      responseJson = returnResponse(response);

      if (kDebugMode) {
        print('DELETE $url');
        print('Response: ${response.statusCode}');
      }
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in DELETE request: $e');
      }
      return throwError("$e");
    }
    return responseJson;
  }

  ///multipart with single file
  @override
  Future<dynamic> getPostMultipartResponse(
    String url,
    dynamic data,
    String imageDataKey,
    dynamic image, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      var uri = Uri.parse(url);
      var request = http.MultipartRequest('POST', uri);

      // Add file if provided
      if (image != null) {
        if (image is File) {
          // If image is a File object
          request.files.add(
            await http.MultipartFile.fromPath(
              imageDataKey,
              image.path,
              filename: image.path.split('/').last,
            ),
          );
        } else if (image is PlatformFile) {
          // If image is a PlatformFile object
          if (image.path != null) {
            request.files.add(
              await http.MultipartFile.fromPath(
                imageDataKey,
                image.path!,
                filename: image.name,
              ),
            );
          }
        } else if (image is String) {
          // If image is a file path string
          request.files.add(
            await http.MultipartFile.fromPath(
              imageDataKey,
              image,
              filename: image.split('/').last,
            ),
          );
        }
      }

      // Add headers if provided
      if (headers != null) {
        Map<String, String> headerMap = Map<String, String>.from(headers);
        request.headers.addAll(headerMap);
      }

      // Add form fields if data is provided
      if (data != null && data is Map) {
        Map<String, String> fields = Map<String, String>.from(
          data.map((key, value) => MapEntry(key.toString(), value.toString())),
        );
        request.fields.addAll(fields);
      }

      // Send request and get response
      if (kDebugMode) {
        print('POST MULTIPART $url');
        print('Fields: ${request.fields}');
        print('Files: ${request.files.map((f) => f.filename).toList()}');
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      responseJson = returnResponse(response);
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in multipart upload: $e');
      }
      return throwError("Error during file upload: $e");
    }
    return responseJson;
  }

  ///multipart with multiple files
  @override
  Future<dynamic> getPostMultipleMultipartResponse(
    String url,
    Map<String, String>? data,
    List<PlatformFile>? images, [
    dynamic headers,
  ]) async {
    dynamic responseJson;
    try {
      var uri = Uri.parse(url);
      var request = http.MultipartRequest('POST', uri);

      // Add multiple files if provided
      if (images != null && images.isNotEmpty) {
        for (var i = 0; i < images.length; i++) {
          if (images[i].path != null) {
            // Use a unique field name for each file
            String fieldName = 'file${i > 0 ? i : ''}';

            request.files.add(
              await http.MultipartFile.fromPath(
                fieldName,
                images[i].path!,
                filename: images[i].name,
              ),
            );
          }
        }
      }

      // Add headers if provided
      if (headers != null) {
        Map<String, String> headerMap = Map<String, String>.from(headers);
        request.headers.addAll(headerMap);
      }

      // Add form fields if data is provided
      if (data != null) {
        request.fields.addAll(data);
      }

      // Send request and get response
      if (kDebugMode) {
        print('POST MULTIPLE MULTIPART $url');
        print('Fields: ${request.fields}');
        print('Files: ${request.files.map((f) => f.filename).toList()}');
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      responseJson = returnResponse(response);
    } on SocketException {
      throw NoInternetException("No Internet Connection");
    } catch (e) {
      if (kDebugMode) {
        print('Error in multiple multipart upload: $e');
      }
      return throwError("Error during multiple file upload: $e");
    }

    return responseJson;
  }

  ///error handling based on api status code
  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        try {
          // Try to parse the response body as JSON
          if (response.body.isNotEmpty) {
            return json.decode(response.body);
          } else {
            // Return the response object if body is empty
            return response;
          }
        } catch (e) {
          // If not valid JSON, return the raw response
          return response;
        }
      case 400:
        throw BadRequestException(
          response.body.isNotEmpty
              ? "Bad request: ${response.body}"
              : "Bad request",
        );
      case 401:
        throw UnauthorisedException(
          response.body.isNotEmpty
              ? "Unauthorized: ${response.body}"
              : "Unauthorized",
        );
      case 403:
        throw UnauthorisedException(
          response.body.isNotEmpty
              ? "Forbidden: ${response.body}"
              : "Forbidden",
        );
      case 404:
        throw BadRequestException(
          response.body.isNotEmpty
              ? "Resource not found: ${response.body}"
              : "Resource not found",
        );
      case 500:
      case 501:
      case 502:
      case 503:
      case 504:
        throw InternalServerException(
          response.body.isNotEmpty
              ? "Server error (${response.statusCode}): ${response.body}"
              : "Server error (${response.statusCode})",
        );
      default:
        throw FetchDataException(
          response.body.isNotEmpty
              ? "Error occurred with status code: ${response.statusCode}, body: ${response.body}"
              : "Error occurred with status code: ${response.statusCode}",
        );
    }
  }

  dynamic throwError(String? error) {
    if (error == null) {
      throw FetchDataException("Unknown error occurred");
    }

    // Check if error contains a status code
    if (error.contains("400")) {
      throw BadRequestException("Bad request: $error");
    } else if (error.contains("401") || error.contains("403")) {
      throw UnauthorisedException("Authentication error: $error");
    } else if (error.contains("404")) {
      throw BadRequestException("Resource not found: $error");
    } else if (error.contains("500") ||
        error.contains("501") ||
        error.contains("502") ||
        error.contains("503") ||
        error.contains("504")) {
      throw InternalServerException("Server error: $error");
    } else {
      throw FetchDataException("Error occurred: $error");
    }
  }
}
