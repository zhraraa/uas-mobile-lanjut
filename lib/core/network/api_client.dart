import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../storage/session_storage.dart';
import 'api_exception.dart';

class ApiClient {
  final SessionStorage _storage = SessionStorage();

  Uri _buildUri(String endpoint, [Map<String, dynamic>? queryParams]) {
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    if (queryParams == null || queryParams.isEmpty) return uri;

    return uri.replace(
      queryParameters: queryParams.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  Future<Map<String, String>> _headers({bool isJson = true}) async {
    final token = await _storage.getToken();

    return {
      'Accept': 'application/json',
      if (isJson) 'Content-Type': 'application/json',
      ApiConstants.apiKeyHeader: ApiConstants.apiKey,
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }


  Future<Map<String, dynamic>> get(String endpoint, {Map<String, dynamic>? queryParams}) async {
    try {
      final url = _buildUri(endpoint, queryParams);
      final res = await http
          .get(url, headers: await _headers())
          .timeout(ApiConstants.receiveTimeout);

      return _processResponse(res);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> post(String endpoint, {Map<String, dynamic>? body}) async {
    try {
      final url = _buildUri(endpoint);
      final res = await http
          .post(
            url,
            headers: await _headers(),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConstants.receiveTimeout);

      return _processResponse(res);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> put(String endpoint, {Map<String, dynamic>? body}) async {
    try {
      final url = _buildUri(endpoint);
      final res = await http
          .put(
            url,
            headers: await _headers(),
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConstants.receiveTimeout);

      return _processResponse(res);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final url = _buildUri(endpoint);
      final res = await http
          .delete(url, headers: await _headers())
          .timeout(ApiConstants.receiveTimeout);

      return _processResponse(res);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> postMultipart(
    String endpoint, {
    String? fileField,
    List<int>? fileBytes,
    String? fileName,
    Map<String, String>? fields,
  }) async {
    try {
      final req = http.MultipartRequest('POST', _buildUri(endpoint));
      req.headers.addAll(await _headers(isJson: false));

      if (fields != null) {
        req.fields.addAll(fields);
      }
      
      if (fileField != null && fileBytes != null && fileName != null) {
        req.files.add(http.MultipartFile.fromBytes(fileField, fileBytes, filename: fileName));
      }

      final streamed = await req.send().timeout(ApiConstants.receiveTimeout);
      final res = await http.Response.fromStream(streamed);
      
      return _processResponse(res);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Map<String, dynamic> _processResponse(http.Response res) {
    final data = res.body.isNotEmpty
        ? jsonDecode(res.body) as Map<String, dynamic>
        : <String, dynamic>{};

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return data;
    }

    final fieldErrors = _extractFieldErrors(data);
    final message = data['message']?.toString() ??
        fieldErrors?.values.first ??
        'Terjadi kesalahan (${res.statusCode})';

    switch (res.statusCode) {
      case 401:
        throw ApiException(
          type: ApiExceptionType.unauthorized,
          statusCode: 401,
          message: message,
        );
      case 403:
        throw ApiException(
          type: ApiExceptionType.forbidden,
          statusCode: 403,
          message: message,
        );
      case 400:
      case 422:
        throw ApiException(
          type: ApiExceptionType.validation,
          statusCode: res.statusCode,
          message: message,
          fieldErrors: fieldErrors,
        );
      default:
        throw ApiException(
          type: res.statusCode >= 500
              ? ApiExceptionType.server
              : ApiExceptionType.unknown,
          statusCode: res.statusCode,
          message: message,
        );
    }
  }

  ApiException _handleError(Object e) {
    if (e is ApiException) return e;
    if (e is TimeoutException) {
      return const ApiException(
        type: ApiExceptionType.timeout,
        message: 'Koneksi timeout. Silakan coba lagi.',
      );
    }
    if (e is http.ClientException) {
      return const ApiException(
        type: ApiExceptionType.network,
        message: 'Tidak dapat terhubung ke server. Periksa internet Anda.',
      );
    }
    return const ApiException(
      type: ApiExceptionType.unknown,
      message: 'Terjadi kesalahan saat memproses permintaan.',
    );
  }

  Map<String, String>? _extractFieldErrors(Map<String, dynamic> data) {
    final raw = data['errors'];
    if (raw is! Map<String, dynamic>) return null;

    final result = <String, String>{};
    for (final entry in raw.entries) {
      final val = entry.value;
      if (val is List && val.isNotEmpty) {
        result[entry.key] = val.first.toString();
      } else if (val != null) {
        result[entry.key] = val.toString();
      }
    }
    return result.isEmpty ? null : result;
  }
}